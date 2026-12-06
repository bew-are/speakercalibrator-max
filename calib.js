// =====================================================================
//  calib.js  -  Speaker Calibrator for Max 9  ([v8 calib.js] object)
//
//  Measures every speaker with pink noise through a microphone placed at
//  the listening position (a measurement mic, or any mic, including an
//  iPhone via Continuity), and proposes for each:
//    - GAIN  : so that every speaker reaches the same level at the centre
//    - DELAY : computed from the distances (not measured: the input
//              latency is unknown, and with wireless mics not stable)
//    - EQ    : up to 4 parametric filters that make each speaker's tone
//              match the MEDIAN of all speakers. Because speakers are
//              compared with each other, the (non-flat) response of the
//              microphone cancels out.
//
//  Written in "classic" JavaScript (ES5): works in both [v8] and [js].
// =====================================================================

autowatch = 1;
inlets = 1;
outlets = 2;   // 0: timer -> [del]     1: report lines -> [text]

// ---------------- parameters ----------------
var NSPK = 8;                 // rows available in the patch
var SPEED = 343.0;            // speed of sound, m/s
var BUFNAME = "capbuf";
var DICTNAME = "calib_config";
var FFTN = 8192;

var NF_TIME = 2.0;            // s of background-noise recording
var SPK_TIME = 3.3;           // s of pink noise per speaker
var SEG_START = 0.8;          // s discarded at the start (input latency)
var GAP_TIME = 0.7;           // s of pause between speakers

var EQ_MAXF = 4;              // max filters per speaker
var EQ_THR = 1.5;             // dB: smaller deviations are left alone
var EQ_MAXCUT = 9;            // dB, maximum cut
var EQ_MAXBOOST = 3;          // dB, maximum boost (dips are not filled)
var MIN_SNR = 10;             // dB: bands with a lower SNR are ignored
var VERIFY_TOL = 0.5;         // dB of deviation accepted by verify

// 1/3-octave bands
var NOMINAL = [50,63,80,100,125,160,200,250,315,400,500,630,800,1000,1250,
               1600,2000,2500,3150,4000,5000,6300,8000,10000,12500,16000];
var CENTERS = [];
for (var _n = 0; _n < NOMINAL.length; _n++) CENTERS.push(1000 * Math.pow(2, (_n - 13) / 3));
var NB = NOMINAL.length;
var LVL_LO = 10, LVL_HI = 16;   // 500 .. 2000 Hz -> level
var EQ_LO = 1,  EQ_HI = 22;     //  63 .. 8000 Hz -> EQ

// ---------------- state ----------------
var srate = 48000;
var cfg = defaultCfg();
var seq = null;      // measurement in progress
var res = null;      // results of the last calibration

// =====================================================================
//  Configuration
// =====================================================================
function defaultCfg() {
    var c = { act: [], dac: [], dist: [], ampdb: -20 };
    for (var i = 0; i < NSPK; i++) {
        c.act.push(i < 2 ? 1 : 0);
        c.dac.push(i + 1);
        c.dist.push(2.0);
    }
    return c;
}

function toArr(v) {
    if (v === null || v === undefined) return null;
    if (typeof v === "number") return [v];
    var out = [];
    for (var i = 0; i < v.length; i++) out.push(Number(v[i]));
    return out;
}

function loadCfg() {
    try {
        var d = new Dict(DICTNAME);
        var a = toArr(d.get("act")), c = toArr(d.get("dac")), s = toArr(d.get("dist"));
        if (a && c && s && a.length === NSPK && c.length === NSPK && s.length === NSPK) {
            cfg.act = a; cfg.dac = c; cfg.dist = s;
        }
        var amp = d.get("ampdb");
        if (amp !== null && amp !== undefined) cfg.ampdb = Number(amp);
    } catch (e) {
        post("calib: could not read configuration (" + e + ")\n");
    }
}

function saveCfg() {
    try {
        var d = new Dict(DICTNAME);
        d.set("act", cfg.act);
        d.set("dac", cfg.dac);
        d.set("dist", cfg.dist);
        d.set("ampdb", cfg.ampdb);
    } catch (e) { }
}

// =====================================================================
//  Messaging helpers
// =====================================================================
function sendList(name, arr) { messnamed.apply(this, [name].concat(arr)); }

function atoms(text) {
    var w = String(text).split(/\s+/), out = [];
    for (var i = 0; i < w.length; i++) {
        if (w[i] === "") continue;
        out.push(/^-?\d+(\.\d+)?$/.test(w[i]) ? parseFloat(w[i]) : w[i]);
    }
    return out;
}

function status(text) {
    sendList("status", ["set"].concat(atoms(text)));
    post("calib: " + text + "\n");
}

function fmt(x, d) {
    if (Math.abs(x) < 0.5 * Math.pow(10, -d)) x = 0;
    return x.toFixed(d);
}
function sgn(x, d) { var s = fmt(x, d); return (parseFloat(s) > 0 ? "+" : "") + s; }

function okK(k) { return k >= 1 && k <= NSPK; }

// =====================================================================
//  Messages from the patch
// =====================================================================
function init() {
    loadCfg();
    pushUI();
    messnamed("getsr", "bang");
    setAmp();
    sendDacMap();
    applyNeutral();
    for (var k = 1; k <= NSPK; k++) messnamed("res_" + k, "set", "-");
    status("Ready. Set speakers and distances, then press CALIBRATE");
}

function pushUI() {
    for (var i = 0; i < NSPK; i++) {
        var k = i + 1;
        messnamed("ui_act_" + k, "set", cfg.act[i]);
        messnamed("ui_dac_" + k, "set", cfg.dac[i]);
        messnamed("ui_dist_" + k, "set", cfg.dist[i]);
    }
    messnamed("ui_amp", "set", cfg.ampdb);
}

function active(k, v) { if (!okK(k)) return; cfg.act[k - 1] = v ? 1 : 0; saveCfg(); }
function dac(k, v)    { if (!okK(k)) return; cfg.dac[k - 1] = Math.max(1, Math.round(v)); saveCfg(); sendDacMap(); }
function dist(k, v)   { if (!okK(k)) return; cfg.dist[k - 1] = Math.max(0, v); saveCfg(); }
function amp(db)      { cfg.ampdb = Math.min(0, Math.max(-60, db)); saveCfg(); setAmp(); }
function sr(v)        { if (v > 0) srate = v; }

function setAmp()     { messnamed("testamp", Math.pow(10, cfg.ampdb / 20)); }
function sendDacMap() { sendList("dacmap", ["set"].concat(cfg.dac)); }

function calibrate() { startSeq("calib"); }
function verify() {
    if (!res) { status("Press CALIBRATE first"); return; }
    startSeq("verify");
}
function exportReport() {
    if (!res) { status("Nothing to export: press CALIBRATE first"); return; }
    writeReport();
    outlet(1, "write");
}
// "export" is a reserved word in JavaScript, so it is caught here
function anything() {
    if (messagename === "export") exportReport();
    else post("calib: unknown message " + messagename + "\n");
}
function stop() {
    outlet(0, "stop");
    messnamed("gate", 0);
    messnamed("rec", 0);
    seq = null;
    status("Measurement stopped");
}
function bypass() { applyNeutral(); status("Correction off (bypass)"); }
function apply() {
    if (!res) { status("No correction to apply"); return; }
    applyCorr(); status("Correction on");
}

// =====================================================================
//  Measurement sequence
// =====================================================================
function activeList() {
    var l = [];
    for (var i = 0; i < NSPK; i++) if (cfg.act[i]) l.push(i + 1);
    return l;
}

function startSeq(mode) {
    if (seq) { status("Measurement already running..."); return; }
    var list = activeList();
    if (!list.length) { status("No active speakers: tick at least one row"); return; }
    if (mode === "verify") {
        for (var i = 0; i < list.length; i++) {
            if (!res.per[list[i]]) { status("Speakers changed: run CALIBRATE again"); return; }
        }
    }
    messnamed("dsp", "start");
    messnamed("getsr", "bang");
    sendDacMap();
    setAmp();
    if (mode === "calib") applyNeutral(); else applyCorr();
    seq = { mode: mode, list: list, idx: 0, phase: "nf_start", noise: null, meas: {} };
    status((mode === "calib" ? "Calibration" : "Verify") + ": silence please... measuring background noise");
    wait(800);
}

function wait(sec_or_ms) { outlet(0, Math.round(sec_or_ms)); }

function tick() {
    if (!seq) return;
    var s = seq, k;
    switch (s.phase) {
    case "nf_start":
        messnamed("gate", 0);
        messnamed("rec", 1);
        s.phase = "nf_end";
        wait((NF_TIME + 0.1) * 1000);
        break;
    case "nf_end":
        messnamed("rec", 0);
        s.noise = analyze(0.3, NF_TIME);
        s.phase = "spk_start";
        wait(300);
        break;
    case "spk_start":
        k = s.list[s.idx];
        messnamed("gate", k);
        messnamed("rec", 1);
        status("Measuring speaker " + k + " (" + (s.idx + 1) + " of " + s.list.length + ")...");
        s.phase = "spk_end";
        wait(SPK_TIME * 1000);
        break;
    case "spk_end":
        k = s.list[s.idx];
        messnamed("gate", 0);
        messnamed("rec", 0);
        s.meas[k] = analyze(SEG_START, SPK_TIME - 0.2);
        s.idx++;
        if (s.idx < s.list.length) {
            s.phase = "spk_start";
            wait(GAP_TIME * 1000);
        } else {
            seq = null;
            finish(s);
        }
        break;
    }
}

function finish(s) {
    if (s.mode === "calib") {
        res = compute(s);
        applyCorr();
        for (var k = 1; k <= NSPK; k++) showRow(k);
        writeReport();
        status("Calibration done: correction is on. Press VERIFY to check");
    } else {
        verifyCompute(s);
    }
}

// =====================================================================
//  Signal analysis
// =====================================================================
function readBuf(buf, start, n) {
    var out = (typeof Float64Array !== "undefined") ? new Float64Array(n) : new Array(n);
    var CH = 16384, off = 0;
    while (off < n) {
        var m = Math.min(CH, n - off);
        var v = buf.peek(1, start + off, m);
        if (typeof v === "number") { out[off] = v; }
        else { for (var i = 0; i < m; i++) out[off + i] = v[i]; }
        off += m;
    }
    return out;
}

function analyze(t0, t1) {
    var buf = new Buffer(BUFNAME);
    var total = buf.framecount();
    var s0 = Math.floor(t0 * srate);
    var s1 = Math.min(total, Math.floor(t1 * srate));
    var n = s1 - s0;
    if (n < FFTN) { post("calib: segment too short (" + n + " samples)\n"); return null; }
    var x = readBuf(buf, s0, n);
    var pk = 0;
    for (var i = 0; i < n; i++) { var a = Math.abs(x[i]); if (a > pk) pk = a; }
    var psd = welch(x);
    var pow = bandPowers(psd);
    var db = [];
    for (var b = 0; b < NB; b++) db.push(10 * log10(pow[b] + 1e-30));
    return { pow: pow, db: db, peak: pk };
}

function log10(x) { return Math.log(x) / Math.LN10; }

function newArr(n) {
    var a = (typeof Float64Array !== "undefined") ? new Float64Array(n) : new Array(n);
    if (!(a instanceof Array)) return a;
    for (var i = 0; i < n; i++) a[i] = 0;
    return a;
}

function fft(re, im) {
    var n = re.length, i, j, k, t;
    for (i = 1, j = 0; i < n; i++) {
        var bit = n >> 1;
        for (; j & bit; bit >>= 1) j ^= bit;
        j ^= bit;
        if (i < j) { t = re[i]; re[i] = re[j]; re[j] = t; t = im[i]; im[i] = im[j]; im[j] = t; }
    }
    for (var len = 2; len <= n; len <<= 1) {
        var ang = -2 * Math.PI / len, wr = Math.cos(ang), wi = Math.sin(ang), half = len >> 1;
        for (i = 0; i < n; i += len) {
            var cr = 1, ci = 0;
            for (k = 0; k < half; k++) {
                var a = i + k, b = a + half;
                var xr = re[b] * cr - im[b] * ci, xi = re[b] * ci + im[b] * cr;
                re[b] = re[a] - xr; im[b] = im[a] - xi;
                re[a] += xr; im[a] += xi;
                t = cr * wr - ci * wi; ci = cr * wi + ci * wr; cr = t;
            }
        }
    }
}

function welch(x) {
    var N = FFTN, hop = N >> 1, nb = (N >> 1) + 1;
    var acc = newArr(nb), win = newArr(N), re = newArr(N), im = newArr(N);
    var i, frames = 0;
    for (i = 0; i < N; i++) win[i] = 0.5 - 0.5 * Math.cos(2 * Math.PI * i / N);
    for (var s = 0; s + N <= x.length; s += hop) {
        for (i = 0; i < N; i++) { re[i] = x[s + i] * win[i]; im[i] = 0; }
        fft(re, im);
        for (i = 0; i < nb; i++) acc[i] += re[i] * re[i] + im[i] * im[i];
        frames++;
    }
    for (i = 0; i < nb; i++) acc[i] /= frames;
    return acc;
}

function bandPowers(psd) {
    var df = srate / FFTN, out = [], e = Math.pow(2, 1 / 6);
    for (var b = 0; b < NB; b++) {
        var lo = CENTERS[b] / e, hi = CENTERS[b] * e, p = 0;
        var i0 = Math.max(1, Math.ceil(lo / df)), i1 = Math.min(psd.length - 1, Math.floor(hi / df));
        for (var i = i0; i <= i1; i++) p += psd[i];
        if (i1 < i0) { var c = Math.round(CENTERS[b] / df); if (c < psd.length) p = psd[c]; }
        out.push(p);
    }
    return out;
}

// level in the 500-2000 Hz range, with optional per-band gains (dB)
function level(pow, gdb) {
    var p = 0;
    for (var b = LVL_LO; b <= LVL_HI; b++) p += pow[b] * (gdb ? Math.pow(10, gdb[b] / 10) : 1);
    return 10 * log10(p + 1e-30);
}

// =====================================================================
//  Filters
// =====================================================================
// peaking biquad (RBJ). Max cascade~/biquad~ format: a0 a1 a2 b1 b2
function peq(f0, gdb, q) {
    var A = Math.pow(10, gdb / 40), w = 2 * Math.PI * f0 / srate;
    var al = Math.sin(w) / (2 * q), cw = Math.cos(w);
    var b0 = 1 + al * A, b1 = -2 * cw, b2 = 1 - al * A;
    var a0 = 1 + al / A, a1 = -2 * cw, a2 = 1 - al / A;
    return [b0 / a0, b1 / a0, b2 / a0, a1 / a0, a2 / a0];
}

function magDb(c, f) {
    var w = 2 * Math.PI * f / srate;
    var c1 = Math.cos(w), s1 = Math.sin(w), c2 = Math.cos(2 * w), s2 = Math.sin(2 * w);
    var nr = c[0] + c[1] * c1 + c[2] * c2, ni = -(c[1] * s1 + c[2] * s2);
    var dr = 1 + c[3] * c1 + c[4] * c2, di = -(c[3] * s1 + c[4] * s2);
    return 10 * log10((nr * nr + ni * ni) / (dr * dr + di * di));
}

function filtersGainAtBands(fl) {
    var g = [];
    for (var b = 0; b < NB; b++) {
        var s = 0;
        for (var i = 0; i < fl.length; i++) s += magDb(fl[i].c, CENTERS[b]);
        g.push(s);
    }
    return g;
}

// dev[b] > 0 : this speaker has more energy than the reference in that band
function designEq(dev) {
    var d = dev.slice(), fl = [], blocked = [];
    for (var b = 0; b < NB; b++) blocked.push(false);
    for (var it = 0; it < EQ_MAXF; it++) {
        var bi = -1, bv = 0;
        for (b = EQ_LO; b <= EQ_HI; b++)
            if (!blocked[b] && Math.abs(d[b]) > Math.abs(bv)) { bv = d[b]; bi = b; }
        if (bi < 0 || Math.abs(bv) < EQ_THR) break;
        var sign = bv > 0 ? 1 : -1, half = Math.abs(bv) / 2, lo = bi, hi = bi;
        while (lo - 1 >= EQ_LO && d[lo - 1] * sign >= half) lo--;
        while (hi + 1 <= EQ_HI && d[hi + 1] * sign >= half) hi++;
        var bw = (hi - lo + 1) / 3, p = Math.pow(2, bw);
        var q = Math.sqrt(p) / (p - 1);
        q = Math.max(0.6, Math.min(4.5, q));
        var g = sign > 0 ? -Math.min(bv, EQ_MAXCUT) : Math.min(-bv, EQ_MAXBOOST);
        var fc = Math.round(Math.sqrt(CENTERS[lo] * CENTERS[hi]));
        g = Math.round(g * 10) / 10;
        q = Math.round(q * 100) / 100;
        var f = { f: fc, g: g, q: q, c: peq(fc, g, q) };
        fl.push(f);
        for (b = 0; b < NB; b++) d[b] += magDb(f.c, CENTERS[b]);
        for (b = lo; b <= hi; b++) blocked[b] = true;
    }
    fl.sort(function (a, b) { return a.f - b.f; });
    return fl;
}

// normalised curves (500-2k level = 0 dB) and reference across speakers
function normCurves(meas, list, gainsDb) {
    var norm = {}, avg = [], b, i, k;
    for (b = 0; b < NB; b++) avg.push(0);
    for (i = 0; i < list.length; i++) {
        k = list[i];
        var m = meas[k], L = level(m.pow, gainsDb ? gainsDb[k] : null), n = [];
        for (b = 0; b < NB; b++) n.push(m.db[b] + (gainsDb ? gainsDb[k][b] : 0) - L);
        norm[k] = n;
    }
    // reference = median across speakers (a resonance in a single
    // speaker does not "pollute" the reference for the others)
    for (b = 0; b < NB; b++) {
        var col = [];
        for (i = 0; i < list.length; i++) col.push(norm[list[i]][b]);
        col.sort(function (x, y) { return x - y; });
        var h = col.length >> 1;
        avg[b] = (col.length % 2) ? col[h] : 0.5 * (col[h - 1] + col[h]);
    }
    return { norm: norm, avg: avg };
}

// =====================================================================
//  Computing the proposal
// =====================================================================
function compute(s) {
    var list = [], i, k, b;
    for (i = 0; i < s.list.length; i++) if (s.meas[s.list[i]]) list.push(s.list[i]);
    var r = { list: list, per: {}, sr: srate, noiseDb: s.noise ? level(s.noise.pow) : null, date: new Date() };

    var dmax = 0;
    for (i = 0; i < list.length; i++) dmax = Math.max(dmax, cfg.dist[list[i] - 1]);

    var nc = normCurves(s.meas, list, null);
    for (i = 0; i < list.length; i++) {
        k = list[i];
        var m = s.meas[k], L = level(m.pow);
        var p = { L0: L, snr: s.noise ? L - level(s.noise.pow) : 99, peak: m.peak,
                  delay: Math.min(190, (dmax - cfg.dist[k - 1]) / SPEED * 1000),
                  dist: cfg.dist[k - 1], dac: cfg.dac[k - 1], filters: [], warn: [], verify: null };
        if (list.length >= 2) {
            var dev = [];
            for (b = 0; b < NB; b++) {
                var v = (b >= EQ_LO && b <= EQ_HI) ? nc.norm[k][b] - nc.avg[b] : 0;
                if (s.noise && m.db[b] - s.noise.db[b] < MIN_SNR) v = 0;
                dev.push(v);
            }
            p.filters = designEq(dev);
        }
        p.eqDb = filtersGainAtBands(p.filters);
        p.Lafter = level(m.pow, p.eqDb);
        if (p.snr < MIN_SNR) p.warn.push("low_SNR");
        if (m.peak > 0.98) p.warn.push("input_clipping");
        if (!(cfg.dist[k - 1] > 0)) p.warn.push("missing_distance");
        r.per[k] = p;
    }
    var Lref = 1e9;
    for (i = 0; i < list.length; i++) Lref = Math.min(Lref, r.per[list[i]].Lafter);
    for (i = 0; i < list.length; i++) { k = list[i]; r.per[k].gain = Lref - r.per[k].Lafter; }
    for (k = 1; k <= NSPK; k++) if (cfg.act[k - 1] && !r.per[k]) post("calib: speaker " + k + " not measured\n");
    return r;
}

function verifyCompute(s) {
    var list = [], i, k, b;
    for (i = 0; i < s.list.length; i++) if (s.meas[s.list[i]] && res.per[s.list[i]]) list.push(s.list[i]);
    if (!list.length) { status("Verify failed: no valid measurement"); return; }
    var L = {}, mean = 0, worst = 0;
    for (i = 0; i < list.length; i++) { k = list[i]; L[k] = level(s.meas[k].pow); mean += L[k] / list.length; }
    var nc = normCurves(s.meas, list, null);
    for (i = 0; i < list.length; i++) {
        k = list[i];
        var delta = L[k] - mean, e = 0, nbands = 0;
        for (b = EQ_LO; b <= EQ_HI; b++) {
            if (s.noise && s.meas[k].db[b] - s.noise.db[b] < MIN_SNR) continue;
            var dv = nc.norm[k][b] - nc.avg[b]; e += dv * dv; nbands++;
        }
        res.per[k].verify = { delta: delta, timbre: nbands ? Math.sqrt(e / nbands) : 0 };
        worst = Math.max(worst, Math.abs(delta));
        res.per[k].gain -= delta;              // refine the gain
    }
    var gmax = -1e9;
    for (i = 0; i < list.length; i++) gmax = Math.max(gmax, res.per[list[i]].gain);
    for (i = 0; i < list.length; i++) res.per[list[i]].gain -= gmax;
    applyCorr();
    for (k = 1; k <= NSPK; k++) showRow(k);
    writeReport();
    if (worst <= VERIFY_TOL)
        status("Verify OK: all speakers within +/-" + fmt(worst, 1) + " dB");
    else
        status("Max deviation " + fmt(worst, 1) + " dB: gains refined. Press VERIFY again");
}

// =====================================================================
//  Applying to the audio engine
// =====================================================================
function applyNeutral() {
    for (var k = 1; k <= NSPK; k++) {
        messnamed("g_" + k, 1.0);
        messnamed("d_" + k, 0.0);
        sendList("eq_" + k, [1, 0, 0, 0, 0]);
    }
}

function applyCorr() {
    for (var k = 1; k <= NSPK; k++) {
        var p = res && res.per[k];
        if (!p) { messnamed("g_" + k, 1.0); messnamed("d_" + k, 0.0); sendList("eq_" + k, [1, 0, 0, 0, 0]); continue; }
        messnamed("g_" + k, Math.pow(10, p.gain / 20));
        messnamed("d_" + k, p.delay);
        var c = [];
        for (var i = 0; i < p.filters.length; i++) c = c.concat(p.filters[i].c);
        if (!c.length) c = [1, 0, 0, 0, 0];
        sendList("eq_" + k, c);
    }
}

// =====================================================================
//  Display and report
// =====================================================================
function showRow(k) {
    var p = res && res.per[k];
    if (!p) { messnamed("res_" + k, "set", "-"); return; }
    var t = ["set", "Gain:" + fmt(p.gain, 1) + "dB", "Delay:" + fmt(p.delay, 2) + "ms", "EQ:"];
    if (!p.filters.length) t.push("none");
    for (var i = 0; i < p.filters.length; i++) {
        var f = p.filters[i];
        t.push(f.f + "Hz/" + sgn(f.g, 1) + "dB/Q" + f.q.toFixed(2));
    }
    if (p.verify) t.push("[verify:" + sgn(p.verify.delta, 1) + "dB]");
    for (i = 0; i < p.warn.length; i++) t.push("WARNING:" + p.warn[i]);
    sendList("res_" + k, t);
}

function reportLines() {
    var L = [], i, k, p;
    L.push("Speaker calibration | fs " + Math.round(res.sr) + " Hz | test level " + fmt(cfg.ampdb, 1) + " dBFS");
    if (res.noiseDb !== null) L.push("Reference: levels 500-2000 Hz | EQ relative to the median of all speakers");
    for (i = 0; i < res.list.length; i++) {
        k = res.list[i]; p = res.per[k];
        L.push("Speaker " + k + " | DAC output " + p.dac + " | distance " + fmt(p.dist, 2) + " m | Gain " +
               fmt(p.gain, 1) + " dB | Delay " + fmt(p.delay, 2) + " ms | SNR " + fmt(p.snr, 0) + " dB");
        for (var j = 0; j < p.filters.length; j++) {
            var f = p.filters[j];
            L.push("PEQ " + (j + 1) + " | " + f.f + " Hz | " + sgn(f.g, 1) + " dB | Q " + f.q.toFixed(2));
        }
        if (p.verify) L.push("Verify | level deviation " + sgn(p.verify.delta, 1) + " dB | tonal deviation " + fmt(p.verify.timbre, 1) + " dB rms");
        for (j = 0; j < p.warn.length; j++) L.push("Warning | " + p.warn[j]);
    }
    return L;
}

function writeReport() {
    var L = reportLines();
    outlet(1, "clear");
    post("------------------------------------------------\n");
    for (var i = 0; i < L.length; i++) {
        outlet(1, atoms(L[i]));
        post(L[i] + "\n");
    }
    post("------------------------------------------------\n");
}
