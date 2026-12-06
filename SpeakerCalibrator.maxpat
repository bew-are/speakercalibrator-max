{
	"patcher" : {
		"fileversion" : 1,
		"appversion" : {
			"major" : 9,
			"minor" : 0,
			"revision" : 2,
			"architecture" : "x64",
			"modernui" : 1
		},
		"classnamespace" : "box",
		"rect" : [
			255.0,
			154.0,
			1120.0,
			720.0
		],
		"openinpresentation" : 1,
		"gridsize" : [
			15.0,
			15.0
		],
		"boxes" : [
			{
				"box" : {
					"fontface" : 1,
					"fontsize" : 18.0,
					"id" : "obj-2",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						25.0,
						18.0,
						700.0,
						27.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						25.0,
						18.0,
						700.0,
						27.0
					],
					"text" : "SPEAKER CALIBRATOR  -  measurement microphone at the listening position",
					"textcolor" : [
						1.0,
						1.0,
						1.0,
						1.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-3",
					"linecount" : 4,
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						25.0,
						48.0,
						726.0,
						60.0
					],
					"presentation" : 1,
					"presentation_linecount" : 3,
					"presentation_rect" : [
						25.0,
						48.0,
						1050.0,
						47.0
					],
					"text" : "1) Open the audio settings: Input = your microphone, Output = your DAC.   2) Tick the speakers in use, enter their DAC output and distance (m) from the centre.   3) Microphone at the listening position, at ear height, pointing up (iPhone via Continuity: Mic Mode = Wide Spectrum).   4) CALIBRATE, then VERIFY until 'Verify OK' appears.   5) EXPORT to save the values. Save the patch to remember the setup.",
					"textcolor" : [
						0.85,
						0.88,
						0.92,
						1.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-4",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						25.0,
						520.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"fontsize" : 12.0,
					"id" : "obj-5",
					"linecount" : 2,
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						25.0,
						145.0,
						58.0,
						35.0
					],
					"presentation" : 1,
					"presentation_linecount" : 2,
					"presentation_rect" : [
						25.0,
						145.0,
						58.0,
						35.0
					],
					"text" : ";\rdsp open"
				}
			},
			{
				"box" : {
					"bgcolor" : [
						0.25,
						0.55,
						0.9,
						1.0
					],
					"bgcolor2" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_color" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_color1" : [
						0.25,
						0.55,
						0.9,
						1.0
					],
					"bgfillcolor_color2" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_type" : "gradient",
					"fontface" : 1,
					"fontsize" : 13.0,
					"gradient" : 1,
					"id" : "obj-6",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						175.0,
						145.0,
						90.0,
						23.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						138.0,
						151.0,
						90.0,
						23.0
					],
					"text" : "calibrate",
					"textcolor" : [
						1.0,
						1.0,
						1.0,
						1.0
					]
				}
			},
			{
				"box" : {
					"bgcolor" : [
						0.82,
						0.84,
						0.87,
						1.0
					],
					"bgcolor2" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_color" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_color1" : [
						0.82,
						0.84,
						0.87,
						1.0
					],
					"bgfillcolor_color2" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_type" : "gradient",
					"fontface" : 1,
					"fontsize" : 13.0,
					"gradient" : 1,
					"id" : "obj-7",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						275.0,
						145.0,
						90.0,
						23.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						250.0,
						151.0,
						90.0,
						23.0
					],
					"text" : "verify",
					"textcolor" : [
						0.1,
						0.1,
						0.1,
						1.0
					]
				}
			},
			{
				"box" : {
					"bgcolor" : [
						0.82,
						0.84,
						0.87,
						1.0
					],
					"bgcolor2" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_color" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_color1" : [
						0.82,
						0.84,
						0.87,
						1.0
					],
					"bgfillcolor_color2" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_type" : "gradient",
					"fontface" : 1,
					"fontsize" : 13.0,
					"gradient" : 1,
					"id" : "obj-8",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						375.0,
						145.0,
						80.0,
						23.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						359.0,
						151.0,
						80.0,
						23.0
					],
					"text" : "bypass",
					"textcolor" : [
						0.1,
						0.1,
						0.1,
						1.0
					]
				}
			},
			{
				"box" : {
					"bgcolor" : [
						0.82,
						0.84,
						0.87,
						1.0
					],
					"bgcolor2" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_color" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_color1" : [
						0.82,
						0.84,
						0.87,
						1.0
					],
					"bgfillcolor_color2" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_type" : "gradient",
					"fontface" : 1,
					"fontsize" : 13.0,
					"gradient" : 1,
					"id" : "obj-9",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						465.0,
						145.0,
						80.0,
						23.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						455.0,
						151.0,
						80.0,
						23.0
					],
					"text" : "apply",
					"textcolor" : [
						0.1,
						0.1,
						0.1,
						1.0
					]
				}
			},
			{
				"box" : {
					"bgcolor" : [
						0.82,
						0.84,
						0.87,
						1.0
					],
					"bgcolor2" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_color" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_color1" : [
						0.82,
						0.84,
						0.87,
						1.0
					],
					"bgfillcolor_color2" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_type" : "gradient",
					"fontface" : 1,
					"fontsize" : 13.0,
					"gradient" : 1,
					"id" : "obj-10",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						555.0,
						145.0,
						85.0,
						23.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						553.0,
						151.0,
						85.0,
						23.0
					],
					"text" : "export",
					"textcolor" : [
						0.1,
						0.1,
						0.1,
						1.0
					]
				}
			},
			{
				"box" : {
					"bgcolor" : [
						0.82,
						0.84,
						0.87,
						1.0
					],
					"bgcolor2" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_color" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_color1" : [
						0.82,
						0.84,
						0.87,
						1.0
					],
					"bgfillcolor_color2" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_type" : "gradient",
					"fontface" : 1,
					"fontsize" : 13.0,
					"gradient" : 1,
					"id" : "obj-11",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						650.0,
						145.0,
						60.0,
						23.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						650.0,
						151.0,
						60.0,
						23.0
					],
					"text" : "stop",
					"textcolor" : [
						0.1,
						0.1,
						0.1,
						1.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-12",
					"maxclass" : "ezdac~",
					"numinlets" : 2,
					"numoutlets" : 0,
					"patching_rect" : [
						724.0,
						138.5,
						36.0,
						36.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						720.0,
						144.5,
						36.0,
						36.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-13",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						760.0,
						140.0,
						120.0,
						20.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						760.0,
						140.0,
						120.0,
						20.0
					],
					"text" : "Test level (dBFS)"
				}
			},
			{
				"box" : {
					"format" : 6,
					"id" : "obj-14",
					"maxclass" : "flonum",
					"maximum" : 0.0,
					"minimum" : -60.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"bang"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						880.0,
						140.0,
						60.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						880.0,
						140.0,
						60.0,
						22.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-15",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						880.0,
						520.0,
						104.0,
						22.0
					],
					"text" : "prepend amp"
				}
			},
			{
				"box" : {
					"id" : "obj-16",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						1000.0,
						520.0,
						80.0,
						22.0
					],
					"text" : "r ui_amp"
				}
			},
			{
				"box" : {
					"id" : "obj-17",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						760.0,
						165.0,
						120.0,
						20.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						760.0,
						165.0,
						120.0,
						20.0
					],
					"text" : "Mic input"
				}
			},
			{
				"box" : {
					"id" : "obj-18",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						"signal"
					],
					"patching_rect" : [
						910.0,
						493.0,
						64.0,
						22.0
					],
					"text" : "adc~ 1"
				}
			},
			{
				"box" : {
					"id" : "obj-19",
					"maxclass" : "meter~",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						"float"
					],
					"patching_rect" : [
						880.0,
						168.0,
						200.0,
						12.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						880.0,
						168.0,
						200.0,
						12.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-20",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						25.0,
						560.0,
						80.0,
						22.0
					],
					"text" : "r status"
				}
			},
			{
				"box" : {
					"bgcolor" : [
						1.0,
						0.97,
						0.85,
						1.0
					],
					"bgcolor2" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_color" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_color1" : [
						1.0,
						0.97,
						0.85,
						1.0
					],
					"bgfillcolor_color2" : [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_type" : "gradient",
					"fontsize" : 13.0,
					"gradient" : 1,
					"id" : "obj-21",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						25.0,
						185.0,
						1060.0,
						23.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						25.0,
						185.0,
						1060.0,
						23.0
					],
					"text" : "-"
				}
			},
			{
				"box" : {
					"fontface" : 1,
					"id" : "obj-22",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						25.0,
						225.0,
						220.0,
						20.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						25.0,
						225.0,
						220.0,
						20.0
					],
					"text" : "Speaker"
				}
			},
			{
				"box" : {
					"fontface" : 1,
					"id" : "obj-23",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						110.0,
						225.0,
						220.0,
						20.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						110.0,
						225.0,
						220.0,
						20.0
					],
					"text" : "Active"
				}
			},
			{
				"box" : {
					"fontface" : 1,
					"id" : "obj-24",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						160.0,
						225.0,
						220.0,
						20.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						160.0,
						225.0,
						220.0,
						20.0
					],
					"text" : "DAC output"
				}
			},
			{
				"box" : {
					"fontface" : 1,
					"id" : "obj-25",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						240.0,
						225.0,
						220.0,
						20.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						240.0,
						225.0,
						220.0,
						20.0
					],
					"text" : "Distance m"
				}
			},
			{
				"box" : {
					"fontface" : 1,
					"id" : "obj-26",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						330.0,
						225.0,
						220.0,
						20.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						330.0,
						225.0,
						220.0,
						20.0
					],
					"text" : "Proposal (gain | delay | PEQ filters)"
				}
			},
			{
				"box" : {
					"id" : "obj-27",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						25.0,
						253.0,
						80.0,
						20.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						25.0,
						253.0,
						80.0,
						20.0
					],
					"text" : "Speaker 1"
				}
			},
			{
				"box" : {
					"id" : "obj-28",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						"int"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						120.0,
						253.0,
						22.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						120.0,
						253.0,
						22.0,
						22.0
					],
					"svg" : ""
				}
			},
			{
				"box" : {
					"id" : "obj-29",
					"maxclass" : "number",
					"maximum" : 128,
					"minimum" : 1,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"bang"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						160.0,
						253.0,
						55.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						160.0,
						253.0,
						55.0,
						22.0
					]
				}
			},
			{
				"box" : {
					"format" : 6,
					"id" : "obj-30",
					"maxclass" : "flonum",
					"maximum" : 100.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"bang"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						240.0,
						253.0,
						65.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						240.0,
						253.0,
						65.0,
						22.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-31",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						330.0,
						253.0,
						755.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						330.0,
						253.0,
						755.0,
						22.0
					],
					"text" : "-"
				}
			},
			{
				"box" : {
					"id" : "obj-32",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						25.0,
						600.0,
						144.0,
						22.0
					],
					"text" : "prepend active 1"
				}
			},
			{
				"box" : {
					"id" : "obj-33",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						176.0,
						600.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-34",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						283.0,
						600.0,
						95.0,
						22.0
					],
					"text" : "r ui_act_1"
				}
			},
			{
				"box" : {
					"id" : "obj-35",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						392.0,
						600.0,
						120.0,
						22.0
					],
					"text" : "prepend dac 1"
				}
			},
			{
				"box" : {
					"id" : "obj-36",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						522.0,
						600.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-37",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						620.0,
						600.0,
						95.0,
						22.0
					],
					"text" : "r ui_dac_1"
				}
			},
			{
				"box" : {
					"id" : "obj-38",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						724.0,
						600.0,
						128.0,
						22.0
					],
					"text" : "prepend dist 1"
				}
			},
			{
				"box" : {
					"id" : "obj-39",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						866.0,
						600.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-40",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						972.0,
						600.0,
						95.0,
						22.0
					],
					"text" : "r ui_dist_1"
				}
			},
			{
				"box" : {
					"id" : "obj-41",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						1082.0,
						600.0,
						72.0,
						22.0
					],
					"text" : "r res_1"
				}
			},
			{
				"box" : {
					"id" : "obj-42",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						25.0,
						283.0,
						80.0,
						20.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						25.0,
						283.0,
						80.0,
						20.0
					],
					"text" : "Speaker 2"
				}
			},
			{
				"box" : {
					"id" : "obj-43",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						"int"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						120.0,
						283.0,
						22.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						120.0,
						283.0,
						22.0,
						22.0
					],
					"svg" : ""
				}
			},
			{
				"box" : {
					"id" : "obj-44",
					"maxclass" : "number",
					"maximum" : 128,
					"minimum" : 1,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"bang"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						160.0,
						283.0,
						55.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						160.0,
						283.0,
						55.0,
						22.0
					]
				}
			},
			{
				"box" : {
					"format" : 6,
					"id" : "obj-45",
					"maxclass" : "flonum",
					"maximum" : 100.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"bang"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						240.0,
						283.0,
						65.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						240.0,
						283.0,
						65.0,
						22.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-46",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						330.0,
						283.0,
						755.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						330.0,
						283.0,
						755.0,
						22.0
					],
					"text" : "-"
				}
			},
			{
				"box" : {
					"id" : "obj-47",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						25.0,
						630.0,
						144.0,
						22.0
					],
					"text" : "prepend active 2"
				}
			},
			{
				"box" : {
					"id" : "obj-48",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						176.0,
						630.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-49",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						283.0,
						630.0,
						95.0,
						22.0
					],
					"text" : "r ui_act_2"
				}
			},
			{
				"box" : {
					"id" : "obj-50",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						392.0,
						630.0,
						120.0,
						22.0
					],
					"text" : "prepend dac 2"
				}
			},
			{
				"box" : {
					"id" : "obj-51",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						522.0,
						630.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-52",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						620.0,
						630.0,
						95.0,
						22.0
					],
					"text" : "r ui_dac_2"
				}
			},
			{
				"box" : {
					"id" : "obj-53",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						724.0,
						630.0,
						128.0,
						22.0
					],
					"text" : "prepend dist 2"
				}
			},
			{
				"box" : {
					"id" : "obj-54",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						866.0,
						630.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-55",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						972.0,
						630.0,
						95.0,
						22.0
					],
					"text" : "r ui_dist_2"
				}
			},
			{
				"box" : {
					"id" : "obj-56",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						1082.0,
						630.0,
						72.0,
						22.0
					],
					"text" : "r res_2"
				}
			},
			{
				"box" : {
					"id" : "obj-57",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						25.0,
						313.0,
						80.0,
						20.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						25.0,
						313.0,
						80.0,
						20.0
					],
					"text" : "Speaker 3"
				}
			},
			{
				"box" : {
					"id" : "obj-58",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						"int"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						120.0,
						313.0,
						22.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						120.0,
						313.0,
						22.0,
						22.0
					],
					"svg" : ""
				}
			},
			{
				"box" : {
					"id" : "obj-59",
					"maxclass" : "number",
					"maximum" : 128,
					"minimum" : 1,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"bang"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						160.0,
						313.0,
						55.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						160.0,
						313.0,
						55.0,
						22.0
					]
				}
			},
			{
				"box" : {
					"format" : 6,
					"id" : "obj-60",
					"maxclass" : "flonum",
					"maximum" : 100.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"bang"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						240.0,
						313.0,
						65.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						240.0,
						313.0,
						65.0,
						22.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-61",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						330.0,
						313.0,
						755.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						330.0,
						313.0,
						755.0,
						22.0
					],
					"text" : "-"
				}
			},
			{
				"box" : {
					"id" : "obj-62",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						25.0,
						660.0,
						144.0,
						22.0
					],
					"text" : "prepend active 3"
				}
			},
			{
				"box" : {
					"id" : "obj-63",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						176.0,
						660.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-64",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						283.0,
						660.0,
						95.0,
						22.0
					],
					"text" : "r ui_act_3"
				}
			},
			{
				"box" : {
					"id" : "obj-65",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						392.0,
						660.0,
						120.0,
						22.0
					],
					"text" : "prepend dac 3"
				}
			},
			{
				"box" : {
					"id" : "obj-66",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						522.0,
						660.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-67",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						620.0,
						660.0,
						95.0,
						22.0
					],
					"text" : "r ui_dac_3"
				}
			},
			{
				"box" : {
					"id" : "obj-68",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						724.0,
						660.0,
						128.0,
						22.0
					],
					"text" : "prepend dist 3"
				}
			},
			{
				"box" : {
					"id" : "obj-69",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						866.0,
						660.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-70",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						972.0,
						660.0,
						95.0,
						22.0
					],
					"text" : "r ui_dist_3"
				}
			},
			{
				"box" : {
					"id" : "obj-71",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						1082.0,
						660.0,
						72.0,
						22.0
					],
					"text" : "r res_3"
				}
			},
			{
				"box" : {
					"id" : "obj-72",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						25.0,
						343.0,
						80.0,
						20.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						25.0,
						343.0,
						80.0,
						20.0
					],
					"text" : "Speaker 4"
				}
			},
			{
				"box" : {
					"id" : "obj-73",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						"int"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						120.0,
						343.0,
						22.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						120.0,
						343.0,
						22.0,
						22.0
					],
					"svg" : ""
				}
			},
			{
				"box" : {
					"id" : "obj-74",
					"maxclass" : "number",
					"maximum" : 128,
					"minimum" : 1,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"bang"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						160.0,
						343.0,
						55.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						160.0,
						343.0,
						55.0,
						22.0
					]
				}
			},
			{
				"box" : {
					"format" : 6,
					"id" : "obj-75",
					"maxclass" : "flonum",
					"maximum" : 100.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"bang"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						240.0,
						343.0,
						65.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						240.0,
						343.0,
						65.0,
						22.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-76",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						330.0,
						343.0,
						755.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						330.0,
						343.0,
						755.0,
						22.0
					],
					"text" : "-"
				}
			},
			{
				"box" : {
					"id" : "obj-77",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						25.0,
						690.0,
						144.0,
						22.0
					],
					"text" : "prepend active 4"
				}
			},
			{
				"box" : {
					"id" : "obj-78",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						176.0,
						690.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-79",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						283.0,
						690.0,
						95.0,
						22.0
					],
					"text" : "r ui_act_4"
				}
			},
			{
				"box" : {
					"id" : "obj-80",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						392.0,
						690.0,
						120.0,
						22.0
					],
					"text" : "prepend dac 4"
				}
			},
			{
				"box" : {
					"id" : "obj-81",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						522.0,
						690.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-82",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						620.0,
						690.0,
						95.0,
						22.0
					],
					"text" : "r ui_dac_4"
				}
			},
			{
				"box" : {
					"id" : "obj-83",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						724.0,
						690.0,
						128.0,
						22.0
					],
					"text" : "prepend dist 4"
				}
			},
			{
				"box" : {
					"id" : "obj-84",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						866.0,
						690.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-85",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						972.0,
						690.0,
						95.0,
						22.0
					],
					"text" : "r ui_dist_4"
				}
			},
			{
				"box" : {
					"id" : "obj-86",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						1082.0,
						690.0,
						72.0,
						22.0
					],
					"text" : "r res_4"
				}
			},
			{
				"box" : {
					"id" : "obj-87",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						25.0,
						373.0,
						80.0,
						20.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						25.0,
						373.0,
						80.0,
						20.0
					],
					"text" : "Speaker 5"
				}
			},
			{
				"box" : {
					"id" : "obj-88",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						"int"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						120.0,
						373.0,
						22.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						120.0,
						373.0,
						22.0,
						22.0
					],
					"svg" : ""
				}
			},
			{
				"box" : {
					"id" : "obj-89",
					"maxclass" : "number",
					"maximum" : 128,
					"minimum" : 1,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"bang"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						160.0,
						373.0,
						55.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						160.0,
						373.0,
						55.0,
						22.0
					]
				}
			},
			{
				"box" : {
					"format" : 6,
					"id" : "obj-90",
					"maxclass" : "flonum",
					"maximum" : 100.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"bang"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						240.0,
						373.0,
						65.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						240.0,
						373.0,
						65.0,
						22.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-91",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						330.0,
						373.0,
						755.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						330.0,
						373.0,
						755.0,
						22.0
					],
					"text" : "-"
				}
			},
			{
				"box" : {
					"id" : "obj-92",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						25.0,
						720.0,
						144.0,
						22.0
					],
					"text" : "prepend active 5"
				}
			},
			{
				"box" : {
					"id" : "obj-93",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						176.0,
						720.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-94",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						283.0,
						720.0,
						95.0,
						22.0
					],
					"text" : "r ui_act_5"
				}
			},
			{
				"box" : {
					"id" : "obj-95",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						392.0,
						720.0,
						120.0,
						22.0
					],
					"text" : "prepend dac 5"
				}
			},
			{
				"box" : {
					"id" : "obj-96",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						522.0,
						720.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-97",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						620.0,
						720.0,
						95.0,
						22.0
					],
					"text" : "r ui_dac_5"
				}
			},
			{
				"box" : {
					"id" : "obj-98",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						724.0,
						720.0,
						128.0,
						22.0
					],
					"text" : "prepend dist 5"
				}
			},
			{
				"box" : {
					"id" : "obj-99",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						866.0,
						720.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-100",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						972.0,
						720.0,
						95.0,
						22.0
					],
					"text" : "r ui_dist_5"
				}
			},
			{
				"box" : {
					"id" : "obj-101",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						1082.0,
						720.0,
						72.0,
						22.0
					],
					"text" : "r res_5"
				}
			},
			{
				"box" : {
					"id" : "obj-102",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						25.0,
						403.0,
						80.0,
						20.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						25.0,
						403.0,
						80.0,
						20.0
					],
					"text" : "Speaker 6"
				}
			},
			{
				"box" : {
					"id" : "obj-103",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						"int"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						120.0,
						403.0,
						22.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						120.0,
						403.0,
						22.0,
						22.0
					],
					"svg" : ""
				}
			},
			{
				"box" : {
					"id" : "obj-104",
					"maxclass" : "number",
					"maximum" : 128,
					"minimum" : 1,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"bang"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						160.0,
						403.0,
						55.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						160.0,
						403.0,
						55.0,
						22.0
					]
				}
			},
			{
				"box" : {
					"format" : 6,
					"id" : "obj-105",
					"maxclass" : "flonum",
					"maximum" : 100.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"bang"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						240.0,
						403.0,
						65.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						240.0,
						403.0,
						65.0,
						22.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-106",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						330.0,
						403.0,
						755.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						330.0,
						403.0,
						755.0,
						22.0
					],
					"text" : "-"
				}
			},
			{
				"box" : {
					"id" : "obj-107",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						25.0,
						750.0,
						144.0,
						22.0
					],
					"text" : "prepend active 6"
				}
			},
			{
				"box" : {
					"id" : "obj-108",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						176.0,
						750.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-109",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						283.0,
						750.0,
						95.0,
						22.0
					],
					"text" : "r ui_act_6"
				}
			},
			{
				"box" : {
					"id" : "obj-110",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						392.0,
						750.0,
						120.0,
						22.0
					],
					"text" : "prepend dac 6"
				}
			},
			{
				"box" : {
					"id" : "obj-111",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						522.0,
						750.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-112",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						620.0,
						750.0,
						95.0,
						22.0
					],
					"text" : "r ui_dac_6"
				}
			},
			{
				"box" : {
					"id" : "obj-113",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						724.0,
						750.0,
						128.0,
						22.0
					],
					"text" : "prepend dist 6"
				}
			},
			{
				"box" : {
					"id" : "obj-114",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						866.0,
						750.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-115",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						972.0,
						750.0,
						95.0,
						22.0
					],
					"text" : "r ui_dist_6"
				}
			},
			{
				"box" : {
					"id" : "obj-116",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						1082.0,
						750.0,
						72.0,
						22.0
					],
					"text" : "r res_6"
				}
			},
			{
				"box" : {
					"id" : "obj-117",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						25.0,
						433.0,
						80.0,
						20.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						25.0,
						433.0,
						80.0,
						20.0
					],
					"text" : "Speaker 7"
				}
			},
			{
				"box" : {
					"id" : "obj-118",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						"int"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						120.0,
						433.0,
						22.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						120.0,
						433.0,
						22.0,
						22.0
					],
					"svg" : ""
				}
			},
			{
				"box" : {
					"id" : "obj-119",
					"maxclass" : "number",
					"maximum" : 128,
					"minimum" : 1,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"bang"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						160.0,
						433.0,
						55.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						160.0,
						433.0,
						55.0,
						22.0
					]
				}
			},
			{
				"box" : {
					"format" : 6,
					"id" : "obj-120",
					"maxclass" : "flonum",
					"maximum" : 100.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"bang"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						240.0,
						433.0,
						65.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						240.0,
						433.0,
						65.0,
						22.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-121",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						330.0,
						433.0,
						755.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						330.0,
						433.0,
						755.0,
						22.0
					],
					"text" : "-"
				}
			},
			{
				"box" : {
					"id" : "obj-122",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						25.0,
						780.0,
						144.0,
						22.0
					],
					"text" : "prepend active 7"
				}
			},
			{
				"box" : {
					"id" : "obj-123",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						176.0,
						780.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-124",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						283.0,
						780.0,
						95.0,
						22.0
					],
					"text" : "r ui_act_7"
				}
			},
			{
				"box" : {
					"id" : "obj-125",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						392.0,
						780.0,
						120.0,
						22.0
					],
					"text" : "prepend dac 7"
				}
			},
			{
				"box" : {
					"id" : "obj-126",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						522.0,
						780.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-127",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						620.0,
						780.0,
						95.0,
						22.0
					],
					"text" : "r ui_dac_7"
				}
			},
			{
				"box" : {
					"id" : "obj-128",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						724.0,
						780.0,
						128.0,
						22.0
					],
					"text" : "prepend dist 7"
				}
			},
			{
				"box" : {
					"id" : "obj-129",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						866.0,
						780.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-130",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						972.0,
						780.0,
						95.0,
						22.0
					],
					"text" : "r ui_dist_7"
				}
			},
			{
				"box" : {
					"id" : "obj-131",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						1082.0,
						780.0,
						72.0,
						22.0
					],
					"text" : "r res_7"
				}
			},
			{
				"box" : {
					"id" : "obj-132",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						25.0,
						463.0,
						80.0,
						20.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						25.0,
						463.0,
						80.0,
						20.0
					],
					"text" : "Speaker 8"
				}
			},
			{
				"box" : {
					"id" : "obj-133",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						"int"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						120.0,
						463.0,
						22.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						120.0,
						463.0,
						22.0,
						22.0
					],
					"svg" : ""
				}
			},
			{
				"box" : {
					"id" : "obj-134",
					"maxclass" : "number",
					"maximum" : 128,
					"minimum" : 1,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"bang"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						160.0,
						463.0,
						55.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						160.0,
						463.0,
						55.0,
						22.0
					]
				}
			},
			{
				"box" : {
					"format" : 6,
					"id" : "obj-135",
					"maxclass" : "flonum",
					"maximum" : 100.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [
						"",
						"bang"
					],
					"parameter_enable" : 0,
					"patching_rect" : [
						240.0,
						463.0,
						65.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						240.0,
						463.0,
						65.0,
						22.0
					]
				}
			},
			{
				"box" : {
					"id" : "obj-136",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						330.0,
						463.0,
						755.0,
						22.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						330.0,
						463.0,
						755.0,
						22.0
					],
					"text" : "-"
				}
			},
			{
				"box" : {
					"id" : "obj-137",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						25.0,
						810.0,
						144.0,
						22.0
					],
					"text" : "prepend active 8"
				}
			},
			{
				"box" : {
					"id" : "obj-138",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						176.0,
						810.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-139",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						283.0,
						810.0,
						95.0,
						22.0
					],
					"text" : "r ui_act_8"
				}
			},
			{
				"box" : {
					"id" : "obj-140",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						392.0,
						810.0,
						120.0,
						22.0
					],
					"text" : "prepend dac 8"
				}
			},
			{
				"box" : {
					"id" : "obj-141",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						522.0,
						810.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-142",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						620.0,
						810.0,
						95.0,
						22.0
					],
					"text" : "r ui_dac_8"
				}
			},
			{
				"box" : {
					"id" : "obj-143",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						724.0,
						810.0,
						128.0,
						22.0
					],
					"text" : "prepend dist 8"
				}
			},
			{
				"box" : {
					"id" : "obj-144",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						866.0,
						810.0,
						88.0,
						22.0
					],
					"text" : "s tocalib"
				}
			},
			{
				"box" : {
					"id" : "obj-145",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						972.0,
						810.0,
						95.0,
						22.0
					],
					"text" : "r ui_dist_8"
				}
			},
			{
				"box" : {
					"id" : "obj-146",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [
						""
					],
					"patching_rect" : [
						1082.0,
						810.0,
						72.0,
						22.0
					],
					"text" : "r res_8"
				}
			},
			{
				"box" : {
					"id" : "obj-147",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 0,
					"patcher" : {
						"fileversion" : 1,
						"appversion" : {
							"major" : 9,
							"minor" : 0,
							"revision" : 2,
							"architecture" : "x64",
							"modernui" : 1
						},
						"classnamespace" : "box",
						"rect" : [
							100.0,
							100.0,
							1300.0,
							760.0
						],
						"gridsize" : [
							15.0,
							15.0
						],
						"boxes" : [
							{
								"box" : {
									"id" : "obj-1",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [
										20.0,
										10.0,
										700.0,
										20.0
									],
									"text" : "AUDIO ENGINE - no need to edit it. All the logic is in calib.js (same folder as the patch)."
								}
							},
							{
								"box" : {
									"id" : "obj-2",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										20.0,
										50.0,
										88.0,
										22.0
									],
									"text" : "r tocalib"
								}
							},
							{
								"box" : {
									"filename" : "calib.js",
									"id" : "obj-3",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [
										"",
										""
									],
									"patching_rect" : [
										20.0,
										200.0,
										120.0,
										22.0
									],
									"saved_object_attributes" : {
										"parameter_enable" : 0
									},
									"text" : "v8 calib.js",
									"textfile" : {
										"filename" : "calib.js",
										"flags" : 0,
										"embed" : 0,
										"autowatch" : 1
									}
								}
							},
							{
								"box" : {
									"id" : "obj-4",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										"bang"
									],
									"patching_rect" : [
										160.0,
										50.0,
										80.0,
										22.0
									],
									"text" : "loadbang"
								}
							},
							{
								"box" : {
									"id" : "obj-5",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										160.0,
										80.0,
										80.0,
										22.0
									],
									"text" : "deferlow"
								}
							},
							{
								"box" : {
									"id" : "obj-6",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										160.0,
										110.0,
										40.0,
										22.0
									],
									"text" : "init"
								}
							},
							{
								"box" : {
									"id" : "obj-7",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										260.0,
										50.0,
										72.0,
										22.0
									],
									"text" : "r getsr"
								}
							},
							{
								"box" : {
									"id" : "obj-8",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 4,
									"outlettype" : [
										"int",
										"float",
										"int",
										"int"
									],
									"patching_rect" : [
										260.0,
										80.0,
										88.0,
										22.0
									],
									"text" : "dspstate~"
								}
							},
							{
								"box" : {
									"id" : "obj-9",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										260.0,
										140.0,
										96.0,
										22.0
									],
									"text" : "prepend sr"
								}
							},
							{
								"box" : {
									"id" : "obj-10",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										"bang"
									],
									"patching_rect" : [
										20.0,
										250.0,
										40.0,
										22.0
									],
									"text" : "del"
								}
							},
							{
								"box" : {
									"id" : "obj-11",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										20.0,
										280.0,
										40.0,
										22.0
									],
									"text" : "tick"
								}
							},
							{
								"box" : {
									"id" : "obj-12",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [
										"",
										"bang",
										"int"
									],
									"patching_rect" : [
										150.0,
										250.0,
										48.0,
										22.0
									],
									"text" : "text"
								}
							},
							{
								"box" : {
									"id" : "obj-13",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [
										150.0,
										275.0,
										260.0,
										20.0
									],
									"text" : "<- double-click: report of the last measurement"
								}
							},
							{
								"box" : {
									"data" : {
										"act" : [
											1,
											1,
											0,
											0,
											0,
											0,
											0,
											0
										],
										"dac" : [
											1,
											2,
											3,
											4,
											5,
											6,
											7,
											8
										],
										"dist" : [
											2,
											2,
											2,
											2,
											2,
											2,
											2,
											2
										],
										"ampdb" : -20
									},
									"id" : "obj-14",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 5,
									"outlettype" : [
										"dictionary",
										"",
										"",
										"",
										""
									],
									"patching_rect" : [
										380.0,
										50.0,
										190.0,
										22.0
									],
									"saved_object_attributes" : {
										"embed" : 1,
										"legacy" : 1,
										"parameter_enable" : 0,
										"parameter_mappable" : 0
									},
									"text" : "dict calib_config @embed 1"
								}
							},
							{
								"box" : {
									"id" : "obj-15",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [
										380.0,
										75.0,
										300.0,
										20.0
									],
									"text" : "configuration saved inside the patch"
								}
							},
							{
								"box" : {
									"id" : "obj-16",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										20.0,
										360.0,
										56.0,
										22.0
									],
									"text" : "pink~"
								}
							},
							{
								"box" : {
									"id" : "obj-17",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										20.0,
										400.0,
										64.0,
										22.0
									],
									"text" : "*~ 0.1"
								}
							},
							{
								"box" : {
									"id" : "obj-18",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										90.0,
										370.0,
										88.0,
										22.0
									],
									"text" : "r testamp"
								}
							},
							{
								"box" : {
									"id" : "obj-19",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 8,
									"outlettype" : [
										"signal",
										"signal",
										"signal",
										"signal",
										"signal",
										"signal",
										"signal",
										"signal"
									],
									"patching_rect" : [
										20.0,
										460.0,
										200.0,
										22.0
									],
									"text" : "gate~ 8"
								}
							},
							{
								"box" : {
									"id" : "obj-20",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										20.0,
										430.0,
										64.0,
										22.0
									],
									"text" : "r gate"
								}
							},
							{
								"box" : {
									"id" : "obj-21",
									"maxclass" : "newobj",
									"numinlets" : 8,
									"numoutlets" : 0,
									"patching_rect" : [
										20.0,
										720.0,
										1100.0,
										22.0
									],
									"text" : "dac~ 1 2 3 4 5 6 7 8"
								}
							},
							{
								"box" : {
									"id" : "obj-22",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										20.0,
										690.0,
										80.0,
										22.0
									],
									"text" : "r dacmap"
								}
							},
							{
								"box" : {
									"id" : "obj-23",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										20.0,
										520.0,
										56.0,
										22.0
									],
									"text" : "*~ 1."
								}
							},
							{
								"box" : {
									"id" : "obj-24",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										70.0,
										495.0,
										56.0,
										22.0
									],
									"text" : "r g_1"
								}
							},
							{
								"box" : {
									"id" : "obj-25",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										"tapconnect"
									],
									"patching_rect" : [
										20.0,
										560.0,
										96.0,
										22.0
									],
									"text" : "tapin~ 200"
								}
							},
							{
								"box" : {
									"id" : "obj-26",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										20.0,
										600.0,
										88.0,
										22.0
									],
									"text" : "tapout~ 0"
								}
							},
							{
								"box" : {
									"id" : "obj-27",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										90.0,
										580.0,
										56.0,
										22.0
									],
									"text" : "r d_1"
								}
							},
							{
								"box" : {
									"id" : "obj-28",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										20.0,
										645.0,
										80.0,
										22.0
									],
									"text" : "cascade~"
								}
							},
							{
								"box" : {
									"id" : "obj-29",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										90.0,
										625.0,
										64.0,
										22.0
									],
									"text" : "r eq_1"
								}
							},
							{
								"box" : {
									"id" : "obj-30",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										160.0,
										520.0,
										56.0,
										22.0
									],
									"text" : "*~ 1."
								}
							},
							{
								"box" : {
									"id" : "obj-31",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										210.0,
										495.0,
										56.0,
										22.0
									],
									"text" : "r g_2"
								}
							},
							{
								"box" : {
									"id" : "obj-32",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										"tapconnect"
									],
									"patching_rect" : [
										160.0,
										560.0,
										96.0,
										22.0
									],
									"text" : "tapin~ 200"
								}
							},
							{
								"box" : {
									"id" : "obj-33",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										160.0,
										600.0,
										88.0,
										22.0
									],
									"text" : "tapout~ 0"
								}
							},
							{
								"box" : {
									"id" : "obj-34",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										230.0,
										580.0,
										56.0,
										22.0
									],
									"text" : "r d_2"
								}
							},
							{
								"box" : {
									"id" : "obj-35",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										160.0,
										645.0,
										80.0,
										22.0
									],
									"text" : "cascade~"
								}
							},
							{
								"box" : {
									"id" : "obj-36",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										230.0,
										625.0,
										64.0,
										22.0
									],
									"text" : "r eq_2"
								}
							},
							{
								"box" : {
									"id" : "obj-37",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										300.0,
										520.0,
										56.0,
										22.0
									],
									"text" : "*~ 1."
								}
							},
							{
								"box" : {
									"id" : "obj-38",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										350.0,
										495.0,
										56.0,
										22.0
									],
									"text" : "r g_3"
								}
							},
							{
								"box" : {
									"id" : "obj-39",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										"tapconnect"
									],
									"patching_rect" : [
										300.0,
										560.0,
										96.0,
										22.0
									],
									"text" : "tapin~ 200"
								}
							},
							{
								"box" : {
									"id" : "obj-40",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										300.0,
										600.0,
										88.0,
										22.0
									],
									"text" : "tapout~ 0"
								}
							},
							{
								"box" : {
									"id" : "obj-41",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										370.0,
										580.0,
										56.0,
										22.0
									],
									"text" : "r d_3"
								}
							},
							{
								"box" : {
									"id" : "obj-42",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										300.0,
										645.0,
										80.0,
										22.0
									],
									"text" : "cascade~"
								}
							},
							{
								"box" : {
									"id" : "obj-43",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										370.0,
										625.0,
										64.0,
										22.0
									],
									"text" : "r eq_3"
								}
							},
							{
								"box" : {
									"id" : "obj-44",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										440.0,
										520.0,
										56.0,
										22.0
									],
									"text" : "*~ 1."
								}
							},
							{
								"box" : {
									"id" : "obj-45",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										490.0,
										495.0,
										56.0,
										22.0
									],
									"text" : "r g_4"
								}
							},
							{
								"box" : {
									"id" : "obj-46",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										"tapconnect"
									],
									"patching_rect" : [
										440.0,
										560.0,
										96.0,
										22.0
									],
									"text" : "tapin~ 200"
								}
							},
							{
								"box" : {
									"id" : "obj-47",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										440.0,
										600.0,
										88.0,
										22.0
									],
									"text" : "tapout~ 0"
								}
							},
							{
								"box" : {
									"id" : "obj-48",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										510.0,
										580.0,
										56.0,
										22.0
									],
									"text" : "r d_4"
								}
							},
							{
								"box" : {
									"id" : "obj-49",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										440.0,
										645.0,
										80.0,
										22.0
									],
									"text" : "cascade~"
								}
							},
							{
								"box" : {
									"id" : "obj-50",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										510.0,
										625.0,
										64.0,
										22.0
									],
									"text" : "r eq_4"
								}
							},
							{
								"box" : {
									"id" : "obj-51",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										580.0,
										520.0,
										56.0,
										22.0
									],
									"text" : "*~ 1."
								}
							},
							{
								"box" : {
									"id" : "obj-52",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										630.0,
										495.0,
										56.0,
										22.0
									],
									"text" : "r g_5"
								}
							},
							{
								"box" : {
									"id" : "obj-53",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										"tapconnect"
									],
									"patching_rect" : [
										580.0,
										560.0,
										96.0,
										22.0
									],
									"text" : "tapin~ 200"
								}
							},
							{
								"box" : {
									"id" : "obj-54",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										580.0,
										600.0,
										88.0,
										22.0
									],
									"text" : "tapout~ 0"
								}
							},
							{
								"box" : {
									"id" : "obj-55",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										650.0,
										580.0,
										56.0,
										22.0
									],
									"text" : "r d_5"
								}
							},
							{
								"box" : {
									"id" : "obj-56",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										580.0,
										645.0,
										80.0,
										22.0
									],
									"text" : "cascade~"
								}
							},
							{
								"box" : {
									"id" : "obj-57",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										650.0,
										625.0,
										64.0,
										22.0
									],
									"text" : "r eq_5"
								}
							},
							{
								"box" : {
									"id" : "obj-58",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										720.0,
										520.0,
										56.0,
										22.0
									],
									"text" : "*~ 1."
								}
							},
							{
								"box" : {
									"id" : "obj-59",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										770.0,
										495.0,
										56.0,
										22.0
									],
									"text" : "r g_6"
								}
							},
							{
								"box" : {
									"id" : "obj-60",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										"tapconnect"
									],
									"patching_rect" : [
										720.0,
										560.0,
										96.0,
										22.0
									],
									"text" : "tapin~ 200"
								}
							},
							{
								"box" : {
									"id" : "obj-61",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										720.0,
										600.0,
										88.0,
										22.0
									],
									"text" : "tapout~ 0"
								}
							},
							{
								"box" : {
									"id" : "obj-62",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										790.0,
										580.0,
										56.0,
										22.0
									],
									"text" : "r d_6"
								}
							},
							{
								"box" : {
									"id" : "obj-63",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										720.0,
										645.0,
										80.0,
										22.0
									],
									"text" : "cascade~"
								}
							},
							{
								"box" : {
									"id" : "obj-64",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										790.0,
										625.0,
										64.0,
										22.0
									],
									"text" : "r eq_6"
								}
							},
							{
								"box" : {
									"id" : "obj-65",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										860.0,
										520.0,
										56.0,
										22.0
									],
									"text" : "*~ 1."
								}
							},
							{
								"box" : {
									"id" : "obj-66",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										910.0,
										495.0,
										56.0,
										22.0
									],
									"text" : "r g_7"
								}
							},
							{
								"box" : {
									"id" : "obj-67",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										"tapconnect"
									],
									"patching_rect" : [
										860.0,
										560.0,
										96.0,
										22.0
									],
									"text" : "tapin~ 200"
								}
							},
							{
								"box" : {
									"id" : "obj-68",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										860.0,
										600.0,
										88.0,
										22.0
									],
									"text" : "tapout~ 0"
								}
							},
							{
								"box" : {
									"id" : "obj-69",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										930.0,
										580.0,
										56.0,
										22.0
									],
									"text" : "r d_7"
								}
							},
							{
								"box" : {
									"id" : "obj-70",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										860.0,
										645.0,
										80.0,
										22.0
									],
									"text" : "cascade~"
								}
							},
							{
								"box" : {
									"id" : "obj-71",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										930.0,
										625.0,
										64.0,
										22.0
									],
									"text" : "r eq_7"
								}
							},
							{
								"box" : {
									"id" : "obj-72",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										1000.0,
										520.0,
										56.0,
										22.0
									],
									"text" : "*~ 1."
								}
							},
							{
								"box" : {
									"id" : "obj-73",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										1050.0,
										495.0,
										56.0,
										22.0
									],
									"text" : "r g_8"
								}
							},
							{
								"box" : {
									"id" : "obj-74",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										"tapconnect"
									],
									"patching_rect" : [
										1000.0,
										560.0,
										96.0,
										22.0
									],
									"text" : "tapin~ 200"
								}
							},
							{
								"box" : {
									"id" : "obj-75",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										1000.0,
										600.0,
										88.0,
										22.0
									],
									"text" : "tapout~ 0"
								}
							},
							{
								"box" : {
									"id" : "obj-76",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										1070.0,
										580.0,
										56.0,
										22.0
									],
									"text" : "r d_8"
								}
							},
							{
								"box" : {
									"id" : "obj-77",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										1000.0,
										645.0,
										80.0,
										22.0
									],
									"text" : "cascade~"
								}
							},
							{
								"box" : {
									"id" : "obj-78",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										1070.0,
										625.0,
										64.0,
										22.0
									],
									"text" : "r eq_8"
								}
							},
							{
								"box" : {
									"id" : "obj-79",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										700.0,
										200.0,
										64.0,
										22.0
									],
									"text" : "adc~ 1"
								}
							},
							{
								"box" : {
									"id" : "obj-80",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [
										""
									],
									"patching_rect" : [
										780.0,
										200.0,
										56.0,
										22.0
									],
									"text" : "r rec"
								}
							},
							{
								"box" : {
									"id" : "obj-81",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 1,
									"outlettype" : [
										"signal"
									],
									"patching_rect" : [
										700.0,
										250.0,
										120.0,
										22.0
									],
									"text" : "record~ capbuf"
								}
							},
							{
								"box" : {
									"id" : "obj-82",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [
										"float",
										"bang"
									],
									"patching_rect" : [
										700.0,
										290.0,
										160.0,
										22.0
									],
									"text" : "buffer~ capbuf 6000 1"
								}
							},
							{
								"box" : {
									"id" : "obj-83",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [
										700.0,
										170.0,
										400.0,
										20.0
									],
									"text" : "input 1 = measurement microphone (choose the device in Audio Status)"
								}
							}
						],
						"lines" : [
							{
								"patchline" : {
									"destination" : [
										"obj-11",
										0
									],
									"source" : [
										"obj-10",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-3",
										0
									],
									"source" : [
										"obj-11",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-17",
										0
									],
									"source" : [
										"obj-16",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-19",
										1
									],
									"source" : [
										"obj-17",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-17",
										1
									],
									"source" : [
										"obj-18",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-23",
										0
									],
									"source" : [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-30",
										0
									],
									"source" : [
										"obj-19",
										1
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-37",
										0
									],
									"source" : [
										"obj-19",
										2
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-44",
										0
									],
									"source" : [
										"obj-19",
										3
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-51",
										0
									],
									"source" : [
										"obj-19",
										4
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-58",
										0
									],
									"source" : [
										"obj-19",
										5
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-65",
										0
									],
									"source" : [
										"obj-19",
										6
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-72",
										0
									],
									"source" : [
										"obj-19",
										7
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-3",
										0
									],
									"source" : [
										"obj-2",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-19",
										0
									],
									"source" : [
										"obj-20",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-21",
										0
									],
									"source" : [
										"obj-22",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-25",
										0
									],
									"source" : [
										"obj-23",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-23",
										1
									],
									"source" : [
										"obj-24",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-26",
										0
									],
									"source" : [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-28",
										0
									],
									"source" : [
										"obj-26",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-26",
										0
									],
									"source" : [
										"obj-27",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-21",
										0
									],
									"source" : [
										"obj-28",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-28",
										0
									],
									"source" : [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-10",
										0
									],
									"source" : [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-12",
										0
									],
									"source" : [
										"obj-3",
										1
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-32",
										0
									],
									"source" : [
										"obj-30",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-30",
										1
									],
									"source" : [
										"obj-31",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-33",
										0
									],
									"source" : [
										"obj-32",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-35",
										0
									],
									"source" : [
										"obj-33",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-33",
										0
									],
									"source" : [
										"obj-34",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-21",
										1
									],
									"source" : [
										"obj-35",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-35",
										0
									],
									"source" : [
										"obj-36",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-39",
										0
									],
									"source" : [
										"obj-37",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-37",
										1
									],
									"source" : [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-40",
										0
									],
									"source" : [
										"obj-39",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-5",
										0
									],
									"source" : [
										"obj-4",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-42",
										0
									],
									"source" : [
										"obj-40",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-40",
										0
									],
									"source" : [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-21",
										2
									],
									"source" : [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-42",
										0
									],
									"source" : [
										"obj-43",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-46",
										0
									],
									"source" : [
										"obj-44",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-44",
										1
									],
									"source" : [
										"obj-45",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-47",
										0
									],
									"source" : [
										"obj-46",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-49",
										0
									],
									"source" : [
										"obj-47",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-47",
										0
									],
									"source" : [
										"obj-48",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-21",
										3
									],
									"source" : [
										"obj-49",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-6",
										0
									],
									"source" : [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-49",
										0
									],
									"source" : [
										"obj-50",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-53",
										0
									],
									"source" : [
										"obj-51",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-51",
										1
									],
									"source" : [
										"obj-52",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-54",
										0
									],
									"source" : [
										"obj-53",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-56",
										0
									],
									"source" : [
										"obj-54",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-54",
										0
									],
									"source" : [
										"obj-55",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-21",
										4
									],
									"source" : [
										"obj-56",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-56",
										0
									],
									"source" : [
										"obj-57",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-60",
										0
									],
									"source" : [
										"obj-58",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-58",
										1
									],
									"source" : [
										"obj-59",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-3",
										0
									],
									"source" : [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-61",
										0
									],
									"source" : [
										"obj-60",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-63",
										0
									],
									"source" : [
										"obj-61",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-61",
										0
									],
									"source" : [
										"obj-62",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-21",
										5
									],
									"source" : [
										"obj-63",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-63",
										0
									],
									"source" : [
										"obj-64",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-67",
										0
									],
									"source" : [
										"obj-65",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-65",
										1
									],
									"source" : [
										"obj-66",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-68",
										0
									],
									"source" : [
										"obj-67",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-70",
										0
									],
									"source" : [
										"obj-68",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-68",
										0
									],
									"source" : [
										"obj-69",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-8",
										0
									],
									"source" : [
										"obj-7",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-21",
										6
									],
									"source" : [
										"obj-70",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-70",
										0
									],
									"source" : [
										"obj-71",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-74",
										0
									],
									"source" : [
										"obj-72",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-72",
										1
									],
									"source" : [
										"obj-73",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-75",
										0
									],
									"source" : [
										"obj-74",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-77",
										0
									],
									"source" : [
										"obj-75",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-75",
										0
									],
									"source" : [
										"obj-76",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-21",
										7
									],
									"source" : [
										"obj-77",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-77",
										0
									],
									"source" : [
										"obj-78",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-81",
										0
									],
									"source" : [
										"obj-79",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-9",
										0
									],
									"source" : [
										"obj-8",
										1
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-81",
										0
									],
									"source" : [
										"obj-80",
										0
									]
								}
							},
							{
								"patchline" : {
									"destination" : [
										"obj-3",
										0
									],
									"source" : [
										"obj-9",
										0
									]
								}
							}
						],
						"originid" : "pat-8"
					},
					"patching_rect" : [
						25.0,
						480.0,
						90.0,
						22.0
					],
					"saved_object_attributes" : {
						"globalpatchername" : ""
					},
					"text" : "p engine"
				}
			},
			{
				"box" : {
					"bgcolor" : [
						0.13,
						0.15,
						0.19,
						1.0
					],
					"id" : "obj-1",
					"maxclass" : "panel",
					"mode" : 0,
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [
						10.0,
						10.0,
						1080.0,
						120.0
					],
					"presentation" : 1,
					"presentation_rect" : [
						10.0,
						10.0,
						1080.0,
						120.0
					]
				}
			}
		],
		"lines" : [
			{
				"patchline" : {
					"destination" : [
						"obj-4",
						0
					],
					"midpoints" : [
						564.5,
						344.0,
						34.5,
						344.0
					],
					"source" : [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-90",
						0
					],
					"midpoints" : [
						981.5,
						752.0,
						615.5,
						752.0,
						615.5,
						363.0,
						249.5,
						363.0
					],
					"source" : [
						"obj-100",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-91",
						0
					],
					"midpoints" : [
						1091.5,
						752.0,
						715.5,
						752.0,
						715.5,
						363.0,
						339.5,
						363.0
					],
					"source" : [
						"obj-101",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-107",
						0
					],
					"midpoints" : [
						129.5,
						587.5,
						34.5,
						587.5
					],
					"source" : [
						"obj-103",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-110",
						0
					],
					"midpoints" : [
						169.5,
						587.5,
						401.5,
						587.5
					],
					"source" : [
						"obj-104",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-113",
						0
					],
					"midpoints" : [
						249.5,
						587.5,
						733.5,
						587.5
					],
					"source" : [
						"obj-105",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-108",
						0
					],
					"source" : [
						"obj-107",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-103",
						0
					],
					"midpoints" : [
						292.5,
						782.0,
						211.0,
						782.0,
						211.0,
						393.0,
						129.5,
						393.0
					],
					"source" : [
						"obj-109",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-4",
						0
					],
					"midpoints" : [
						659.5,
						344.0,
						34.5,
						344.0
					],
					"source" : [
						"obj-11",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-111",
						0
					],
					"source" : [
						"obj-110",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-104",
						0
					],
					"midpoints" : [
						629.5,
						782.0,
						399.5,
						782.0,
						399.5,
						393.0,
						169.5,
						393.0
					],
					"source" : [
						"obj-112",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-114",
						0
					],
					"source" : [
						"obj-113",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-105",
						0
					],
					"midpoints" : [
						981.5,
						782.0,
						615.5,
						782.0,
						615.5,
						393.0,
						249.5,
						393.0
					],
					"source" : [
						"obj-115",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-106",
						0
					],
					"midpoints" : [
						1091.5,
						782.0,
						715.5,
						782.0,
						715.5,
						393.0,
						339.5,
						393.0
					],
					"source" : [
						"obj-116",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-122",
						0
					],
					"midpoints" : [
						129.5,
						617.5,
						34.5,
						617.5
					],
					"source" : [
						"obj-118",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-125",
						0
					],
					"midpoints" : [
						169.5,
						617.5,
						401.5,
						617.5
					],
					"source" : [
						"obj-119",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-128",
						0
					],
					"midpoints" : [
						249.5,
						617.5,
						733.5,
						617.5
					],
					"source" : [
						"obj-120",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-123",
						0
					],
					"source" : [
						"obj-122",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-118",
						0
					],
					"midpoints" : [
						292.5,
						812.0,
						211.0,
						812.0,
						211.0,
						423.0,
						129.5,
						423.0
					],
					"source" : [
						"obj-124",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-126",
						0
					],
					"source" : [
						"obj-125",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-119",
						0
					],
					"midpoints" : [
						629.5,
						812.0,
						399.5,
						812.0,
						399.5,
						423.0,
						169.5,
						423.0
					],
					"source" : [
						"obj-127",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-129",
						0
					],
					"source" : [
						"obj-128",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-120",
						0
					],
					"midpoints" : [
						981.5,
						812.0,
						615.5,
						812.0,
						615.5,
						423.0,
						249.5,
						423.0
					],
					"source" : [
						"obj-130",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-121",
						0
					],
					"midpoints" : [
						1091.5,
						812.0,
						715.5,
						812.0,
						715.5,
						423.0,
						339.5,
						423.0
					],
					"source" : [
						"obj-131",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-137",
						0
					],
					"midpoints" : [
						129.5,
						647.5,
						34.5,
						647.5
					],
					"source" : [
						"obj-133",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-140",
						0
					],
					"midpoints" : [
						169.5,
						647.5,
						401.5,
						647.5
					],
					"source" : [
						"obj-134",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-143",
						0
					],
					"midpoints" : [
						249.5,
						647.5,
						733.5,
						647.5
					],
					"source" : [
						"obj-135",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-138",
						0
					],
					"source" : [
						"obj-137",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-133",
						0
					],
					"midpoints" : [
						292.5,
						842.0,
						211.0,
						842.0,
						211.0,
						453.0,
						129.5,
						453.0
					],
					"source" : [
						"obj-139",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-15",
						0
					],
					"midpoints" : [
						889.5,
						341.0,
						889.5,
						341.0
					],
					"source" : [
						"obj-14",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-141",
						0
					],
					"source" : [
						"obj-140",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-134",
						0
					],
					"midpoints" : [
						629.5,
						842.0,
						399.5,
						842.0,
						399.5,
						453.0,
						169.5,
						453.0
					],
					"source" : [
						"obj-142",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-144",
						0
					],
					"source" : [
						"obj-143",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-135",
						0
					],
					"midpoints" : [
						981.5,
						842.0,
						615.5,
						842.0,
						615.5,
						453.0,
						249.5,
						453.0
					],
					"source" : [
						"obj-145",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-136",
						0
					],
					"midpoints" : [
						1091.5,
						842.0,
						715.5,
						842.0,
						715.5,
						453.0,
						339.5,
						453.0
					],
					"source" : [
						"obj-146",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-4",
						0
					],
					"midpoints" : [
						889.5,
						552.0,
						462.0,
						552.0,
						462.0,
						510.0,
						34.5,
						510.0
					],
					"source" : [
						"obj-15",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-14",
						0
					],
					"midpoints" : [
						1009.5,
						552.0,
						949.5,
						552.0,
						949.5,
						130.0,
						889.5,
						130.0
					],
					"source" : [
						"obj-16",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-19",
						0
					],
					"midpoints" : [
						919.5,
						525.0,
						904.5,
						525.0,
						904.5,
						158.0,
						889.5,
						158.0
					],
					"source" : [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-21",
						0
					],
					"source" : [
						"obj-20",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-32",
						0
					],
					"midpoints" : [
						129.5,
						437.5,
						34.5,
						437.5
					],
					"source" : [
						"obj-28",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-35",
						0
					],
					"midpoints" : [
						169.5,
						437.5,
						401.5,
						437.5
					],
					"source" : [
						"obj-29",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-38",
						0
					],
					"midpoints" : [
						249.5,
						437.5,
						733.5,
						437.5
					],
					"source" : [
						"obj-30",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-33",
						0
					],
					"source" : [
						"obj-32",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-28",
						0
					],
					"midpoints" : [
						292.5,
						632.0,
						211.0,
						632.0,
						211.0,
						243.0,
						129.5,
						243.0
					],
					"source" : [
						"obj-34",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-36",
						0
					],
					"source" : [
						"obj-35",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-29",
						0
					],
					"midpoints" : [
						629.5,
						632.0,
						399.5,
						632.0,
						399.5,
						243.0,
						169.5,
						243.0
					],
					"source" : [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-39",
						0
					],
					"source" : [
						"obj-38",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-30",
						0
					],
					"midpoints" : [
						981.5,
						632.0,
						615.5,
						632.0,
						615.5,
						243.0,
						249.5,
						243.0
					],
					"source" : [
						"obj-40",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-31",
						0
					],
					"midpoints" : [
						1091.5,
						632.0,
						715.5,
						632.0,
						715.5,
						243.0,
						339.5,
						243.0
					],
					"source" : [
						"obj-41",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-47",
						0
					],
					"midpoints" : [
						129.5,
						467.5,
						34.5,
						467.5
					],
					"source" : [
						"obj-43",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-50",
						0
					],
					"midpoints" : [
						169.5,
						467.5,
						401.5,
						467.5
					],
					"source" : [
						"obj-44",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-53",
						0
					],
					"midpoints" : [
						249.5,
						467.5,
						733.5,
						467.5
					],
					"source" : [
						"obj-45",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-48",
						0
					],
					"source" : [
						"obj-47",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-43",
						0
					],
					"midpoints" : [
						292.5,
						662.0,
						211.0,
						662.0,
						211.0,
						273.0,
						129.5,
						273.0
					],
					"source" : [
						"obj-49",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-51",
						0
					],
					"source" : [
						"obj-50",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-44",
						0
					],
					"midpoints" : [
						629.5,
						662.0,
						399.5,
						662.0,
						399.5,
						273.0,
						169.5,
						273.0
					],
					"source" : [
						"obj-52",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-54",
						0
					],
					"source" : [
						"obj-53",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-45",
						0
					],
					"midpoints" : [
						981.5,
						662.0,
						615.5,
						662.0,
						615.5,
						273.0,
						249.5,
						273.0
					],
					"source" : [
						"obj-55",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-46",
						0
					],
					"midpoints" : [
						1091.5,
						662.0,
						715.5,
						662.0,
						715.5,
						273.0,
						339.5,
						273.0
					],
					"source" : [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-62",
						0
					],
					"midpoints" : [
						129.5,
						497.5,
						34.5,
						497.5
					],
					"source" : [
						"obj-58",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-65",
						0
					],
					"midpoints" : [
						169.5,
						497.5,
						401.5,
						497.5
					],
					"source" : [
						"obj-59",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-4",
						0
					],
					"midpoints" : [
						184.5,
						344.0,
						34.5,
						344.0
					],
					"source" : [
						"obj-6",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-68",
						0
					],
					"midpoints" : [
						249.5,
						497.5,
						733.5,
						497.5
					],
					"source" : [
						"obj-60",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-63",
						0
					],
					"source" : [
						"obj-62",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-58",
						0
					],
					"midpoints" : [
						292.5,
						692.0,
						211.0,
						692.0,
						211.0,
						303.0,
						129.5,
						303.0
					],
					"source" : [
						"obj-64",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-66",
						0
					],
					"source" : [
						"obj-65",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-59",
						0
					],
					"midpoints" : [
						629.5,
						692.0,
						399.5,
						692.0,
						399.5,
						303.0,
						169.5,
						303.0
					],
					"source" : [
						"obj-67",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-69",
						0
					],
					"source" : [
						"obj-68",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-4",
						0
					],
					"midpoints" : [
						284.5,
						344.0,
						34.5,
						344.0
					],
					"source" : [
						"obj-7",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-60",
						0
					],
					"midpoints" : [
						981.5,
						692.0,
						615.5,
						692.0,
						615.5,
						303.0,
						249.5,
						303.0
					],
					"source" : [
						"obj-70",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-61",
						0
					],
					"midpoints" : [
						1091.5,
						692.0,
						715.5,
						692.0,
						715.5,
						303.0,
						339.5,
						303.0
					],
					"source" : [
						"obj-71",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-77",
						0
					],
					"midpoints" : [
						129.5,
						527.5,
						34.5,
						527.5
					],
					"source" : [
						"obj-73",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-80",
						0
					],
					"midpoints" : [
						169.5,
						527.5,
						401.5,
						527.5
					],
					"source" : [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-83",
						0
					],
					"midpoints" : [
						249.5,
						527.5,
						733.5,
						527.5
					],
					"source" : [
						"obj-75",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-78",
						0
					],
					"source" : [
						"obj-77",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-73",
						0
					],
					"midpoints" : [
						292.5,
						722.0,
						211.0,
						722.0,
						211.0,
						333.0,
						129.5,
						333.0
					],
					"source" : [
						"obj-79",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-4",
						0
					],
					"midpoints" : [
						384.5,
						344.0,
						34.5,
						344.0
					],
					"source" : [
						"obj-8",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-81",
						0
					],
					"source" : [
						"obj-80",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-74",
						0
					],
					"midpoints" : [
						629.5,
						722.0,
						399.5,
						722.0,
						399.5,
						333.0,
						169.5,
						333.0
					],
					"source" : [
						"obj-82",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-84",
						0
					],
					"source" : [
						"obj-83",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-75",
						0
					],
					"midpoints" : [
						981.5,
						722.0,
						615.5,
						722.0,
						615.5,
						333.0,
						249.5,
						333.0
					],
					"source" : [
						"obj-85",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-76",
						0
					],
					"midpoints" : [
						1091.5,
						722.0,
						715.5,
						722.0,
						715.5,
						333.0,
						339.5,
						333.0
					],
					"source" : [
						"obj-86",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-92",
						0
					],
					"midpoints" : [
						129.5,
						557.5,
						34.5,
						557.5
					],
					"source" : [
						"obj-88",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-95",
						0
					],
					"midpoints" : [
						169.5,
						557.5,
						401.5,
						557.5
					],
					"source" : [
						"obj-89",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-4",
						0
					],
					"midpoints" : [
						474.5,
						344.0,
						34.5,
						344.0
					],
					"source" : [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-98",
						0
					],
					"midpoints" : [
						249.5,
						557.5,
						733.5,
						557.5
					],
					"source" : [
						"obj-90",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-93",
						0
					],
					"source" : [
						"obj-92",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-88",
						0
					],
					"midpoints" : [
						292.5,
						752.0,
						211.0,
						752.0,
						211.0,
						363.0,
						129.5,
						363.0
					],
					"source" : [
						"obj-94",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-96",
						0
					],
					"source" : [
						"obj-95",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-89",
						0
					],
					"midpoints" : [
						629.5,
						752.0,
						399.5,
						752.0,
						399.5,
						363.0,
						169.5,
						363.0
					],
					"source" : [
						"obj-97",
						0
					]
				}
			},
			{
				"patchline" : {
					"destination" : [
						"obj-99",
						0
					],
					"source" : [
						"obj-98",
						0
					]
				}
			}
		],
		"originid" : "pat-6",
		"dependency_cache" : [
			{
				"name" : "calib.js",
				"bootpath" : "~/Downloads/calibratore-max 2",
				"patcherrelativepath" : ".",
				"type" : "TEXT",
				"implicit" : 1
			}
		],
		"autosave" : 0
	}
}