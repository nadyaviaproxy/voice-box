{
    "patcher": {
        "fileversion": 1,
        "appversion": {
            "major": 9,
            "minor": 1,
            "revision": 5,
            "architecture": "x64",
            "modernui": 1
        },
        "classnamespace": "box",
        "description": "Coordinates live vocal capture, touch controls, repeat timing and the output mix.",
        "rect": [ 34.0, 99.0, 1402.0, 745.0 ],
        "openinpresentation": 1,
        "default_fontsize": 13.0,
        "boxes": [
            {
                "box": {
                    "fontsize": 25.0,
                    "id": "title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 3080.0, 1000.0, 34.0 ],
                    "text": "VOICE BOX RAVE / LIVE VOCAL INSTRUMENT"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "axes",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 3120.0, 1000.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 20.0, 7.0, 520.0, 20.0 ],
                    "text": "X: spectral centroid     Y: spectral flatness"
                }
            },
            {
                "box": {
                    "fontsize": 16.0,
                    "id": "record",
                    "maxclass": "textbutton",
                    "mode": 1,
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 30.0, 604.0, 195.0, 40.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 28.0, 225.0, 40.0 ],
                    "text": "Start live",
                    "texton": "Stop live"
                }
            },
            {
                "box": {
                    "id": "record-pre",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 30.0, 656.0, 190.0, 23.0 ],
                    "text": "prepend live"
                }
            },
            {
                "box": {
                    "id": "record-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 708.0, 220.0, 23.0 ],
                    "text": "s vbs432-commands"
                }
            },
            {
                "box": {
                    "id": "record-r",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 205.0, 500.0, 165.0, 23.0 ],
                    "text": "r vbs432-record-ui"
                }
            },
            {
                "box": {
                    "id": "record-set",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 30.0, 552.0, 180.0, 23.0 ],
                    "text": "prepend set"
                }
            },
            {
                "box": {
                    "fontsize": 16.0,
                    "id": "play",
                    "maxclass": "textbutton",
                    "mode": 1,
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 410.0, 604.0, 195.0, 40.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 825.0, 28.0, 225.0, 40.0 ],
                    "text": "Play",
                    "texton": "Stop"
                }
            },
            {
                "box": {
                    "id": "play-pre",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 656.0, 190.0, 23.0 ],
                    "text": "prepend play"
                }
            },
            {
                "box": {
                    "id": "play-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 410.0, 708.0, 220.0, 23.0 ],
                    "text": "s vbs432-commands"
                }
            },
            {
                "box": {
                    "id": "play-r",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 500.0, 220.0, 23.0 ],
                    "text": "r vbs432-play-ui"
                }
            },
            {
                "box": {
                    "id": "play-set",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 552.0, 180.0, 23.0 ],
                    "text": "prepend set"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "source-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 3160.0, 1000.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 84.0, 300.0, 21.0 ],
                    "text": "MICROPHONE INPUT"
                }
            },
            {
                "box": {
                    "id": "source-menu",
                    "items": [ "Microphone 1", ",", "Test noise" ],
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 790.0, 552.0, 280.0, 23.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 108.0, 350.0, 23.0 ]
                }
            },
            {
                "box": {
                    "id": "source-init",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 790.0, 500.0, 180.0, 23.0 ],
                    "text": "loadmess 0"
                }
            },
            {
                "box": {
                    "id": "source-plus",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "patching_rect": [ 790.0, 604.0, 130.0, 23.0 ],
                    "text": "+ 1"
                }
            },
            {
                "box": {
                    "id": "source-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 790.0, 656.0, 240.0, 23.0 ],
                    "text": "s vbs432-source-select"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "audio-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 3200.0, 1000.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 995.0, 79.0, 65.0, 21.0 ],
                    "text": "AUDIO"
                }
            },
            {
                "box": {
                    "id": "speaker",
                    "maxclass": "ezdac~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 3240.0, 1000.0, 30.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 995.0, 102.0, 45.0, 45.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "input-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 3280.0, 1000.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 153.0, 225.0, 21.0 ],
                    "text": "INPUT LEVEL"
                }
            },
            {
                "box": {
                    "id": "input-meter",
                    "maxclass": "meter~",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 1170.0, 552.0, 320.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 177.0, 225.0, 15.0 ]
                }
            },
            {
                "box": {
                    "id": "input-r",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 1170.0, 500.0, 220.0, 23.0 ],
                    "text": "r~ vbs432-input"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "output-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 3320.0, 1000.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 825.0, 153.0, 225.0, 21.0 ],
                    "text": "OUTPUT LEVEL"
                }
            },
            {
                "box": {
                    "id": "output-meter",
                    "maxclass": "meter~",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 30.0, 982.0, 320.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 825.0, 177.0, 225.0, 15.0 ]
                }
            },
            {
                "box": {
                    "id": "output-r",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 30.0, 930.0, 220.0, 23.0 ],
                    "text": "r~ vbs432-output"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "radius-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 410.0, 898.0, 345.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 208.0, 470.0, 21.0 ],
                    "text": "NEIGHBOURHOOD RADIUS"
                }
            },
            {
                "box": {
                    "id": "radius",
                    "maxclass": "slider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 410.0, 982.0, 320.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 233.0, 470.0, 22.0 ],
                    "size": 1001.0
                }
            },
            {
                "box": {
                    "id": "radius-init",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 930.0, 165.0, 23.0 ],
                    "text": "loadmess 250"
                }
            },
            {
                "box": {
                    "id": "radius-scale",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 1034.0, 300.0, 23.0 ],
                    "text": "expr 0.02 + 0.73 * $f1 / 1000."
                }
            },
            {
                "box": {
                    "id": "radius-pre",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 1086.0, 180.0, 23.0 ],
                    "text": "prepend radius"
                }
            },
            {
                "box": {
                    "id": "radius-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 410.0, 1138.0, 230.0, 23.0 ],
                    "text": "s vbs432-map"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "pressure-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 790.0, 898.0, 345.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 268.0, 470.0, 21.0 ],
                    "text": "FRAGMENT TRIGGER RATE / TOUCH PRESSURE"
                }
            },
            {
                "box": {
                    "hint": "Synced: 1, 2, 4, 8 or 16 fragment starts per beat; maximum is 1/64. Free-mode trigger speed is unchanged.",
                    "id": "pressure",
                    "maxclass": "slider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 790.0, 982.0, 320.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 293.0, 470.0, 22.0 ],
                    "size": 1001.0
                }
            },
            {
                "box": {
                    "id": "pressure-init",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 965.0, 930.0, 165.0, 23.0 ],
                    "text": "loadmess 0"
                }
            },
            {
                "box": {
                    "id": "pressure-receive",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 790.0, 930.0, 165.0, 23.0 ],
                    "text": "r vbs432-sensor-pressure"
                }
            },
            {
                "box": {
                    "id": "pressure-scale",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 790.0, 1034.0, 300.0, 23.0 ],
                    "text": "/ 1000."
                }
            },
            {
                "box": {
                    "id": "pressure-pre",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 790.0, 1086.0, 180.0, 23.0 ],
                    "text": "prepend pressure"
                }
            },
            {
                "box": {
                    "id": "pressure-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 790.0, 1138.0, 230.0, 23.0 ],
                    "text": "s vbs432-commands"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "blend-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1170.0, 898.0, 345.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 328.0, 470.0, 21.0 ],
                    "text": "VOICE / NEURAL BLEND"
                }
            },
            {
                "box": {
                    "id": "blend",
                    "maxclass": "slider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1170.0, 982.0, 320.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 353.0, 470.0, 22.0 ],
                    "size": 1001.0
                }
            },
            {
                "box": {
                    "id": "blend-init",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1170.0, 930.0, 165.0, 23.0 ],
                    "text": "loadmess 650"
                }
            },
            {
                "box": {
                    "id": "blend-scale",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 1170.0, 1034.0, 300.0, 23.0 ],
                    "text": "/ 1000."
                }
            },
            {
                "box": {
                    "id": "blend-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1170.0, 1086.0, 230.0, 23.0 ],
                    "text": "s vbs432-blend"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "volume-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 1328.0, 345.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 448.0, 470.0, 21.0 ],
                    "text": "OUTPUT VOLUME"
                }
            },
            {
                "box": {
                    "hint": "Output gain: default 92%; midpoint 0 dB; maximum vocal/neural boost +30 dB. Samples do not receive the extra boost.",
                    "id": "volume",
                    "maxclass": "slider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 30.0, 1412.0, 320.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 473.0, 470.0, 22.0 ],
                    "size": 1001.0
                }
            },
            {
                "box": {
                    "id": "volume-init",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 30.0, 1360.0, 180.0, 23.0 ],
                    "text": "loadmess 920"
                }
            },
            {
                "box": {
                    "id": "volume-scale",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 5,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 80.0, 80.0, 850.0, 360.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "comment": "",
                                    "id": "in",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 25.0, 70.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "curve",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 25.0, 150.0, 790.0, 22.0 ],
                                    "text": "expr 4. * ($f1 / 1000.) * ($f1 / 1000.) * (1. + 7. * ($f1 > 500.) * (($f1 - 500.) / 500.))"
                                }
                            },
                            {
                                "box": {
                                    "comment": "",
                                    "id": "out",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 25.0, 220.0, 30.0, 30.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "out", 0 ],
                                    "source": [ "curve", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "curve", 0 ],
                                    "source": [ "in", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 30.0, 1464.0, 320.0, 23.0 ],
                    "text": "p output-volume-curve"
                }
            },
            {
                "box": {
                    "id": "volume-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 1516.0, 230.0, 23.0 ],
                    "text": "s vbs432-volume"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "length-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 410.0, 1328.0, 345.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 20.0, 621.0, 170.0, 21.0 ],
                    "text": "CAPTURE LENGTH (s)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "length",
                    "maxclass": "flonum",
                    "maximum": 8.0,
                    "minimum": 0.5,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 410.0, 1412.0, 100.0, 23.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 210.0, 617.0, 65.0, 23.0 ]
                }
            },
            {
                "box": {
                    "id": "length-init",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 1360.0, 180.0, 23.0 ],
                    "text": "loadmess 3"
                }
            },
            {
                "box": {
                    "id": "length-pre",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 1464.0, 180.0, 23.0 ],
                    "text": "prepend capturelength"
                }
            },
            {
                "box": {
                    "id": "length-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 410.0, 1516.0, 230.0, 23.0 ],
                    "text": "s vbs432-commands"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "sustain-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 790.0, 1328.0, 345.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 295.0, 621.0, 165.0, 21.0 ],
                    "text": "FRAGMENT HOLD (s)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "sustain",
                    "maxclass": "flonum",
                    "maximum": 15.0,
                    "minimum": 0.0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 790.0, 1412.0, 100.0, 23.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 470.0, 617.0, 70.0, 23.0 ]
                }
            },
            {
                "box": {
                    "id": "sustain-init",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 790.0, 1360.0, 180.0, 23.0 ],
                    "text": "loadmess 1.2"
                }
            },
            {
                "box": {
                    "id": "sustain-pre",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 790.0, 1464.0, 180.0, 23.0 ],
                    "text": "prepend sustain"
                }
            },
            {
                "box": {
                    "id": "sustain-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 790.0, 1516.0, 230.0, 23.0 ],
                    "text": "s vbs432-commands"
                }
            },
            {
                "box": {
                    "hint": "Direct microphone monitoring, independent of radius and Play. Use headphones.",
                    "id": "monitor",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1170.0, 1412.0, 70.0, 27.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 20.0, 564.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "monitor-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1170.0, 1328.0, 345.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 55.0, 566.0, 220.0, 21.0 ],
                    "text": "DIRECT MONITOR"
                }
            },
            {
                "box": {
                    "id": "monlevel",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 1170.0, 1464.0, 130.0, 23.0 ],
                    "text": "* 0.3"
                }
            },
            {
                "box": {
                    "id": "monsend",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1170.0, 1516.0, 230.0, 23.0 ],
                    "text": "s vbs432-monitor"
                }
            },
            {
                "box": {
                    "border": 0,
                    "filename": "fluid.plotter.js",
                    "id": "plotter",
                    "ignoreclick": 1,
                    "maxclass": "jsui",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 410.0, 1842.0, 320.0, 40.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 20.0, 34.0, 520.0, 520.0 ]
                }
            },
            {
                "box": {
                    "id": "plot-in",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 585.0, 1790.0, 165.0, 23.0 ],
                    "text": "r vbs432-plot"
                }
            },
            {
                "box": {
                    "id": "plotinit",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 1790.0, 165.0, 23.0 ],
                    "text": "loadmess bgcolor 1 1 1 0"
                }
            },
            {
                "box": {
                    "id": "module-input",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 5,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 34.0, 99.0, 1398.0, 745.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "adc",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 310.0, 275.0, 260.0, 22.0 ],
                                    "text": "adc~ 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "noise",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 350.0, 120.0, 260.0, 22.0 ],
                                    "text": "noise~"
                                }
                            },
                            {
                                "box": {
                                    "id": "noisegain",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 350.0, 172.0, 260.0, 22.0 ],
                                    "text": "*~ 0.22"
                                }
                            },
                            {
                                "box": {
                                    "id": "pulse",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 680.0, 120.0, 260.0, 22.0 ],
                                    "text": "phasor~ 3.5"
                                }
                            },
                            {
                                "box": {
                                    "id": "comp",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 680.0, 172.0, 260.0, 22.0 ],
                                    "text": "<~ 0.35"
                                }
                            },
                            {
                                "box": {
                                    "id": "test",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 600.0, 275.0, 260.0, 22.0 ],
                                    "text": "*~"
                                }
                            },
                            {
                                "box": {
                                    "id": "source",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 275.0, 260.0, 22.0 ],
                                    "text": "r vbs432-source-select"
                                }
                            },
                            {
                                "box": {
                                    "id": "select",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 30.0, 375.0, 260.0, 22.0 ],
                                    "text": "selector~ 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "input-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 30.0, 435.0, 260.0, 22.0 ],
                                    "text": "s~ vbs432-input"
                                }
                            },
                            {
                                "box": {
                                    "id": "input-r",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 655.0, 365.0, 260.0, 22.0 ],
                                    "text": "r~ vbs432-input"
                                }
                            },
                            {
                                "box": {
                                    "id": "record-a",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 325.0, 430.0, 260.0, 22.0 ],
                                    "text": "record~ vbs432-a 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "buffer-a",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "float", "bang" ],
                                    "patching_rect": [ 325.0, 485.0, 260.0, 22.0 ],
                                    "text": "buffer~ vbs432-a 10000 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "record-r-a",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 345.0, 365.0, 260.0, 22.0 ],
                                    "text": "r vbs432-record-a"
                                }
                            },
                            {
                                "box": {
                                    "id": "record-b",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 885.0, 430.0, 260.0, 22.0 ],
                                    "text": "record~ vbs432-b 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "buffer-b",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "float", "bang" ],
                                    "patching_rect": [ 885.0, 485.0, 260.0, 22.0 ],
                                    "text": "buffer~ vbs432-b 10000 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "record-r-b",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 950.0, 365.0, 260.0, 22.0 ],
                                    "text": "r vbs432-record-b"
                                }
                            },
                            {
                                "box": {
                                    "id": "input-detection",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 5,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 80.0, 750.0, 530.0 ],
                                        "default_fontsize": 13.0,
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "input",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 30.0, 85.0, 300.0, 22.0 ],
                                                    "text": "r~ vbs432-input"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "rms",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 30.0, 140.0, 300.0, 22.0 ],
                                                    "text": "average~ 2048 rms"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "sample",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "float" ],
                                                    "patching_rect": [ 30.0, 195.0, 300.0, 22.0 ],
                                                    "text": "snapshot~ 50"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "db",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 250.0, 300.0, 22.0 ],
                                                    "text": "atodb"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "floor",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "float", "int" ],
                                                    "patching_rect": [ 30.0, 305.0, 300.0, 22.0 ],
                                                    "text": "maximum -120."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "message",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 360.0, 300.0, 22.0 ],
                                                    "text": "prepend inputlevel"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 30.0, 415.0, 300.0, 22.0 ],
                                                    "text": "s vbs432-analysis-control"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "rms-window",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 400.0, 140.0, 190.0, 22.0 ],
                                                    "text": "loadmess 2048"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "floor", 0 ],
                                                    "source": [ "db", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "message", 0 ],
                                                    "source": [ "floor", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "rms", 0 ],
                                                    "source": [ "input", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "send", 0 ],
                                                    "source": [ "message", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "sample", 0 ],
                                                    "source": [ "rms", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "rms", 0 ],
                                                    "source": [ "rms-window", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "db", 0 ],
                                                    "source": [ "sample", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 30.0, 600.0, 260.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "fontsize": 13.0
                                    },
                                    "text": "p input-activity"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "select", 1 ],
                                    "source": [ "adc", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "test", 1 ],
                                    "source": [ "comp", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "record-a", 0 ],
                                    "order": 1,
                                    "source": [ "input-r", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "record-b", 0 ],
                                    "order": 0,
                                    "source": [ "input-r", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "noisegain", 0 ],
                                    "source": [ "noise", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "test", 0 ],
                                    "source": [ "noisegain", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "comp", 0 ],
                                    "source": [ "pulse", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "record-a", 0 ],
                                    "source": [ "record-r-a", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "record-b", 0 ],
                                    "source": [ "record-r-b", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "input-send", 0 ],
                                    "source": [ "select", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "select", 0 ],
                                    "source": [ "source", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "select", 2 ],
                                    "source": [ "test", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 30.0, 100.0, 330.0, 23.0 ],
                    "text": "p input-and-buffer"
                }
            },
            {
                "box": {
                    "id": "module-recorder",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 5,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 80.0, 80.0, 1350.0, 590.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "commands",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 36.0, 167.0, 22.0 ],
                                    "text": "r vbs432-commands"
                                }
                            },
                            {
                                "box": {
                                    "id": "route",
                                    "maxclass": "newobj",
                                    "numinlets": 5,
                                    "numoutlets": 5,
                                    "outlettype": [ "", "", "", "", "" ],
                                    "patching_rect": [ 30.0, 96.0, 279.0, 22.0 ],
                                    "text": "route live capturelength hold sustain"
                                }
                            },
                            {
                                "box": {
                                    "id": "live",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 156.0, 104.0, 22.0 ],
                                    "text": "prepend live"
                                }
                            },
                            {
                                "box": {
                                    "id": "live-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 30.0, 216.0, 223.0, 22.0 ],
                                    "text": "s vbs432-analysis-control"
                                }
                            },
                            {
                                "box": {
                                    "id": "capturelength",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 297.0, 156.0, 167.0, 22.0 ],
                                    "text": "prepend capturelength"
                                }
                            },
                            {
                                "box": {
                                    "id": "capturelength-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 297.0, 216.0, 223.0, 22.0 ],
                                    "text": "s vbs432-analysis-control"
                                }
                            },
                            {
                                "box": {
                                    "id": "hold",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 565.0, 156.0, 104.0, 22.0 ],
                                    "text": "prepend hold"
                                }
                            },
                            {
                                "box": {
                                    "id": "hold-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 565.0, 216.0, 223.0, 22.0 ],
                                    "text": "s vbs432-analysis-control"
                                }
                            },
                            {
                                "box": {
                                    "id": "sustain",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1060.0, 156.0, 125.0, 22.0 ],
                                    "text": "prepend sustain"
                                }
                            },
                            {
                                "box": {
                                    "id": "sustain-ms",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "float" ],
                                    "patching_rect": [ 835.0, 156.0, 80.0, 22.0 ],
                                    "text": "* 1000."
                                }
                            },
                            {
                                "box": {
                                    "id": "sustain-to-script",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1060.0, 216.0, 223.0, 22.0 ],
                                    "text": "s vbs432-analysis-control"
                                }
                            },
                            {
                                "box": {
                                    "id": "sustain-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 835.0, 216.0, 181.0, 22.0 ],
                                    "text": "s vbs432-sustain-ms"
                                }
                            },
                            {
                                "box": {
                                    "id": "dsp",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "int", "float", "int", "int" ],
                                    "patching_rect": [ 30.0, 360.0, 83.0, 22.0 ],
                                    "text": "dspstate~"
                                }
                            },
                            {
                                "box": {
                                    "id": "audio",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 415.0, 111.0, 22.0 ],
                                    "text": "prepend audio"
                                }
                            },
                            {
                                "box": {
                                    "id": "audio-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 30.0, 470.0, 223.0, 22.0 ],
                                    "text": "s vbs432-analysis-control"
                                }
                            },
                            {
                                "box": {
                                    "id": "sample-rate-pre",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 310.0, 415.0, 250.0, 22.0 ],
                                    "text": "prepend samplerate"
                                }
                            },
                            {
                                "box": {
                                    "id": "sample-rate-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 310.0, 470.0, 270.0, 22.0 ],
                                    "text": "s vbs432-analysis-control"
                                }
                            },
                            {
                                "box": {
                                    "id": "dsp-initial",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 30.0, 305.0, 150.0, 22.0 ],
                                    "text": "loadbang"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "audio-send", 0 ],
                                    "source": [ "audio", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "capturelength-send", 0 ],
                                    "source": [ "capturelength", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "route", 0 ],
                                    "source": [ "commands", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "audio", 0 ],
                                    "source": [ "dsp", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "sample-rate-pre", 0 ],
                                    "source": [ "dsp", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "dsp", 0 ],
                                    "source": [ "dsp-initial", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "hold-send", 0 ],
                                    "source": [ "hold", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "live-send", 0 ],
                                    "source": [ "live", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "capturelength", 0 ],
                                    "source": [ "route", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "hold", 0 ],
                                    "source": [ "route", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "live", 0 ],
                                    "source": [ "route", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "sustain", 0 ],
                                    "order": 0,
                                    "source": [ "route", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "sustain-ms", 0 ],
                                    "order": 1,
                                    "source": [ "route", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "sample-rate-send", 0 ],
                                    "source": [ "sample-rate-pre", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "sustain-to-script", 0 ],
                                    "source": [ "sustain", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "sustain-send", 0 ],
                                    "source": [ "sustain-ms", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 410.0, 100.0, 330.0, 23.0 ],
                    "text": "p live-controls"
                }
            },
            {
                "box": {
                    "id": "module-analysis",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 5,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 80.0, 80.0, 1170.0, 620.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "onsets",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 30.0, 288.0, 360.0, 65.0 ],
                                    "text": "fluid.bufonsetslice~ @source vbs432-a @indices vbs432-onsets @metric 9 @threshold 0.01 @blocking 0",
                                    "varname": "onsets"
                                }
                            },
                            {
                                "box": {
                                    "id": "onsets-buffer",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "float", "bang" ],
                                    "patching_rect": [ 30.0, 505.0, 250.0, 22.0 ],
                                    "text": "buffer~ vbs432-onsets"
                                }
                            },
                            {
                                "box": {
                                    "id": "shape",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 410.0, 288.0, 390.0, 65.0 ],
                                    "text": "fluid.bufspectralshape~ @source vbs432-a @features vbs432-shape @select centroid flatness @fftsettings 1024 256 1024 @blocking 0",
                                    "varname": "shape"
                                }
                            },
                            {
                                "box": {
                                    "id": "shape-buffer",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "float", "bang" ],
                                    "patching_rect": [ 410.0, 505.0, 250.0, 22.0 ],
                                    "text": "buffer~ vbs432-shape"
                                }
                            },
                            {
                                "box": {
                                    "id": "js",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "", "", "", "" ],
                                    "patching_rect": [ 30.0, 95.0, 780.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "filename": "vbs432-analysis.js",
                                        "parameter_enable": 0
                                    },
                                    "text": "js vbs432-analysis.js"
                                }
                            },
                            {
                                "box": {
                                    "id": "analyse",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 35.0, 280.0, 22.0 ],
                                    "text": "r vbs432-analysis-control"
                                }
                            },
                            {
                                "box": {
                                    "id": "onsets-ready",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 373.0, 130.0, 22.0 ],
                                    "text": "onsetsready"
                                }
                            },
                            {
                                "box": {
                                    "id": "shape-ready",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 410.0, 373.0, 130.0, 22.0 ],
                                    "text": "shapeready"
                                }
                            },
                            {
                                "box": {
                                    "id": "route",
                                    "maxclass": "newobj",
                                    "numinlets": 8,
                                    "numoutlets": 8,
                                    "outlettype": [ "", "", "", "", "", "", "", "" ],
                                    "patching_rect": [ 30.0, 230.0, 1090.0, 22.0 ],
                                    "text": "route onsets shape recorda recordb status liveui playrequest"
                                }
                            },
                            {
                                "box": {
                                    "id": "dataset-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 284.0, 160.0, 210.0, 22.0 ],
                                    "text": "s vbs432-dataset-in"
                                }
                            },
                            {
                                "box": {
                                    "id": "coll",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "", "", "", "" ],
                                    "patching_rect": [ 537.0, 160.0, 205.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "embed": 0,
                                        "precision": 6
                                    },
                                    "text": "coll vbs432-slices"
                                }
                            },
                            {
                                "box": {
                                    "id": "done",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 791.0, 160.0, 260.0, 22.0 ],
                                    "text": "s vbs432-analysis-done"
                                }
                            },
                            {
                                "box": {
                                    "id": "pointbuffer",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "float", "bang" ],
                                    "patching_rect": [ 410.0, 555.0, 320.0, 22.0 ],
                                    "text": "buffer~ vbs432-point @samps 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "coordinator-return-0",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 30.0, 435.0, 280.0, 22.0 ],
                                    "text": "s vbs432-analysis-control"
                                }
                            },
                            {
                                "box": {
                                    "id": "coordinator-return-1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 410.0, 435.0, 280.0, 22.0 ],
                                    "text": "s vbs432-analysis-control"
                                }
                            },
                            {
                                "box": {
                                    "id": "capture-feedback",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 5,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 70.0, 70.0, 1450.0, 850.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "ready",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 100.0, 136.8, 22.0 ],
                                                    "text": "r vbs432-ready"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "ready-pre",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 155.0, 123.6, 22.0 ],
                                                    "text": "prepend mapready"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "ready-defer",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 210.0, 70.8, 22.0 ],
                                                    "text": "deferlow"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "played-r",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 430.0, 100.0, 136.8, 22.0 ],
                                                    "text": "r vbs432-voice"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "played-route",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 430.0, 155.0, 84.0, 22.0 ],
                                                    "text": "route note"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "played-pre",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 430.0, 210.0, 110.39999999999999, 22.0 ],
                                                    "text": "prepend played"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "coordinator-return-3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 430.0, 265.0, 209.39999999999998, 22.0 ],
                                                    "text": "s vbs432-analysis-control"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "coordinator-return-4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 30.0, 265.0, 209.39999999999998, 22.0 ],
                                                    "text": "s vbs432-analysis-control"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "coordinator-return-3", 0 ],
                                                    "source": [ "played-pre", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "played-route", 0 ],
                                                    "source": [ "played-r", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "played-pre", 0 ],
                                                    "source": [ "played-route", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "ready-pre", 0 ],
                                                    "source": [ "ready", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "coordinator-return-4", 0 ],
                                                    "source": [ "ready-defer", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "ready-defer", 0 ],
                                                    "source": [ "ready-pre", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 850.0, 373.0, 255.0, 22.0 ],
                                    "text": "p capture-feedback"
                                }
                            },
                            {
                                "box": {
                                    "id": "capture-status",
                                    "maxclass": "newobj",
                                    "numinlets": 5,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 5,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 70.0, 70.0, 1300.0, 350.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "lifecycle-recorda",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 30.0, 160.0, 225.0, 22.0 ],
                                                    "text": "s vbs432-record-a"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "lifecycle-recordb",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 270.0, 160.0, 225.0, 22.0 ],
                                                    "text": "s vbs432-record-b"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "lifecycle-status",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 510.0, 160.0, 225.0, 22.0 ],
                                                    "text": "s vbs432-status-ui"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "lifecycle-liveui",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 750.0, 160.0, 225.0, 22.0 ],
                                                    "text": "s vbs432-record-ui"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "lifecycle-playrequest",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 990.0, 160.0, 225.0, 22.0 ],
                                                    "text": "s vbs432-play-request"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "lifecycle-recorda",
                                                    "id": "in-0",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 80.0, 25.0, 25.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "lifecycle-recordb",
                                                    "id": "in-1",
                                                    "index": 2,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 270.0, 80.0, 25.0, 25.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "lifecycle-status",
                                                    "id": "in-2",
                                                    "index": 3,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 510.0, 80.0, 25.0, 25.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "lifecycle-liveui",
                                                    "id": "in-3",
                                                    "index": 4,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 750.0, 80.0, 25.0, 25.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "lifecycle-playrequest",
                                                    "id": "in-4",
                                                    "index": 5,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 990.0, 80.0, 25.0, 25.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "lifecycle-recorda", 0 ],
                                                    "source": [ "in-0", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "lifecycle-recordb", 0 ],
                                                    "source": [ "in-1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "lifecycle-status", 0 ],
                                                    "source": [ "in-2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "lifecycle-liveui", 0 ],
                                                    "source": [ "in-3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "lifecycle-playrequest", 0 ],
                                                    "source": [ "in-4", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 850.0, 310.0, 255.0, 22.0 ],
                                    "text": "p capture-status"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "js", 0 ],
                                    "source": [ "analyse", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "coll", 0 ],
                                    "source": [ "js", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "dataset-send", 0 ],
                                    "source": [ "js", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "done", 0 ],
                                    "source": [ "js", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "route", 0 ],
                                    "source": [ "js", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "onsets-ready", 0 ],
                                    "source": [ "onsets", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "coordinator-return-0", 0 ],
                                    "source": [ "onsets-ready", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "capture-status", 4 ],
                                    "source": [ "route", 6 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "capture-status", 3 ],
                                    "source": [ "route", 5 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "capture-status", 2 ],
                                    "source": [ "route", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "capture-status", 1 ],
                                    "source": [ "route", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "capture-status", 0 ],
                                    "source": [ "route", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "onsets", 0 ],
                                    "source": [ "route", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "shape", 0 ],
                                    "source": [ "route", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "shape-ready", 0 ],
                                    "source": [ "shape", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "coordinator-return-1", 0 ],
                                    "source": [ "shape-ready", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 790.0, 100.0, 330.0, 23.0 ],
                    "text": "p analysis-and-live-capture"
                }
            },
            {
                "box": {
                    "id": "module-map",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 5,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 34.0, 99.0, 1402.0, 745.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "section-0",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 5,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 173.0, 99.0, 1263.0, 730.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "raw-in",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 100.0, 169.79999999999998, 22.0 ],
                                                    "text": "r vbs432-dataset-in"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "raw",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 30.0, 150.0, 209.39999999999998, 22.0 ],
                                                    "text": "fluid.dataset~ vbs432-raw"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "done",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 250.0, 189.6, 22.0 ],
                                                    "text": "r vbs432-analysis-done"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "done-route",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 30.0, 305.0, 84.0, 22.0 ],
                                                    "text": "route done"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "normalise",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 360.0, 315.0, 22.0 ],
                                                    "text": "fittransform vbs432-raw vbs432-normal"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "norm",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 30.0, 420.0, 123.6, 22.0 ],
                                                    "text": "fluid.normalize~"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "built",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "bang", "bang", "bang" ],
                                                    "patching_rect": [ 30.0, 480.0, 64.19999999999999, 22.0 ],
                                                    "text": "t b b b"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "dump",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 540.0, 60.0, 22.0 ],
                                                    "text": "dump"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "data",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 30.0, 600.0, 229.2, 22.0 ],
                                                    "text": "fluid.dataset~ vbs432-normal"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "dump-route",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 30.0, 660.0, 84.0, 22.0 ],
                                                    "text": "route dump"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "plot-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 30.0, 720.0, 130.2, 22.0 ],
                                                    "text": "s vbs432-plot"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "fit",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 390.0, 540.0, 156.6, 22.0 ],
                                                    "text": "fit vbs432-normal"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "ready",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 780.0, 160.0, 60.0, 22.0 ],
                                                    "text": "1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "ready-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 780.0, 220.0, 136.8, 22.0 ],
                                                    "text": "s vbs432-ready"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "status",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 1000.0000488758087, 160.0, 251.0, 22.0 ],
                                                    "text": "Ready / press Play and move across the map"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "status-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 1000.0, 220.0, 163.2, 22.0 ],
                                                    "text": "s vbs432-status-ui"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "send-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 390.0, 600.0, 222.6, 22.0 ],
                                                    "text": "s vbs432-map-fit-neighbours"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "receive-2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 780.0, 100.0, 209.39999999999998, 22.0 ],
                                                    "text": "r vbs432-map-query-result"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "receive-3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 145.0, 671.0, 189.6, 22.0 ],
                                                    "text": "r vbs432-map-highlight"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "send-4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 390.0, 660.0, 209.39999999999998, 22.0 ],
                                                    "text": "s vbs432-map-fit-movement"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "occupancy-map",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 790.0, 300.0, 22.0 ],
                                                    "text": "prepend samplemap"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "occupancy-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 30.0, 845.0, 300.0, 22.0 ],
                                                    "text": "s vbs432-analysis-control"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "dump", 0 ],
                                                    "source": [ "built", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "fit", 0 ],
                                                    "source": [ "built", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "dump-route", 0 ],
                                                    "source": [ "data", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "done-route", 0 ],
                                                    "source": [ "done", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "normalise", 0 ],
                                                    "source": [ "done-route", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "data", 0 ],
                                                    "source": [ "dump", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "occupancy-map", 0 ],
                                                    "order": 0,
                                                    "source": [ "dump-route", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "plot-send", 0 ],
                                                    "order": 1,
                                                    "source": [ "dump-route", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "send-1", 0 ],
                                                    "order": 1,
                                                    "source": [ "fit", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "send-4", 0 ],
                                                    "order": 0,
                                                    "source": [ "fit", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "built", 0 ],
                                                    "source": [ "norm", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "norm", 0 ],
                                                    "source": [ "normalise", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "occupancy-send", 0 ],
                                                    "source": [ "occupancy-map", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "raw", 0 ],
                                                    "source": [ "raw-in", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "ready-send", 0 ],
                                                    "source": [ "ready", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "ready", 0 ],
                                                    "order": 1,
                                                    "source": [ "receive-2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "status", 0 ],
                                                    "order": 0,
                                                    "source": [ "receive-2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "plot-send", 0 ],
                                                    "source": [ "receive-3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "status-send", 0 ],
                                                    "source": [ "status", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 30.0, 155.0, 170.0, 22.0 ],
                                    "text": "p build-map"
                                }
                            },
                            {
                                "box": {
                                    "id": "section-1",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 5,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 34.0, 99.0, 1402.0, 745.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "tree",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 462.0, 240.0, 330.0, 22.0 ],
                                                    "text": "fluid.kdtree~ @numneighbours 0 @radius 0.2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "fitroute",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "", "", "" ],
                                                    "patching_rect": [ 462.0, 300.0, 136.8, 22.0 ],
                                                    "text": "route fit knearest"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "mapcmd",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 115.0, 123.6, 22.0 ],
                                                    "text": "r vbs432-map"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "maproute",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 30.0, 170.0, 97.19999999999999, 22.0 ],
                                                    "text": "route radius"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "radius",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 225.0, 110.39999999999999, 22.0 ],
                                                    "text": "prepend radius"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "tick",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 462.0, 115.0, 130.2, 22.0 ],
                                                    "text": "r vbs432-tick"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "query",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 462.0, 170.0, 183.0, 22.0 ],
                                                    "text": "knearest vbs432-query"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "empty",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 462.0, 360.0, 84.0, 22.0 ],
                                                    "text": "route bang"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "list",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 753.0, 390.0, 60.0, 22.0 ],
                                                    "text": "t l l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "store",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 740.0, 465.0, 60.0, 22.0 ],
                                                    "text": "zl.reg"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "len",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 980.0, 415.0, 60.0, 22.0 ],
                                                    "text": "zl.len"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "order",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "bang", "int" ],
                                                    "patching_rect": [ 980.0, 470.0, 60.0, 22.0 ],
                                                    "text": "t b i"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "random",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 980.0, 525.0, 70.8, 22.0 ],
                                                    "text": "random 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "index",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 980.0, 580.0, 60.0, 22.0 ],
                                                    "text": "+ 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "selectorder",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "bang", "int" ],
                                                    "patching_rect": [ 980.0, 635.0, 60.0, 22.0 ],
                                                    "text": "t b i"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "nth",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 765.0, 702.0, 70.8, 22.0 ],
                                                    "text": "zl.nth 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "id-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 740.0, 755.0, 156.6, 22.0 ],
                                                    "text": "s vbs432-selected"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "highlight",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 1200.0, 470.0, 130.2, 22.0 ],
                                                    "text": "prepend highlight"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "highlight-change",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 1200.0, 415.0, 77.4, 22.0 ],
                                                    "text": "zl.change"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "receive-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 164.0, 84.0, 184.0, 22.0 ],
                                                    "text": "r vbs432-map-fit-neighbours"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "send-2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 252.0, 420.0, 173.0, 22.0 ],
                                                    "text": "s vbs432-map-query-result"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "send-3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 1200.0, 525.0, 225.0, 22.0 ],
                                                    "text": "s vbs432-map-highlight"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "receive-5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 855.0, 711.0, 310.0, 22.0 ],
                                                    "text": "r vbs432-map-movement-selected"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "empty-highlight",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 710.0, 140.0, 22.0 ],
                                                    "text": "highlight"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "empty-highlight", 0 ],
                                                    "source": [ "empty", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "list", 0 ],
                                                    "source": [ "empty", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "send-3", 0 ],
                                                    "source": [ "empty-highlight", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "empty", 0 ],
                                                    "source": [ "fitroute", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "send-2", 0 ],
                                                    "source": [ "fitroute", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "send-3", 0 ],
                                                    "source": [ "highlight", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "highlight", 0 ],
                                                    "source": [ "highlight-change", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "selectorder", 0 ],
                                                    "source": [ "index", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "order", 0 ],
                                                    "source": [ "len", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "highlight-change", 0 ],
                                                    "order": 0,
                                                    "source": [ "list", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "len", 0 ],
                                                    "source": [ "list", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "store", 1 ],
                                                    "order": 1,
                                                    "source": [ "list", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "maproute", 0 ],
                                                    "source": [ "mapcmd", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "radius", 0 ],
                                                    "source": [ "maproute", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "id-send", 0 ],
                                                    "source": [ "nth", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "random", 1 ],
                                                    "source": [ "order", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "random", 0 ],
                                                    "source": [ "order", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "tree", 0 ],
                                                    "source": [ "query", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "tree", 0 ],
                                                    "source": [ "radius", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "index", 0 ],
                                                    "source": [ "random", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "tree", 0 ],
                                                    "source": [ "receive-1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "id-send", 0 ],
                                                    "source": [ "receive-5", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "nth", 1 ],
                                                    "source": [ "selectorder", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "store", 0 ],
                                                    "midpoints": [ 989.5, 675.0, 705.0, 675.0, 705.0, 445.0, 749.5, 445.0 ],
                                                    "source": [ "selectorder", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "nth", 0 ],
                                                    "source": [ "store", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "query", 0 ],
                                                    "source": [ "tick", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "fitroute", 0 ],
                                                    "source": [ "tree", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 900.0, 155.0, 235.0, 22.0 ],
                                    "text": "p repeat-neighbourhood"
                                }
                            },
                            {
                                "box": {
                                    "id": "section-2",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 5,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 34.0, 99.0, 1402.0, 745.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "cursor",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 100.0, 156.6, 22.0 ],
                                                    "text": "r vbs432-position"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "querywrite",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "buffer" ],
                                                    "patching_rect": [ 30.0, 210.0, 330.0, 22.0 ],
                                                    "text": "fluid.list2buf @destination vbs432-query"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "querybuffer",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "float", "bang" ],
                                                    "patching_rect": [ 420.0, 210.0, 320.0, 22.0 ],
                                                    "text": "buffer~ vbs432-query @samps 2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "init",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 420.0, 155.0, 123.6, 22.0 ],
                                                    "text": "loadmess 0.5 0.5"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "cursor-limit",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 155.0, 64.19999999999999, 22.0 ],
                                                    "text": "qlim 25"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "move-complete",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "bang" ],
                                                    "patching_rect": [ 30.0, 280.0, 60.0, 22.0 ],
                                                    "text": "t b"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "move-query",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 370.0, 183.0, 22.0 ],
                                                    "text": "knearest vbs432-query"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "move-tree",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 30.0, 445.0, 216.0, 22.0 ],
                                                    "text": "fluid.kdtree~ @numneighbours 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "move-route",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 30.0, 500.0, 110.39999999999999, 22.0 ],
                                                    "text": "route knearest"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "move-change",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 30.0, 532.0, 77.4, 22.0 ],
                                                    "text": "zl.change"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "move-play",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 375.0, 375.0, 150.0, 22.0 ],
                                                    "text": "r vbs432-play-ui"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "move-gate",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 51.0, 611.0, 60.0, 22.0 ],
                                                    "text": "gate 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "move-query-gate",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 335.0, 60.0, 22.0 ],
                                                    "text": "gate 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "receive-4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 63.0, 404.0, 209.39999999999998, 22.0 ],
                                                    "text": "r vbs432-map-fit-movement"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "send-5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 51.0, 665.0, 242.39999999999998, 22.0 ],
                                                    "text": "s vbs432-map-movement-selected"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "notify-query",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 420.0, 335.0, 189.6, 22.0 ],
                                                    "text": "s vbs432-query-updated"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "query-update-bang",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "bang" ],
                                                    "patching_rect": [ 420.0, 280.0, 60.0, 22.0 ],
                                                    "text": "t b"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "mode",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 760.0, 80.0, 240.0, 22.0 ],
                                                    "text": "r vbs432-clock-mode"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "free",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 760.0, 130.0, 80.0, 22.0 ],
                                                    "text": "== 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "allowed",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 760.0, 190.0, 130.0, 22.0 ],
                                                    "text": "pak 0 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "allow",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 760.0, 240.0, 190.0, 22.0 ],
                                                    "text": "expr $i1 && $i2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "occupancy",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 760.0, 310.0, 330.0, 22.0 ],
                                                    "text": "r vbs432-radius-has-fragment"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "occupancy-edge",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "bang", "bang", "" ],
                                                    "patching_rect": [ 760.0, 360.0, 160.0, 22.0 ],
                                                    "text": "sel 0 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "clear-change",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 760.0, 410.0, 140.0, 22.0 ],
                                                    "text": "zlclear"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "reenter",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 970.0, 410.0, 140.0, 22.0 ],
                                                    "text": "deferlow"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "move-gate", 0 ],
                                                    "order": 0,
                                                    "source": [ "allow", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "move-query-gate", 0 ],
                                                    "order": 1,
                                                    "source": [ "allow", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "allow", 0 ],
                                                    "source": [ "allowed", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "move-change", 0 ],
                                                    "source": [ "clear-change", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "cursor-limit", 0 ],
                                                    "source": [ "cursor", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "querywrite", 0 ],
                                                    "source": [ "cursor-limit", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "allowed", 1 ],
                                                    "source": [ "free", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "querywrite", 0 ],
                                                    "source": [ "init", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "free", 0 ],
                                                    "source": [ "mode", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "move-gate", 1 ],
                                                    "source": [ "move-change", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "move-query-gate", 1 ],
                                                    "source": [ "move-complete", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "send-5", 0 ],
                                                    "source": [ "move-gate", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "allowed", 0 ],
                                                    "source": [ "move-play", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "move-tree", 0 ],
                                                    "source": [ "move-query", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "move-query", 0 ],
                                                    "source": [ "move-query-gate", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "move-change", 0 ],
                                                    "source": [ "move-route", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "move-route", 0 ],
                                                    "source": [ "move-tree", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "occupancy-edge", 0 ],
                                                    "source": [ "occupancy", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "clear-change", 0 ],
                                                    "source": [ "occupancy-edge", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "reenter", 0 ],
                                                    "source": [ "occupancy-edge", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "notify-query", 0 ],
                                                    "source": [ "query-update-bang", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "move-complete", 0 ],
                                                    "order": 1,
                                                    "source": [ "querywrite", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "query-update-bang", 0 ],
                                                    "order": 0,
                                                    "source": [ "querywrite", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "move-tree", 0 ],
                                                    "source": [ "receive-4", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "move-complete", 0 ],
                                                    "source": [ "reenter", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 465.0, 155.0, 215.0, 22.0 ],
                                    "text": "p respond-to-movement"
                                }
                            }
                        ],
                        "lines": []
                    },
                    "patching_rect": [ 1170.0, 100.0, 330.0, 23.0 ],
                    "text": "p dataset-and-neighbours"
                }
            },
            {
                "box": {
                    "id": "module-playback",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 5,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 80.0, 80.0, 1250.0, 850.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "section-0",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 5,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 80.0, 1050.0, 620.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "cmd",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 75.0, 240.0, 22.0 ],
                                                    "text": "r vbs432-commands"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "route",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "", "", "" ],
                                                    "patching_rect": [ 30.0, 130.0, 190.0, 22.0 ],
                                                    "text": "route play pressure"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "playreq",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 390.0, 185.0, 260.0, 22.0 ],
                                                    "text": "s vbs432-play-request"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "rate",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 185.0, 320.0, 22.0 ],
                                                    "text": "expr 1000. / (0.7 * pow(40.\\, $f1))"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "play-in",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 390.0, 75.0, 260.0, 22.0 ],
                                                    "text": "r vbs432-play-request"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "gate",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 390.0, 130.0, 90.0, 22.0 ],
                                                    "text": "* 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "ready",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 690.0, 75.0, 230.0, 22.0 ],
                                                    "text": "r vbs432-ready"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "playorder",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "int", "int", "int" ],
                                                    "patching_rect": [ 390.0, 295.0, 100.0, 22.0 ],
                                                    "text": "t i i i"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "playui",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 390.0, 350.0, 230.0, 22.0 ],
                                                    "text": "s vbs432-play-ui"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "metro",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "bang" ],
                                                    "patching_rect": [ 30.0, 295.0, 130.0, 22.0 ],
                                                    "text": "metro 200"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "tick",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 30.0, 405.0, 220.0, 22.0 ],
                                                    "text": "s vbs432-tick"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "stopsel",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "bang", "" ],
                                                    "patching_rect": [ 690.0, 350.0, 90.0, 22.0 ],
                                                    "text": "sel 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "stopvoices",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 690.0, 405.0, 190.0, 22.0 ],
                                                    "text": "setvalue 0 stop"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "voicebus",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 690.0, 460.0, 230.0, 22.0 ],
                                                    "text": "s vbs432-voice"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "dsp",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 4,
                                                    "outlettype": [ "int", "float", "int", "int" ],
                                                    "patching_rect": [ 690.0, 130.0, 100.0, 22.0 ],
                                                    "text": "dspstate~"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "dspoff",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "bang", "" ],
                                                    "patching_rect": [ 690.0, 185.0, 80.0, 22.0 ],
                                                    "text": "sel 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "playzero",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 690.0, 240.0, 65.0, 22.0 ],
                                                    "text": "0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "audio-gate",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 390.0, 240.0, 90.0, 22.0 ],
                                                    "text": "* 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "free-mode",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 465.0, 250.0, 22.0 ],
                                                    "text": "r vbs432-clock-mode"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "is-free",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 30.0, 520.0, 80.0, 22.0 ],
                                                    "text": "== 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "free-ticks",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 350.0, 110.0, 22.0 ],
                                                    "text": "gate 1 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "dsp-initial",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "bang" ],
                                                    "patching_rect": [ 980.0, 130.0, 150.0, 22.0 ],
                                                    "text": "loadbang"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "playorder", 0 ],
                                                    "source": [ "audio-gate", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "route", 0 ],
                                                    "source": [ "cmd", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "audio-gate", 1 ],
                                                    "order": 1,
                                                    "source": [ "dsp", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "dspoff", 0 ],
                                                    "order": 0,
                                                    "source": [ "dsp", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "dsp", 0 ],
                                                    "source": [ "dsp-initial", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "playzero", 0 ],
                                                    "source": [ "dspoff", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "is-free", 0 ],
                                                    "source": [ "free-mode", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "tick", 0 ],
                                                    "source": [ "free-ticks", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "audio-gate", 0 ],
                                                    "source": [ "gate", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "free-ticks", 0 ],
                                                    "source": [ "is-free", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "free-ticks", 1 ],
                                                    "source": [ "metro", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "gate", 0 ],
                                                    "source": [ "play-in", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "metro", 0 ],
                                                    "source": [ "playorder", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "playui", 0 ],
                                                    "source": [ "playorder", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "stopsel", 0 ],
                                                    "source": [ "playorder", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "playreq", 0 ],
                                                    "source": [ "playzero", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "metro", 1 ],
                                                    "source": [ "rate", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "gate", 1 ],
                                                    "source": [ "ready", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "playreq", 0 ],
                                                    "source": [ "route", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "rate", 0 ],
                                                    "source": [ "route", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "stopvoices", 0 ],
                                                    "source": [ "stopsel", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "voicebus", 0 ],
                                                    "source": [ "stopvoices", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 30.0, 84.0, 160.0, 22.0 ],
                                    "text": "p transport-and-stop"
                                }
                            },
                            {
                                "box": {
                                    "id": "section-1",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 5,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 80.0, 1250.0, 850.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "selected",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 84.0, 167.0, 22.0 ],
                                                    "text": "r vbs432-selected"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "metadata",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 4,
                                                    "outlettype": [ "", "", "", "" ],
                                                    "patching_rect": [ 30.0, 200.0, 200.0, 22.0 ],
                                                    "saved_object_attributes": {
                                                        "embed": 0,
                                                        "precision": 6
                                                    },
                                                    "text": "coll vbs432-slices"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "split",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 30.0, 255.0, 80.0, 22.0 ],
                                                    "text": "t l l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "unpack",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "float", "float", "" ],
                                                    "patching_rect": [ 200.0, 310.0, 130.0, 22.0 ],
                                                    "text": "unpack f f s"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "times",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 30.0, 310.0, 100.0, 22.0 ],
                                                    "text": "zl.slice 2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "bank-join",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 30.0, 365.0, 120.0, 22.0 ],
                                                    "text": "zl.join"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "note",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 420.0, 160.0, 22.0 ],
                                                    "text": "prepend note"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "voice-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 30.0, 475.0, 230.0, 22.0 ],
                                                    "text": "s vbs432-voice"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "occupied",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 340.0, 105.0, 330.0, 22.0 ],
                                                    "text": "r vbs432-radius-has-fragment"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "occupied-gate",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 145.0, 200.0, 22.0 ],
                                                    "text": "gate 1 0"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "note", 0 ],
                                                    "source": [ "bank-join", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "split", 0 ],
                                                    "source": [ "metadata", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "voice-send", 0 ],
                                                    "source": [ "note", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "occupied-gate", 0 ],
                                                    "source": [ "occupied", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "metadata", 0 ],
                                                    "source": [ "occupied-gate", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "occupied-gate", 1 ],
                                                    "source": [ "selected", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "times", 0 ],
                                                    "source": [ "split", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "unpack", 0 ],
                                                    "source": [ "split", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "bank-join", 0 ],
                                                    "source": [ "times", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "bank-join", 1 ],
                                                    "source": [ "unpack", 2 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 235.0, 84.0, 167.0, 22.0 ],
                                    "text": "p selected-vocal-notes"
                                }
                            }
                        ],
                        "lines": []
                    },
                    "patching_rect": [ 30.0, 205.0, 330.0, 23.0 ],
                    "text": "p playback-controls"
                }
            },
            {
                "box": {
                    "id": "module-audio",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 5,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 134.0, 99.0, 1250.0, 745.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "play-in",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 30.0, 345.0, 22.0 ],
                                    "text": "r vbs432-voice"
                                }
                            },
                            {
                                "box": {
                                    "id": "voices",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 30.0, 85.0, 345.0, 22.0 ],
                                    "text": "poly~ \"Fragments [subpatch]\" 16 args vbs432-a @steal 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "blend",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 410.0, 30.0, 280.0, 22.0 ],
                                    "text": "r vbs432-neural-mix"
                                }
                            },
                            {
                                "box": {
                                    "id": "inverse",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "float" ],
                                    "patching_rect": [ 410.0, 85.0, 280.0, 22.0 ],
                                    "text": "!- 1."
                                }
                            },
                            {
                                "box": {
                                    "id": "v-pack",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 410.0, 140.0, 280.0, 22.0 ],
                                    "text": "pack 1. 30"
                                }
                            },
                            {
                                "box": {
                                    "id": "v-line",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "bang" ],
                                    "patching_rect": [ 410.0, 195.0, 280.0, 22.0 ],
                                    "text": "line~ 1."
                                }
                            },
                            {
                                "box": {
                                    "id": "v-gain",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 30.0, 250.0, 345.0, 22.0 ],
                                    "text": "*~"
                                }
                            },
                            {
                                "box": {
                                    "id": "s-pack",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1100.0, 85.0, 280.0, 22.0 ],
                                    "text": "pack 0. 30"
                                }
                            },
                            {
                                "box": {
                                    "id": "s-line",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "bang" ],
                                    "patching_rect": [ 1100.0, 140.0, 280.0, 22.0 ],
                                    "text": "line~ 0."
                                }
                            },
                            {
                                "box": {
                                    "id": "s-gain",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 730.0, 250.0, 345.0, 22.0 ],
                                    "text": "*~"
                                }
                            },
                            {
                                "box": {
                                    "id": "mix",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 30.0, 310.0, 600.0, 22.0 ],
                                    "text": "+~"
                                }
                            },
                            {
                                "box": {
                                    "id": "mic",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 1090.0, 302.0, 250.0, 22.0 ],
                                    "text": "r~ vbs432-input"
                                }
                            },
                            {
                                "box": {
                                    "id": "monitor",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1365.0, 202.0, 300.0, 22.0 ],
                                    "text": "r vbs432-monitor"
                                }
                            },
                            {
                                "box": {
                                    "id": "monpack",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1365.0, 252.0, 300.0, 22.0 ],
                                    "text": "pack 0. 30"
                                }
                            },
                            {
                                "box": {
                                    "id": "monline",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "bang" ],
                                    "patching_rect": [ 1365.0, 302.0, 300.0, 22.0 ],
                                    "text": "line~"
                                }
                            },
                            {
                                "box": {
                                    "id": "mongain",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 1090.0, 370.0, 300.0, 22.0 ],
                                    "text": "*~"
                                }
                            },
                            {
                                "box": {
                                    "id": "all",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 30.0, 680.0, 600.0, 22.0 ],
                                    "text": "+~"
                                }
                            },
                            {
                                "box": {
                                    "hint": "Output gain: default 92%; midpoint 0 dB; maximum vocal/neural boost +30 dB. Samples do not receive the extra boost.",
                                    "id": "volume",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 700.0, 365.0, 260.0, 22.0 ],
                                    "text": "r vbs432-volume"
                                }
                            },
                            {
                                "box": {
                                    "id": "volpack",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 700.0, 413.0, 260.0, 22.0 ],
                                    "text": "pack 0.18 30"
                                }
                            },
                            {
                                "box": {
                                    "id": "volline",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "bang" ],
                                    "patching_rect": [ 700.0, 461.0, 260.0, 22.0 ],
                                    "text": "line~ 0.18"
                                }
                            },
                            {
                                "box": {
                                    "id": "master",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 30.0, 560.0, 280.0, 22.0 ],
                                    "text": "*~"
                                }
                            },
                            {
                                "box": {
                                    "id": "clip",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 30.0, 1245.0, 260.0, 22.0 ],
                                    "text": "clip~ -0.9 0.9"
                                }
                            },
                            {
                                "box": {
                                    "id": "meter",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 30.0, 1300.0, 260.0, 22.0 ],
                                    "text": "s~ vbs432-output"
                                }
                            },
                            {
                                "box": {
                                    "id": "dac",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 340.0, 1310.0, 280.0, 22.0 ],
                                    "text": "dac~ 1 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "reverb",
                                    "maxclass": "newobj",
                                    "numinlets": 4,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "signal" ],
                                    "patching_rect": [ 30.0, 1070.0, 650.0, 45.0 ],
                                    "text": "abl.device.reverb~ @predelay 0.015 @damping 6500 @decay 0.65 @mix 0.2"
                                }
                            },
                            {
                                "box": {
                                    "id": "master-right",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 715.0, 1190.0, 280.0, 22.0 ],
                                    "text": "*~"
                                }
                            },
                            {
                                "box": {
                                    "id": "clip-right",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 715.0, 1245.0, 280.0, 22.0 ],
                                    "text": "clip~ -0.9 0.9"
                                }
                            },
                            {
                                "box": {
                                    "id": "reverb-r",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 820.0, 870.0, 280.0, 22.0 ],
                                    "text": "r vbs432-reverb"
                                }
                            },
                            {
                                "box": {
                                    "id": "reverb-pack",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 820.0, 917.0, 280.0, 22.0 ],
                                    "text": "pack 0.2 50"
                                }
                            },
                            {
                                "box": {
                                    "id": "reverb-line",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "patching_rect": [ 820.0, 964.0, 280.0, 22.0 ],
                                    "text": "line 0.2 20"
                                }
                            },
                            {
                                "box": {
                                    "id": "reverb-mix",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 820.0, 1011.0, 280.0, 22.0 ],
                                    "text": "prepend mix"
                                }
                            },
                            {
                                "box": {
                                    "id": "neural-layer",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 5,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 80.0, 730.0, 690.0 ],
                                        "default_fontsize": 13.0,
                                        "boxes": [
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "in",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 30.0, 35.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "model",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 30.0, 565.0, 625.0, 22.0 ],
                                                    "text": "neural.live~ gtsinger_b2048_r44100_z16_noncausal.pte forward"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "mix",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 175.0, 35.0, 185.0, 22.0 ],
                                                    "text": "r vbs432-neural-mix"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "play",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 480.0, 35.0, 180.0, 22.0 ],
                                                    "text": "r vbs432-play-ui"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "mix-active",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 175.0, 85.0, 95.0, 22.0 ],
                                                    "text": "> 0.0001"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "states",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 175.0, 135.0, 145.0, 22.0 ],
                                                    "text": "pak 0 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wanted",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 175.0, 185.0, 145.0, 22.0 ],
                                                    "text": "expr $i1 && $i2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "active-change",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "", "int", "int" ],
                                                    "patching_rect": [ 175.0, 235.0, 95.0, 22.0 ],
                                                    "text": "change"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "active-select",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "bang", "bang", "" ],
                                                    "patching_rect": [ 175.0, 285.0, 95.0, 22.0 ],
                                                    "text": "sel 0 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "off-delay",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "bang" ],
                                                    "patching_rect": [ 175.0, 420.0, 95.0, 22.0 ],
                                                    "text": "delay 100"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "off",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 175.0, 463.0, 65.0, 22.0 ],
                                                    "text": "0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "on-order",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "bang", "bang" ],
                                                    "patching_rect": [ 480.0, 337.0, 80.0, 22.0 ],
                                                    "text": "t b b"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "cancel-off",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 330.0, 378.0, 65.0, 22.0 ],
                                                    "text": "stop"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "on",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 480.0, 463.0, 65.0, 22.0 ],
                                                    "text": "1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "enable",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 175.0, 505.0, 145.0, 22.0 ],
                                                    "text": "enable_model $1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "out",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 30.0, 622.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "active-select", 0 ],
                                                    "source": [ "active-change", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "off-delay", 0 ],
                                                    "source": [ "active-select", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "on-order", 0 ],
                                                    "source": [ "active-select", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "off-delay", 0 ],
                                                    "source": [ "cancel-off", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "model", 0 ],
                                                    "source": [ "enable", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "model", 0 ],
                                                    "source": [ "in", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "mix-active", 0 ],
                                                    "source": [ "mix", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "states", 0 ],
                                                    "source": [ "mix-active", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "out", 0 ],
                                                    "source": [ "model", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "enable", 0 ],
                                                    "source": [ "off", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "off", 0 ],
                                                    "source": [ "off-delay", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "enable", 0 ],
                                                    "source": [ "on", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "cancel-off", 0 ],
                                                    "source": [ "on-order", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "on", 0 ],
                                                    "source": [ "on-order", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "states", 1 ],
                                                    "source": [ "play", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "wanted", 0 ],
                                                    "source": [ "states", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "active-change", 0 ],
                                                    "source": [ "wanted", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 730.0, 140.0, 345.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "fontsize": 13.0
                                    },
                                    "text": "p neural-layer"
                                }
                            },
                            {
                                "box": {
                                    "id": "sample-left",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 760.0, 660.0, 300.0, 22.0 ],
                                    "text": "r~ vbs432-sample-left"
                                }
                            },
                            {
                                "box": {
                                    "id": "sample-right",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 1090.0, 660.0, 300.0, 22.0 ],
                                    "text": "r~ vbs432-sample-right"
                                }
                            },
                            {
                                "box": {
                                    "id": "sample-sum",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 760.0, 715.0, 300.0, 22.0 ],
                                    "text": "+~"
                                }
                            },
                            {
                                "box": {
                                    "id": "sample-mono",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 760.0, 770.0, 300.0, 22.0 ],
                                    "text": "*~"
                                }
                            },
                            {
                                "box": {
                                    "id": "with-samples",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 30.0, 885.0, 650.0, 22.0 ],
                                    "text": "+~"
                                }
                            },
                            {
                                "box": {
                                    "id": "sample-transport",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 5,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 80.0, 720.0, 560.0 ],
                                        "default_fontsize": 13.0,
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "play",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 90.0, 280.0, 22.0 ],
                                                    "text": "r vbs432-play-ui"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "change",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "", "int", "int" ],
                                                    "patching_rect": [ 25.0, 300.0, 630.0, 22.0 ],
                                                    "text": "change 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "fade",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 355.0, 630.0, 22.0 ],
                                                    "text": "pack 0. 100"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "line",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "signal", "bang" ],
                                                    "patching_rect": [ 25.0, 410.0, 630.0, 22.0 ],
                                                    "text": "line~ 0."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "out",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 465.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "fade", 0 ],
                                                    "source": [ "change", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "line", 0 ],
                                                    "source": [ "fade", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "out", 0 ],
                                                    "source": [ "line", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "change", 0 ],
                                                    "source": [ "play", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 1090.0, 770.0, 330.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "fontsize": 13.0
                                    },
                                    "text": "p sample-output-gate"
                                }
                            },
                            {
                                "box": {
                                    "id": "sample-active",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 760.0, 825.0, 240.0, 22.0 ],
                                    "text": "*~"
                                }
                            },
                            {
                                "box": {
                                    "id": "radius-audibility",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 5,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 80.0, 1050.0, 730.0 ],
                                        "default_fontsize": 13.0,
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "occupied",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 100.0, 300.0, 22.0 ],
                                                    "text": "r vbs432-radius-has-fragment"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "play",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 370.0, 100.0, 270.0, 22.0 ],
                                                    "text": "r vbs432-play-ui"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "state",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 175.0, 700.0, 22.0 ],
                                                    "text": "pak 0 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "allowed",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 240.0, 400.0, 22.0 ],
                                                    "text": "expr $i1 && $i2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "change",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "", "int", "int" ],
                                                    "patching_rect": [ 25.0, 305.0, 200.0, 22.0 ],
                                                    "text": "change 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "fade",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 370.0, 200.0, 22.0 ],
                                                    "text": "pack 0. 20"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "line",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "signal", "bang" ],
                                                    "patching_rect": [ 25.0, 435.0, 200.0, 22.0 ],
                                                    "text": "line~ 0."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "out",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 500.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "leave",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "bang", "" ],
                                                    "patching_rect": [ 500.0, 305.0, 180.0, 22.0 ],
                                                    "text": "sel 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "stop",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 500.0, 370.0, 250.0, 22.0 ],
                                                    "text": "setvalue 0 stop"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "voices",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 500.0, 435.0, 250.0, 22.0 ],
                                                    "text": "s vbs432-voice"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "change", 0 ],
                                                    "source": [ "allowed", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "fade", 0 ],
                                                    "source": [ "change", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "line", 0 ],
                                                    "source": [ "fade", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "stop", 0 ],
                                                    "source": [ "leave", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "out", 0 ],
                                                    "source": [ "line", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "leave", 0 ],
                                                    "order": 0,
                                                    "source": [ "occupied", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "state", 0 ],
                                                    "order": 1,
                                                    "source": [ "occupied", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "state", 1 ],
                                                    "source": [ "play", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "allowed", 0 ],
                                                    "source": [ "state", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "voices", 0 ],
                                                    "source": [ "stop", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 655.0, 310.0, 310.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "fontsize": 13.0
                                    },
                                    "text": "p radius-audibility"
                                }
                            },
                            {
                                "box": {
                                    "id": "audible-volume",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 30.0, 370.0, 280.0, 22.0 ],
                                    "text": "*~"
                                }
                            },
                            {
                                "box": {
                                    "id": "vocal-boost",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 345.0, 520.0, 260.0, 22.0 ],
                                    "text": "clip~ 1. 32."
                                }
                            },
                            {
                                "box": {
                                    "id": "output-attenuation",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 700.0, 1125.0, 260.0, 22.0 ],
                                    "text": "clip~ 0. 1."
                                }
                            },
                            {
                                "box": {
                                    "id": "output-left",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 30.0, 1190.0, 260.0, 22.0 ],
                                    "text": "*~"
                                }
                            },
                            {
                                "box": {
                                    "id": "sample-volume-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1415.0, 605.0, 310.0, 22.0 ],
                                    "text": "r vbs432-sample-volume"
                                }
                            },
                            {
                                "box": {
                                    "id": "sample-volume-pack",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1415.0, 660.0, 310.0, 22.0 ],
                                    "text": "pack 1.119361 30"
                                }
                            },
                            {
                                "box": {
                                    "id": "sample-volume-line",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "bang" ],
                                    "patching_rect": [ 1415.0, 715.0, 310.0, 22.0 ],
                                    "text": "line~ 1.119361"
                                }
                            },
                            {
                                "box": {
                                    "id": "fragment-limiter",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 30.0, 620.0, 640.0, 22.0 ],
                                    "text": "limi~ 1 256 @threshold -3. @lookahead 128 @release 50. @preamp 0. @postamp 0. @dcblock 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "monitor-boost",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 1100.0, 560.0, 300.0, 22.0 ],
                                    "text": "*~"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "with-samples", 0 ],
                                    "source": [ "all", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "master", 0 ],
                                    "source": [ "audible-volume", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "inverse", 0 ],
                                    "order": 1,
                                    "source": [ "blend", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s-pack", 0 ],
                                    "order": 0,
                                    "source": [ "blend", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "dac", 0 ],
                                    "order": 0,
                                    "source": [ "clip", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "meter", 0 ],
                                    "order": 1,
                                    "source": [ "clip", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "dac", 1 ],
                                    "source": [ "clip-right", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "all", 0 ],
                                    "source": [ "fragment-limiter", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "v-pack", 0 ],
                                    "source": [ "inverse", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "fragment-limiter", 0 ],
                                    "source": [ "master", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "clip-right", 0 ],
                                    "source": [ "master-right", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "mongain", 0 ],
                                    "source": [ "mic", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "audible-volume", 0 ],
                                    "source": [ "mix", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "monitor-boost", 0 ],
                                    "source": [ "mongain", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "monpack", 0 ],
                                    "source": [ "monitor", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "all", 1 ],
                                    "source": [ "monitor-boost", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "mongain", 1 ],
                                    "source": [ "monline", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "monline", 0 ],
                                    "source": [ "monpack", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s-gain", 0 ],
                                    "source": [ "neural-layer", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "master-right", 1 ],
                                    "order": 0,
                                    "source": [ "output-attenuation", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "output-left", 1 ],
                                    "order": 1,
                                    "source": [ "output-attenuation", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "clip", 0 ],
                                    "source": [ "output-left", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "voices", 0 ],
                                    "source": [ "play-in", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "audible-volume", 1 ],
                                    "source": [ "radius-audibility", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "master-right", 0 ],
                                    "source": [ "reverb", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "output-left", 0 ],
                                    "source": [ "reverb", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "reverb-mix", 0 ],
                                    "source": [ "reverb-line", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "reverb", 0 ],
                                    "source": [ "reverb-mix", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "reverb-line", 0 ],
                                    "source": [ "reverb-pack", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "reverb-pack", 0 ],
                                    "source": [ "reverb-r", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "mix", 1 ],
                                    "source": [ "s-gain", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s-gain", 1 ],
                                    "source": [ "s-line", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s-line", 0 ],
                                    "source": [ "s-pack", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "with-samples", 1 ],
                                    "source": [ "sample-active", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "sample-sum", 0 ],
                                    "source": [ "sample-left", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "sample-active", 0 ],
                                    "source": [ "sample-mono", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "sample-sum", 1 ],
                                    "source": [ "sample-right", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "sample-mono", 0 ],
                                    "source": [ "sample-sum", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "sample-active", 1 ],
                                    "source": [ "sample-transport", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "sample-mono", 1 ],
                                    "source": [ "sample-volume-line", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "sample-volume-line", 0 ],
                                    "source": [ "sample-volume-pack", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "sample-volume-pack", 0 ],
                                    "source": [ "sample-volume-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "mix", 0 ],
                                    "source": [ "v-gain", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "v-gain", 1 ],
                                    "source": [ "v-line", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "v-line", 0 ],
                                    "source": [ "v-pack", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "master", 1 ],
                                    "order": 0,
                                    "source": [ "vocal-boost", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "monitor-boost", 1 ],
                                    "order": 1,
                                    "source": [ "vocal-boost", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "neural-layer", 0 ],
                                    "order": 0,
                                    "source": [ "voices", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "v-gain", 0 ],
                                    "order": 1,
                                    "source": [ "voices", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "output-attenuation", 0 ],
                                    "order": 0,
                                    "source": [ "volline", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "vocal-boost", 0 ],
                                    "order": 1,
                                    "source": [ "volline", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "volline", 0 ],
                                    "source": [ "volpack", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "volpack", 0 ],
                                    "source": [ "volume", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "reverb", 0 ],
                                    "source": [ "with-samples", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 410.0, 205.0, 330.0, 23.0 ],
                    "text": "p audio-mix"
                }
            },
            {
                "box": {
                    "id": "radius-display",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 5,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 134.0, 99.0, 1250.0, 745.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "comment": "",
                                    "id": "mouse",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "list" ],
                                    "patching_rect": [ 30.0, 84.0, 80.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "unpack",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "float", "float" ],
                                    "patching_rect": [ 30.0, 140.0, 90.0, 22.0 ],
                                    "text": "unpack f f"
                                }
                            },
                            {
                                "box": {
                                    "id": "x",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "float" ],
                                    "patching_rect": [ 30.0, 196.0, 80.0, 22.0 ],
                                    "text": "/ 520."
                                }
                            },
                            {
                                "box": {
                                    "id": "y",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 155.0, 196.0, 160.0, 22.0 ],
                                    "text": "expr 1. - $f1 / 520."
                                }
                            },
                            {
                                "box": {
                                    "id": "xy",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 252.0, 80.0, 22.0 ],
                                    "text": "pack f f"
                                }
                            },
                            {
                                "box": {
                                    "id": "send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 30.0, 308.0, 167.0, 22.0 ],
                                    "text": "s vbs432-position"
                                }
                            },
                            {
                                "box": {
                                    "id": "cursor",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 475.0, 84.0, 167.0, 22.0 ],
                                    "text": "r vbs432-position"
                                }
                            },
                            {
                                "box": {
                                    "id": "coords",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "float", "float" ],
                                    "patching_rect": [ 475.0, 140.0, 90.0, 22.0 ],
                                    "text": "unpack f f"
                                }
                            },
                            {
                                "box": {
                                    "id": "pak",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 370.0, 308.0, 153.0, 22.0 ],
                                    "text": "pack 0.5 0.5 0.2025"
                                }
                            },
                            {
                                "box": {
                                    "id": "radius",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 650.0, 84.0, 132.0, 22.0 ],
                                    "text": "r vbs432-map"
                                }
                            },
                            {
                                "box": {
                                    "id": "route",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 650.0, 140.0, 104.0, 22.0 ],
                                    "text": "route radius"
                                }
                            },
                            {
                                "box": {
                                    "id": "load",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 260.0, 252.0, 80.0, 22.0 ],
                                    "text": "loadbang"
                                }
                            },
                            {
                                "box": {
                                    "id": "parts",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "float", "float", "float" ],
                                    "patching_rect": [ 370.0, 420.0, 104.0, 22.0 ],
                                    "text": "unpack f f f"
                                }
                            },
                            {
                                "box": {
                                    "id": "order",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 8,
                                    "outlettype": [ "float", "float", "float", "float", "float", "float", "float", "float" ],
                                    "patching_rect": [ 30.0, 476.0, 139.0, 22.0 ],
                                    "text": "t f f f f f f f f"
                                }
                            },
                            {
                                "box": {
                                    "id": "bound0",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 532.0, 153.0, 22.0 ],
                                    "text": "expr ($f1-$f3)*520."
                                }
                            },
                            {
                                "box": {
                                    "id": "bound1",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 228.0, 532.0, 174.0, 22.0 ],
                                    "text": "expr (1.-$f2-$f3)*520."
                                }
                            },
                            {
                                "box": {
                                    "id": "bound2",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 447.0, 532.0, 153.0, 22.0 ],
                                    "text": "expr ($f1+$f3)*520."
                                }
                            },
                            {
                                "box": {
                                    "id": "bound3",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 645.0, 532.0, 174.0, 22.0 ],
                                    "text": "expr (1.-$f2+$f3)*520."
                                }
                            },
                            {
                                "box": {
                                    "id": "bounds",
                                    "maxclass": "newobj",
                                    "numinlets": 8,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 588.0, 160.0, 22.0 ],
                                    "text": "pack i i i i i i i i"
                                }
                            },
                            {
                                "box": {
                                    "id": "draw",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 644.0, 993.0, 22.0 ],
                                    "text": "bgtransparent 0, brgb 255 255 255, clear, paintoval $1 $2 $3 $4 235 235 235, paintoval $5 $6 $7 $8 0 0 0, frgb 0 0 0, framerect 0 0 519 519"
                                }
                            },
                            {
                                "box": {
                                    "comment": "",
                                    "id": "out",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 30.0, 700.0, 80.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "radius-order",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "bang", "float" ],
                                    "patching_rect": [ 650.0, 196.0, 80.0, 22.0 ],
                                    "text": "t b f"
                                }
                            },
                            {
                                "box": {
                                    "id": "held-x",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "float" ],
                                    "patching_rect": [ 345.0, 252.0, 80.0, 22.0 ],
                                    "text": "f 0.5"
                                }
                            },
                            {
                                "box": {
                                    "id": "display-limit",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 370.0, 364.0, 80.0, 22.0 ],
                                    "text": "qlim 20"
                                }
                            },
                            {
                                "box": {
                                    "id": "bound4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 864.0, 532.0, 132.0, 22.0 ],
                                    "text": "expr $f1*520.-3."
                                }
                            },
                            {
                                "box": {
                                    "id": "bound5",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1041.0, 532.0, 167.0, 22.0 ],
                                    "text": "expr (1.-$f2)*520.-3."
                                }
                            },
                            {
                                "box": {
                                    "id": "bound6",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1253.0, 532.0, 132.0, 22.0 ],
                                    "text": "expr $f1*520.+3."
                                }
                            },
                            {
                                "box": {
                                    "id": "bound7",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1430.0, 532.0, 167.0, 22.0 ],
                                    "text": "expr (1.-$f2)*520.+3."
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "bounds", 0 ],
                                    "source": [ "bound0", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bounds", 1 ],
                                    "source": [ "bound1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bounds", 2 ],
                                    "source": [ "bound2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bounds", 3 ],
                                    "source": [ "bound3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bounds", 4 ],
                                    "source": [ "bound4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bounds", 5 ],
                                    "source": [ "bound5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bounds", 6 ],
                                    "source": [ "bound6", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bounds", 7 ],
                                    "source": [ "bound7", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "draw", 0 ],
                                    "source": [ "bounds", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "held-x", 0 ],
                                    "source": [ "coords", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "pak", 1 ],
                                    "source": [ "coords", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "coords", 0 ],
                                    "source": [ "cursor", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "parts", 0 ],
                                    "source": [ "display-limit", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "out", 0 ],
                                    "source": [ "draw", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "pak", 0 ],
                                    "source": [ "held-x", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "pak", 0 ],
                                    "source": [ "load", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "unpack", 0 ],
                                    "source": [ "mouse", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bound0", 0 ],
                                    "source": [ "order", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bound1", 0 ],
                                    "source": [ "order", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bound2", 0 ],
                                    "source": [ "order", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bound3", 0 ],
                                    "source": [ "order", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bound4", 0 ],
                                    "source": [ "order", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bound5", 0 ],
                                    "source": [ "order", 5 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bound6", 0 ],
                                    "source": [ "order", 6 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bound7", 0 ],
                                    "source": [ "order", 7 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "display-limit", 0 ],
                                    "source": [ "pak", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bound0", 2 ],
                                    "order": 3,
                                    "source": [ "parts", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bound0", 1 ],
                                    "order": 5,
                                    "source": [ "parts", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bound1", 2 ],
                                    "order": 2,
                                    "source": [ "parts", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bound1", 1 ],
                                    "order": 4,
                                    "source": [ "parts", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bound2", 2 ],
                                    "order": 1,
                                    "source": [ "parts", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bound2", 1 ],
                                    "order": 3,
                                    "source": [ "parts", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bound3", 2 ],
                                    "order": 0,
                                    "source": [ "parts", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bound3", 1 ],
                                    "order": 2,
                                    "source": [ "parts", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bound5", 1 ],
                                    "order": 1,
                                    "source": [ "parts", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bound7", 1 ],
                                    "order": 0,
                                    "source": [ "parts", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "order", 0 ],
                                    "source": [ "parts", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "route", 0 ],
                                    "source": [ "radius", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "held-x", 0 ],
                                    "source": [ "radius-order", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "pak", 2 ],
                                    "source": [ "radius-order", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "radius-order", 0 ],
                                    "source": [ "route", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "x", 0 ],
                                    "source": [ "unpack", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "y", 0 ],
                                    "source": [ "unpack", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "xy", 0 ],
                                    "source": [ "x", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "send", 0 ],
                                    "source": [ "xy", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "xy", 1 ],
                                    "source": [ "y", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 790.0, 1842.0, 158.42697894573212, 23.0 ],
                    "text": "p native-radius-display"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "hold-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1170.0, 1758.0, 345.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 20.0, 652.0, 170.0, 21.0 ],
                    "text": "MAP HOLD (s)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "hold",
                    "maxclass": "flonum",
                    "maximum": 20.0,
                    "minimum": 0.0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1170.0, 1842.0, 100.0, 23.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 210.0, 648.0, 65.0, 23.0 ]
                }
            },
            {
                "box": {
                    "id": "hold-init",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1170.0, 1790.0, 150.0, 23.0 ],
                    "text": "loadmess 8"
                }
            },
            {
                "box": {
                    "id": "hold-pre",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1170.0, 1894.0, 180.0, 23.0 ],
                    "text": "prepend hold"
                }
            },
            {
                "box": {
                    "id": "hold-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1170.0, 1946.0, 230.0, 23.0 ],
                    "text": "s vbs432-commands"
                }
            },
            {
                "box": {
                    "id": "module-blend",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 5,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 80.0, 80.0, 600.0, 320.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "in",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 60.0, 260.0, 22.0 ],
                                    "text": "r vbs432-blend"
                                }
                            },
                            {
                                "box": {
                                    "id": "clip",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 120.0, 260.0, 22.0 ],
                                    "text": "clip 0. 1."
                                }
                            },
                            {
                                "box": {
                                    "id": "out",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 30.0, 180.0, 260.0, 22.0 ],
                                    "text": "s vbs432-neural-mix"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "out", 0 ],
                                    "source": [ "clip", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "clip", 0 ],
                                    "source": [ "in", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 790.0, 205.0, 330.0, 23.0 ],
                    "text": "p neural-blend"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "reverb-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 2188.0, 345.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 825.0, 388.0, 225.0, 21.0 ],
                    "text": "REVERB"
                }
            },
            {
                "box": {
                    "id": "reverb",
                    "maxclass": "slider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 30.0, 2272.0, 320.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 825.0, 413.0, 225.0, 22.0 ],
                    "size": 1001.0
                }
            },
            {
                "box": {
                    "id": "reverb-init",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 30.0, 2220.0, 200.0, 23.0 ],
                    "text": "loadmess 200"
                }
            },
            {
                "box": {
                    "id": "reverb-scale",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 30.0, 2324.0, 200.0, 23.0 ],
                    "text": "/ 1000."
                }
            },
            {
                "box": {
                    "id": "reverb-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 2376.0, 250.0, 23.0 ],
                    "text": "s vbs432-reverb"
                }
            },
            {
                "box": {
                    "background": 1,
                    "id": "radius-overlay",
                    "local": 0,
                    "maxclass": "lcd",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "list", "list", "int", "" ],
                    "patching_rect": [ 790.0, 1894.0, 320.0, 40.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 20.0, 34.0, 520.0, 520.0 ]
                }
            },
            {
                "box": {
                    "id": "mapping-receive-blend",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1345.0, 930.0, 165.0, 23.0 ],
                    "text": "r vbs432-sensor-blend"
                }
            },
            {
                "box": {
                    "id": "mapping-receive-radius",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 585.0, 930.0, 165.0, 23.0 ],
                    "text": "r vbs432-sensor-radius"
                }
            },
            {
                "box": {
                    "id": "switch-monitor-receive",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1170.0, 1360.0, 230.0, 23.0 ],
                    "text": "r vbs432-hardware-monitor-press"
                }
            },
            {
                "box": {
                    "id": "switch-samples-receive",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1170.0, 3960.0, 290.0, 23.0 ],
                    "text": "r vbs432-hardware-samples-press"
                }
            },
            {
                "box": {
                    "id": "vbs432-sensor-mappings",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 5,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 34.0, 70.0, 1402.0, 852.0 ],
                        "default_fontsize": 14.0,
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 700.0, 860.0, 307.95454251766205, 22.0 ],
                                    "text": "<---------------------- MAP ---------------------->"
                                }
                            },
                            {
                                "box": {
                                    "id": "softpot-port",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 263.38028514385223, 92.9577476978302, 95.0, 24.0 ],
                                    "text": "port f"
                                }
                            },
                            {
                                "box": {
                                    "id": "softpot-open",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 374.6478922367096, 92.9577476978302, 70.0, 24.0 ],
                                    "text": "open"
                                }
                            },
                            {
                                "box": {
                                    "id": "softpot-print",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 459.1549355983734, 92.9577476978302, 70.0, 24.0 ],
                                    "text": "print"
                                }
                            },
                            {
                                "box": {
                                    "id": "softpot-serial",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "int", "" ],
                                    "patching_rect": [ 263.29113578796387, 179.7468330860138, 285.0, 24.0 ],
                                    "text": "serial f 115200 @autoopen 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "softpot-start",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 561.1760643720627, 92.9577476978302, 110.0, 24.0 ],
                                    "text": "loadmess 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "softpot-metro",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 561.1760643720627, 131.64556789398193, 210.0, 24.0 ],
                                    "text": "metro 10 @autostart 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "softpot-trigger",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "int", "bang" ],
                                    "patching_rect": [ 25.0, 529.4872463941574, 75.0, 24.0 ],
                                    "text": "t i b"
                                }
                            },
                            {
                                "box": {
                                    "id": "softpot-count",
                                    "maxclass": "newobj",
                                    "numinlets": 5,
                                    "numoutlets": 4,
                                    "outlettype": [ "int", "", "", "int" ],
                                    "patching_rect": [ 81.0, 587.1795613765717, 60.227272152900696, 24.0 ],
                                    "text": "counter"
                                }
                            },
                            {
                                "box": {
                                    "id": "softpot-count-view",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 81.0, 633.333413362503, 60.227272152900696, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "softpot-raw",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 25.0, 735.897528886795, 95.0, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "softpot-filter",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 2,
                                    "outlettype": [ "int", "int" ],
                                    "patching_rect": [ 25.0, 785.8975352048874, 120.0, 24.0 ],
                                    "text": "split 3 255"
                                }
                            },
                            {
                                "box": {
                                    "id": "softpot-map",
                                    "maxclass": "newobj",
                                    "numinlets": 6,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 25.0, 829.4872843027115, 132.9545441865921, 24.0 ],
                                    "text": "scale 3 255 0 1000"
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-newline",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "bang", "" ],
                                    "patching_rect": [ 263.29113578796387, 216.45569336414337, 75.0, 24.0 ],
                                    "text": "sel 10"
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-group",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 263.29113578796387, 260.75949025154114, 130.0, 24.0 ],
                                    "text": "zl group 128"
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-itoa",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 263.29113578796387, 298.7341732978821, 60.0, 24.0 ],
                                    "text": "itoa"
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-fromsymbol",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 263.29113578796387, 337.9746791124344, 120.0, 24.0 ],
                                    "text": "fromsymbol"
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-route",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 3,
                                    "outlettype": [ "", "", "" ],
                                    "patching_rect": [ 263.29113578796387, 382.27847599983215, 115.0, 24.0 ],
                                    "text": "route S B"
                                }
                            },
                            {
                                "box": {
                                    "id": "switch-select",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 3,
                                    "outlettype": [ "bang", "bang", "" ],
                                    "patching_rect": [ 935.0, 409.0, 95.0, 24.0 ],
                                    "text": "sel 2 3"
                                }
                            },
                            {
                                "box": {
                                    "id": "switch-monitor-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 935.0, 459.0, 233.0, 24.0 ],
                                    "text": "s vbs432-hardware-monitor-press"
                                }
                            },
                            {
                                "box": {
                                    "id": "switch-samples-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1190.0, 459.0, 260.0, 24.0 ],
                                    "text": "s vbs432-hardware-samples-press"
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-unpack",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 8,
                                    "outlettype": [ "int", "int", "int", "int", "int", "int", "int", "int" ],
                                    "patching_rect": [ 263.0, 455.0, 210.0, 24.0 ],
                                    "text": "unpack i i i i i i i i"
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-x-valid",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 2,
                                    "outlettype": [ "int", "int" ],
                                    "patching_rect": [ 700.0, 600.0, 120.0, 24.0 ],
                                    "text": "split 0 4095"
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-y-valid",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 2,
                                    "outlettype": [ "int", "int" ],
                                    "patching_rect": [ 860.0, 600.0, 120.0, 24.0 ],
                                    "text": "split 0 4095"
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-x-scale",
                                    "maxclass": "newobj",
                                    "numinlets": 6,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 700.0, 650.0, 140.0, 24.0 ],
                                    "text": "scale 0 4095 0. 1."
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-y-scale",
                                    "maxclass": "newobj",
                                    "numinlets": 6,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 860.0, 650.0, 140.0, 24.0 ],
                                    "text": "scale 0 4095 1. 0."
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-xy",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 700.0, 700.0, 125.0, 24.0 ],
                                    "text": "pack 0.5 0.5"
                                }
                            },
                            {
                                "box": {
                                    "annotation": "Swap axes after scaling to rotate the touchscreen mapping 90 degrees clockwise.",
                                    "id": "touch-xy-rotate",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 700.0, 750.0, 56.0, 24.0 ],
                                    "text": "$2 $1"
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-position",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 700.0, 800.0, 230.0, 24.0 ],
                                    "text": "s vbs432-position"
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-found",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 255.0, 562.0, 42.0, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-pressed",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 317.0, 562.0, 42.0, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-x",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 379.0, 562.0, 50.0, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-y",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 441.0, 562.0, 48.0, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-z1",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 503.0, 562.0, 47.0, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-z2",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 565.0, 562.0, 47.0, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "radius-softpot-raw",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 149.99999463558197, 574.605641245842, 44.18604493141174, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "radius-softpot-filter",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 2,
                                    "outlettype": [ "int", "int" ],
                                    "patching_rect": [ 148.8372039794922, 624.6056394577026, 90.69767117500305, 24.0 ],
                                    "text": "split 3 255"
                                }
                            },
                            {
                                "box": {
                                    "id": "radius-softpot-map",
                                    "maxclass": "newobj",
                                    "numinlets": 6,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 148.8372039794922, 671.117265701294, 127.27272605895996, 24.0 ],
                                    "text": "scale 3 255 0 1000"
                                }
                            },
                            {
                                "box": {
                                    "id": "mapping-send-blend",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 25.0, 869.3181735277176, 109.09090805053711, 24.0 ],
                                    "text": "s vbs432-sensor-blend"
                                }
                            },
                            {
                                "box": {
                                    "id": "mapping-send-radius",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 148.8372039794922, 719.9544732570648, 112.4999989271164, 24.0 ],
                                    "text": "s vbs432-sensor-radius"
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-pressure-valid",
                                    "maxclass": "newobj",
                                    "numinlets": 4,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1040.0, 620.0, 595.0, 24.0 ],
                                    "text": "if $i1 == 1 && $i2 > 0 && $i2 < 4095 && $i3 > 0 && $i4 >= $i3 && $i4 < 4095 then $i2 $i3 $i4"
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-pressure-map",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1040.0, 670.0, 350.0, 24.0 ],
                                    "text": "expr 1000. / (1. + $f1 * ($f3 / $f2 - 1.) / 1024.)"
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-pressure-smooth",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "float" ],
                                    "patching_rect": [ 1040.0, 752.0, 82.0, 24.0 ],
                                    "text": "slide 3 3"
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-pressure-calibrate",
                                    "maxclass": "newobj",
                                    "numinlets": 5,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1040.0, 802.0, 170.0, 24.0 ],
                                    "text": "zmap 115. 255. 0. 1000."
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-pressure-release",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "bang", "bang" ],
                                    "patching_rect": [ 1660.0, 567.0, 72.0, 24.0 ],
                                    "text": "togedge"
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-pressure-reset",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1660.0, 670.0, 72.0, 24.0 ],
                                    "text": "reset, 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "touch-pressure-send",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1040.0, 852.0, 150.0, 24.0 ],
                                    "text": "s vbs432-sensor-pressure"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "radius-softpot-map", 0 ],
                                    "source": [ "radius-softpot-filter", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "mapping-send-radius", 0 ],
                                    "source": [ "radius-softpot-map", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "radius-softpot-filter", 0 ],
                                    "source": [ "radius-softpot-raw", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "softpot-count-view", 0 ],
                                    "source": [ "softpot-count", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "softpot-map", 0 ],
                                    "source": [ "softpot-filter", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "mapping-send-blend", 0 ],
                                    "source": [ "softpot-map", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "softpot-serial", 0 ],
                                    "source": [ "softpot-metro", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "softpot-serial", 0 ],
                                    "source": [ "softpot-open", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "softpot-serial", 0 ],
                                    "source": [ "softpot-port", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "softpot-serial", 0 ],
                                    "source": [ "softpot-print", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "softpot-filter", 0 ],
                                    "source": [ "softpot-raw", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-newline", 0 ],
                                    "source": [ "softpot-serial", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "softpot-metro", 0 ],
                                    "source": [ "softpot-start", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "softpot-count", 0 ],
                                    "source": [ "softpot-trigger", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "softpot-raw", 0 ],
                                    "source": [ "softpot-trigger", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "switch-monitor-send", 0 ],
                                    "source": [ "switch-select", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "switch-samples-send", 0 ],
                                    "source": [ "switch-select", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-route", 0 ],
                                    "source": [ "touch-fromsymbol", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-itoa", 0 ],
                                    "source": [ "touch-group", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-fromsymbol", 0 ],
                                    "source": [ "touch-itoa", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-group", 0 ],
                                    "source": [ "touch-newline", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-group", 0 ],
                                    "source": [ "touch-newline", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-pressure-send", 0 ],
                                    "source": [ "touch-pressure-calibrate", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-pressure-smooth", 0 ],
                                    "source": [ "touch-pressure-map", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-pressure-reset", 0 ],
                                    "source": [ "touch-pressure-release", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-pressure-smooth", 0 ],
                                    "source": [ "touch-pressure-reset", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-pressure-calibrate", 0 ],
                                    "source": [ "touch-pressure-smooth", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-pressure-map", 0 ],
                                    "source": [ "touch-pressure-valid", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "switch-select", 0 ],
                                    "source": [ "touch-route", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-unpack", 0 ],
                                    "source": [ "touch-route", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "radius-softpot-raw", 0 ],
                                    "source": [ "touch-unpack", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "softpot-trigger", 0 ],
                                    "source": [ "touch-unpack", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-found", 0 ],
                                    "source": [ "touch-unpack", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-pressed", 0 ],
                                    "order": 2,
                                    "source": [ "touch-unpack", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-pressure-release", 0 ],
                                    "order": 0,
                                    "source": [ "touch-unpack", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-pressure-valid", 3 ],
                                    "order": 0,
                                    "source": [ "touch-unpack", 7 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-pressure-valid", 2 ],
                                    "order": 0,
                                    "source": [ "touch-unpack", 6 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-pressure-valid", 1 ],
                                    "order": 0,
                                    "source": [ "touch-unpack", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-pressure-valid", 0 ],
                                    "order": 1,
                                    "source": [ "touch-unpack", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-x", 0 ],
                                    "order": 2,
                                    "source": [ "touch-unpack", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-x-valid", 0 ],
                                    "order": 1,
                                    "source": [ "touch-unpack", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-y", 0 ],
                                    "order": 1,
                                    "source": [ "touch-unpack", 5 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-y-valid", 0 ],
                                    "order": 0,
                                    "source": [ "touch-unpack", 5 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-z1", 0 ],
                                    "order": 1,
                                    "source": [ "touch-unpack", 6 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-z2", 0 ],
                                    "order": 1,
                                    "source": [ "touch-unpack", 7 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-xy", 0 ],
                                    "source": [ "touch-x-scale", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-x-scale", 0 ],
                                    "source": [ "touch-x-valid", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-xy-rotate", 0 ],
                                    "source": [ "touch-xy", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-position", 0 ],
                                    "source": [ "touch-xy-rotate", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-xy", 1 ],
                                    "source": [ "touch-y-scale", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "touch-y-scale", 0 ],
                                    "source": [ "touch-y-valid", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 1170.0, 205.0, 330.0, 23.0 ],
                    "saved_object_attributes": {
                        "fontsize": 14.0
                    },
                    "text": "p vbs432-sensor-mappings"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "repeat-gap-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 410.0, 2188.0, 345.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 589.0, 230.0, 21.0 ],
                    "text": "FREE REPEAT GAP (ms)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "repeat-gap",
                    "maxclass": "flonum",
                    "maximum": 1000.0,
                    "minimum": 0.0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 410.0, 2272.0, 120.0, 23.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 825.0, 585.0, 90.0, 23.0 ]
                }
            },
            {
                "box": {
                    "id": "repeat-gap-init",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 2220.0, 150.0, 23.0 ],
                    "text": "loadmess 50."
                }
            },
            {
                "box": {
                    "id": "repeat-gap-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 410.0, 2324.0, 260.0, 23.0 ],
                    "text": "s vbs432-repeat-gap-ms"
                }
            },
            {
                "box": {
                    "id": "clock-engine",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 5,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 28.0, 65.0, 1360.0, 745.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "mode",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 24.0, 24.0, 200.0, 22.0 ],
                                    "text": "r vbs432-clock-mode"
                                }
                            },
                            {
                                "box": {
                                    "id": "mode-order",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "int", "int", "int", "bang" ],
                                    "patching_rect": [ 24.0, 74.0, 409.0, 22.0 ],
                                    "text": "t i i i b"
                                }
                            },
                            {
                                "box": {
                                    "id": "local",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 24.0, 124.0, 65.0, 22.0 ],
                                    "text": "== 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "external",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 154.0, 124.0, 65.0, 22.0 ],
                                    "text": "== 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "sync",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 284.0, 124.0, 65.0, 22.0 ],
                                    "text": "> 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "bpm",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 124.0, 210.0, 142.0, 22.0 ],
                                    "text": "r vbs432-bpm"
                                }
                            },
                            {
                                "box": {
                                    "id": "bpm-limit",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 124.0, 244.0, 142.0, 22.0 ],
                                    "text": "clip 30. 300."
                                }
                            },
                            {
                                "box": {
                                    "id": "period",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 124.0, 278.0, 150.0, 22.0 ],
                                    "text": "expr 60000. / ($f1 * 48.)"
                                }
                            },
                            {
                                "box": {
                                    "id": "metro",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 24.0, 320.0, 119.0, 22.0 ],
                                    "text": "metro 10.416667"
                                }
                            },
                            {
                                "box": {
                                    "id": "midi-port",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 580.0, 24.0, 188.0, 22.0 ],
                                    "text": "r vbs432-midi-port"
                                }
                            },
                            {
                                "box": {
                                    "id": "midi",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 580.0, 74.0, 188.0, 22.0 ],
                                    "text": "rtin \"to Max 1\""
                                }
                            },
                            {
                                "box": {
                                    "id": "bytes",
                                    "maxclass": "newobj",
                                    "numinlets": 5,
                                    "numoutlets": 5,
                                    "outlettype": [ "bang", "bang", "bang", "bang", "" ],
                                    "patching_rect": [ 520.0, 212.0, 359.0, 22.0 ],
                                    "text": "sel 248 250 251 252"
                                }
                            },
                            {
                                "box": {
                                    "id": "ext-gate",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 460.0, 252.0, 79.0, 22.0 ],
                                    "text": "gate 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "counter",
                                    "maxclass": "newobj",
                                    "numinlets": 5,
                                    "numoutlets": 4,
                                    "outlettype": [ "int", "", "", "int" ],
                                    "patching_rect": [ 460.0, 544.0, 108.0, 22.0 ],
                                    "text": "counter 0 47"
                                }
                            },
                            {
                                "box": {
                                    "id": "reset",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 372.0, 410.0, 60.0, 22.0 ],
                                    "text": "set 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "commands",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1005.0, 24.0, 203.0, 22.0 ],
                                    "text": "r vbs432-commands"
                                }
                            },
                            {
                                "box": {
                                    "id": "pressure",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 1005.0, 74.0, 155.0, 22.0 ],
                                    "text": "route pressure"
                                }
                            },
                            {
                                "box": {
                                    "id": "division",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1005.0, 124.0, 335.0, 45.0 ],
                                    "text": "expr pow(2.\\, min(4\\, int(max(0.\\, min(1.\\, $f1)) * 5.)))"
                                }
                            },
                            {
                                "box": {
                                    "id": "div-change",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "", "int", "int" ],
                                    "patching_rect": [ 1005.0, 174.0, 98.0, 22.0 ],
                                    "text": "change"
                                }
                            },
                            {
                                "box": {
                                    "id": "div-order",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "float", "float" ],
                                    "patching_rect": [ 1005.0, 224.0, 219.0, 22.0 ],
                                    "text": "t f f"
                                }
                            },
                            {
                                "box": {
                                    "id": "ticks-per",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1205.0, 274.0, 130.0, 22.0 ],
                                    "text": "expr int(48. / $f1)"
                                }
                            },
                            {
                                "box": {
                                    "id": "mod",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 460.0, 584.0, 79.0, 22.0 ],
                                    "text": "% 48"
                                }
                            },
                            {
                                "box": {
                                    "id": "on-grid",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "bang", "" ],
                                    "patching_rect": [ 460.0, 626.0, 72.0, 22.0 ],
                                    "text": "sel 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "play",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 81.0, 348.0, 151.0, 22.0 ],
                                    "text": "r vbs432-play-ui"
                                }
                            },
                            {
                                "box": {
                                    "id": "states",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 81.0, 584.0, 222.0, 22.0 ],
                                    "text": "pak 0 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "allow",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 81.0, 626.0, 151.0, 22.0 ],
                                    "text": "expr $i1 && $i2"
                                }
                            },
                            {
                                "box": {
                                    "id": "output",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 284.0, 671.0, 195.0, 22.0 ],
                                    "text": "gate 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "tick",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 284.0, 711.0, 165.0, 22.0 ],
                                    "text": "s vbs432-tick"
                                }
                            },
                            {
                                "box": {
                                    "id": "div-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1005.0, 274.0, 190.0, 22.0 ],
                                    "text": "s vbs432-repeats-per-beat"
                                }
                            },
                            {
                                "box": {
                                    "id": "start-order",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "bang", "bang" ],
                                    "patching_rect": [ 605.0, 252.0, 72.0, 22.0 ],
                                    "text": "t b b"
                                }
                            },
                            {
                                "box": {
                                    "id": "midi-stop",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 932.0, 312.0, 56.0, 22.0 ],
                                    "text": "0"
                                }
                            },
                            {
                                "box": {
                                    "id": "stop-gate",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 878.0, 377.0, 73.0, 22.0 ],
                                    "text": "gate 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "stop-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 878.0, 417.0, 175.0, 22.0 ],
                                    "text": "s vbs432-play-request"
                                }
                            },
                            {
                                "box": {
                                    "id": "run-on",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 605.0, 312.0, 56.0, 22.0 ],
                                    "text": "1"
                                }
                            },
                            {
                                "box": {
                                    "id": "run-gate",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 460.0, 467.0, 79.0, 22.0 ],
                                    "text": "gate 1 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "run-off",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 775.0, 312.0, 56.0, 22.0 ],
                                    "text": "0"
                                }
                            },
                            {
                                "box": {
                                    "id": "status",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 717.0, 547.0, 195.0, 22.0 ],
                                    "text": "s vbs432-midi-clock-pulse"
                                }
                            },
                            {
                                "box": {
                                    "id": "midi-mode-gate",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 520.0, 168.0, 79.0, 22.0 ],
                                    "text": "gate 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "clock-watch-order",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "bang", "bang" ],
                                    "patching_rect": [ 308.0, 294.0, 69.0, 22.0 ],
                                    "text": "t b b"
                                }
                            },
                            {
                                "box": {
                                    "id": "clock-watch-cancel",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 358.0, 330.0, 48.0, 22.0 ],
                                    "text": "stop"
                                }
                            },
                            {
                                "box": {
                                    "id": "clock-watch",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 308.0, 368.0, 78.0, 22.0 ],
                                    "text": "delay 250"
                                }
                            },
                            {
                                "box": {
                                    "id": "clock-light-count",
                                    "maxclass": "newobj",
                                    "numinlets": 5,
                                    "numoutlets": 4,
                                    "outlettype": [ "int", "", "", "int" ],
                                    "patching_rect": [ 717.0, 474.0, 125.0, 22.0 ],
                                    "text": "counter 0 23"
                                }
                            },
                            {
                                "box": {
                                    "id": "clock-light-beat",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "bang", "" ],
                                    "patching_rect": [ 717.0, 512.0, 89.0, 22.0 ],
                                    "text": "sel 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "manual-resume",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "bang", "" ],
                                    "patching_rect": [ 174.0, 391.0, 73.0, 22.0 ],
                                    "text": "sel 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "manual-run",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 174.0, 426.0, 53.0, 22.0 ],
                                    "text": "1"
                                }
                            },
                            {
                                "box": {
                                    "id": "half-ticks",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "bang", "" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 5,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 80.0, 1200.0, 610.0 ],
                                        "default_fontsize": 13.0,
                                        "boxes": [
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "in",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 80.0, 30.0, 22.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "reset-in",
                                                    "index": 2,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 880.0, 80.0, 30.0, 22.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "order",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 5,
                                                    "outlettype": [ "bang", "bang", "bang", "bang", "bang" ],
                                                    "patching_rect": [ 25.0, 140.0, 740.0, 22.0 ],
                                                    "text": "t b b b b b"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "cancel",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 205.0, 100.0, 22.0 ],
                                                    "text": "stop"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "timer",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "float", "" ],
                                                    "patching_rect": [ 210.0, 205.0, 170.0, 22.0 ],
                                                    "text": "timer"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "valid",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "float", "float" ],
                                                    "patching_rect": [ 210.0, 260.0, 180.0, 22.0 ],
                                                    "text": "split 1. 250."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "half",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "float" ],
                                                    "patching_rect": [ 210.0, 315.0, 180.0, 22.0 ],
                                                    "text": "* 0.5"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "phase",
                                                    "maxclass": "newobj",
                                                    "numinlets": 5,
                                                    "numoutlets": 4,
                                                    "outlettype": [ "int", "", "", "int" ],
                                                    "patching_rect": [ 510.0, 205.0, 200.0, 22.0 ],
                                                    "text": "counter 0 23"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "double",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 510.0, 260.0, 200.0, 22.0 ],
                                                    "text": "* 2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "set",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 510.0, 315.0, 200.0, 22.0 ],
                                                    "text": "prepend set"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "anchor",
                                                    "index": 2,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 510.0, 505.0, 30.0, 22.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "emit",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "bang", "bang" ],
                                                    "patching_rect": [ 25.0, 370.0, 210.0, 22.0 ],
                                                    "text": "t b b"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "delay",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "bang" ],
                                                    "patching_rect": [ 210.0, 425.0, 230.0, 22.0 ],
                                                    "text": "delay 10.416667"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "out",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 505.0, 30.0, 22.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "reset-order",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "bang", "bang", "bang" ],
                                                    "patching_rect": [ 880.0, 140.0, 210.0, 22.0 ],
                                                    "text": "t b b b"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "reset-phase",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 880.0, 205.0, 100.0, 22.0 ],
                                                    "text": "set 0"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "delay", 0 ],
                                                    "source": [ "cancel", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "out", 0 ],
                                                    "source": [ "delay", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "set", 0 ],
                                                    "source": [ "double", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "delay", 0 ],
                                                    "source": [ "emit", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "out", 0 ],
                                                    "source": [ "emit", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "delay", 1 ],
                                                    "source": [ "half", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "order", 0 ],
                                                    "source": [ "in", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "cancel", 0 ],
                                                    "source": [ "order", 4 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "emit", 0 ],
                                                    "source": [ "order", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "phase", 0 ],
                                                    "source": [ "order", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "timer", 1 ],
                                                    "source": [ "order", 3 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "timer", 0 ],
                                                    "source": [ "order", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "double", 0 ],
                                                    "source": [ "phase", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "reset-order", 0 ],
                                                    "source": [ "reset-in", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "cancel", 0 ],
                                                    "source": [ "reset-order", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "reset-phase", 0 ],
                                                    "source": [ "reset-order", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "timer", 0 ],
                                                    "source": [ "reset-order", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "phase", 0 ],
                                                    "source": [ "reset-phase", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "anchor", 0 ],
                                                    "source": [ "set", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "valid", 0 ],
                                                    "source": [ "timer", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "half", 0 ],
                                                    "source": [ "valid", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 460.0, 504.0, 139.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "fontsize": 13.0
                                    },
                                    "text": "p midi-half-ticks"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "output", 0 ],
                                    "source": [ "allow", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bpm-limit", 0 ],
                                    "source": [ "bpm", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "period", 0 ],
                                    "source": [ "bpm-limit", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ext-gate", 1 ],
                                    "source": [ "bytes", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "midi-stop", 0 ],
                                    "order": 0,
                                    "source": [ "bytes", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "reset", 0 ],
                                    "midpoints": [ 784.5, 242.0, 440.0, 242.0, 440.0, 399.0, 381.5, 399.0 ],
                                    "order": 2,
                                    "source": [ "bytes", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "run-off", 0 ],
                                    "order": 1,
                                    "source": [ "bytes", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "run-on", 0 ],
                                    "midpoints": [ 699.5, 303.0, 614.5, 303.0 ],
                                    "source": [ "bytes", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "start-order", 0 ],
                                    "source": [ "bytes", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "status", 0 ],
                                    "source": [ "clock-light-beat", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "clock-light-beat", 0 ],
                                    "source": [ "clock-light-count", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "reset", 0 ],
                                    "source": [ "clock-watch", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "clock-watch", 0 ],
                                    "source": [ "clock-watch-cancel", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "clock-watch", 0 ],
                                    "source": [ "clock-watch-order", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "clock-watch-cancel", 0 ],
                                    "source": [ "clock-watch-order", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "pressure", 0 ],
                                    "source": [ "commands", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "mod", 0 ],
                                    "source": [ "counter", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "div-order", 0 ],
                                    "source": [ "div-change", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "div-send", 0 ],
                                    "source": [ "div-order", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ticks-per", 0 ],
                                    "source": [ "div-order", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "div-change", 0 ],
                                    "source": [ "division", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "clock-light-count", 0 ],
                                    "order": 0,
                                    "source": [ "ext-gate", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "clock-watch-order", 0 ],
                                    "order": 2,
                                    "source": [ "ext-gate", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "run-gate", 1 ],
                                    "order": 1,
                                    "source": [ "ext-gate", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ext-gate", 0 ],
                                    "order": 2,
                                    "source": [ "external", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "midi-mode-gate", 0 ],
                                    "order": 1,
                                    "source": [ "external", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "stop-gate", 0 ],
                                    "midpoints": [ 163.5, 199.0, 887.5, 199.0 ],
                                    "order": 0,
                                    "source": [ "external", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "counter", 0 ],
                                    "source": [ "half-ticks", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "counter", 0 ],
                                    "source": [ "half-ticks", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "metro", 0 ],
                                    "source": [ "local", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "manual-run", 0 ],
                                    "source": [ "manual-resume", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "run-gate", 0 ],
                                    "source": [ "manual-run", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "counter", 0 ],
                                    "midpoints": [ 33.5, 535.0, 469.5, 535.0 ],
                                    "source": [ "metro", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "midi-mode-gate", 1 ],
                                    "source": [ "midi", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "bytes", 0 ],
                                    "source": [ "midi-mode-gate", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "midi", 0 ],
                                    "source": [ "midi-port", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "stop-gate", 1 ],
                                    "source": [ "midi-stop", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "on-grid", 0 ],
                                    "source": [ "mod", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "mode-order", 0 ],
                                    "source": [ "mode", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "external", 0 ],
                                    "source": [ "mode-order", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "local", 0 ],
                                    "source": [ "mode-order", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "reset", 0 ],
                                    "midpoints": [ 423.5, 399.0, 381.5, 399.0 ],
                                    "source": [ "mode-order", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "sync", 0 ],
                                    "source": [ "mode-order", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "output", 1 ],
                                    "source": [ "on-grid", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "tick", 0 ],
                                    "source": [ "output", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "metro", 1 ],
                                    "source": [ "period", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "manual-resume", 0 ],
                                    "order": 0,
                                    "source": [ "play", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "states", 0 ],
                                    "order": 1,
                                    "source": [ "play", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "division", 0 ],
                                    "source": [ "pressure", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "clock-light-count", 0 ],
                                    "order": 0,
                                    "source": [ "reset", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "counter", 0 ],
                                    "midpoints": [ 381.5, 535.0, 469.5, 535.0 ],
                                    "order": 2,
                                    "source": [ "reset", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "half-ticks", 1 ],
                                    "midpoints": [ 381.5, 497.0, 589.5, 497.0 ],
                                    "order": 1,
                                    "source": [ "reset", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "half-ticks", 0 ],
                                    "source": [ "run-gate", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "run-gate", 0 ],
                                    "source": [ "run-off", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "run-gate", 0 ],
                                    "order": 1,
                                    "source": [ "run-on", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "stop-gate", 1 ],
                                    "order": 0,
                                    "source": [ "run-on", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "reset", 0 ],
                                    "midpoints": [ 667.5, 292.0, 440.0, 292.0, 440.0, 399.0, 381.5, 399.0 ],
                                    "source": [ "start-order", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "run-on", 0 ],
                                    "source": [ "start-order", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "allow", 0 ],
                                    "source": [ "states", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "stop-send", 0 ],
                                    "source": [ "stop-gate", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "states", 1 ],
                                    "source": [ "sync", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "mod", 1 ],
                                    "midpoints": [ 1214.5, 579.0, 529.5, 579.0 ],
                                    "source": [ "ticks-per", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 30.0, 310.0, 330.0, 23.0 ],
                    "text": "p repeat-clock"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "clock-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 3760.0, 1000.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 520.0, 230.0, 21.0 ],
                    "text": "REPEAT TIMING"
                }
            },
            {
                "box": {
                    "id": "clock-mode",
                    "items": [ "Free", ",", "Typed BPM", ",", "Strudel MIDI clock" ],
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 790.0, 2272.0, 270.0, 23.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 545.0, 230.0, 23.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "bpm-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1170.0, 2188.0, 345.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 825.0, 520.0, 100.0, 21.0 ],
                    "text": "TYPED BPM"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "bpm",
                    "maxclass": "flonum",
                    "maximum": 300.0,
                    "minimum": 30.0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1170.0, 2272.0, 120.0, 23.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 825.0, 545.0, 90.0, 23.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "division-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 2754.0, 320.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 930.0, 547.0, 120.0, 20.0 ],
                    "text": "1 repeats / beat"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "midi-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 3800.0, 1000.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 627.0, 250.0, 21.0 ],
                    "text": "MIDI CLOCK INPUT"
                }
            },
            {
                "box": {
                    "id": "midi-menu",
                    "items": [ "to Max 1", ",", "to Max 2", ",", "Logic Pro Virtual Out", ",", "from Max 1", ",", "from Max 2" ],
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 410.0, 2806.0, 320.0, 23.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 652.0, 270.0, 23.0 ]
                }
            },
            {
                "box": {
                    "id": "midi-refresh",
                    "maxclass": "textbutton",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 585.0, 2650.0, 165.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 865.0, 652.0, 185.0, 25.0 ],
                    "text": "Refresh MIDI ports",
                    "texton": "Refresh MIDI ports"
                }
            },
            {
                "box": {
                    "id": "midi-pulse",
                    "maxclass": "button",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 790.0, 2702.0, 70.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 697.0, 20.0, 20.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "midi-pulse-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 790.0, 2618.0, 345.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 610.0, 697.0, 180.0, 21.0 ],
                    "text": "Incoming clock"
                }
            },
            {
                "box": {
                    "id": "clock-init",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 790.0, 2220.0, 310.0, 23.0 ],
                    "text": "loadmess 0"
                }
            },
            {
                "box": {
                    "id": "clock-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 790.0, 2324.0, 310.0, 23.0 ],
                    "text": "s vbs432-clock-mode"
                }
            },
            {
                "box": {
                    "id": "bpm-init",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1170.0, 2220.0, 310.0, 23.0 ],
                    "text": "loadmess 120."
                }
            },
            {
                "box": {
                    "id": "bpm-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1170.0, 2324.0, 310.0, 23.0 ],
                    "text": "s vbs432-bpm"
                }
            },
            {
                "box": {
                    "id": "division-r",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 30.0, 2650.0, 310.0, 23.0 ],
                    "text": "r vbs432-repeats-per-beat"
                }
            },
            {
                "box": {
                    "id": "division-text",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 30.0, 2702.0, 310.0, 23.0 ],
                    "text": "sprintf set %ld repeats / beat"
                }
            },
            {
                "box": {
                    "id": "midi-init",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 2650.0, 165.0, 23.0 ],
                    "text": "loadmess -1"
                }
            },
            {
                "box": {
                    "id": "midi-refresh-msg",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 2702.0, 310.0, 23.0 ],
                    "text": "-1"
                }
            },
            {
                "box": {
                    "id": "midi-info",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 2754.0, 310.0, 23.0 ],
                    "text": "midiinfo"
                }
            },
            {
                "box": {
                    "id": "midi-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 410.0, 2858.0, 310.0, 23.0 ],
                    "text": "s vbs432-midi-port"
                }
            },
            {
                "box": {
                    "id": "midi-pulse-r",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 790.0, 2650.0, 310.0, 23.0 ],
                    "text": "r vbs432-midi-clock-pulse"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "threshold-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 3900.0, 340.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 295.0, 652.0, 165.0, 21.0 ],
                    "text": "MIC THRESHOLD (dB)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "hint": "Lower/more negative accepts quieter singing. Higher rejects more background noise.",
                    "id": "threshold",
                    "maxclass": "flonum",
                    "maximum": -12.0,
                    "minimum": -80.0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 410.0, 3900.0, 100.0, 23.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 470.0, 648.0, 70.0, 23.0 ]
                }
            },
            {
                "box": {
                    "id": "threshold-init",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 3950.0, 180.0, 23.0 ],
                    "text": "loadmess -45."
                }
            },
            {
                "box": {
                    "id": "threshold-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 4000.0, 260.0, 23.0 ],
                    "text": "prepend inputthreshold"
                }
            },
            {
                "box": {
                    "id": "threshold-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 410.0, 4050.0, 270.0, 23.0 ],
                    "text": "s vbs432-analysis-control"
                }
            },
            {
                "box": {
                    "id": "module-samples",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 5,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 80.0, 80.0, 1450.0, 1160.0 ],
                        "default_fontsize": 13.0,
                        "boxes": [
                            {
                                "box": {
                                    "id": "position",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 25.0, 85.0, 270.0, 22.0 ],
                                    "text": "r vbs432-position"
                                }
                            },
                            {
                                "box": {
                                    "id": "xy",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "float", "float" ],
                                    "patching_rect": [ 25.0, 140.0, 300.0, 22.0 ],
                                    "text": "unpack f f"
                                }
                            },
                            {
                                "box": {
                                    "id": "x",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 25.0, 195.0, 170.0, 22.0 ],
                                    "text": "clip 0. 1."
                                }
                            },
                            {
                                "box": {
                                    "id": "y",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 225.0, 195.0, 170.0, 22.0 ],
                                    "text": "clip 0. 1."
                                }
                            },
                            {
                                "box": {
                                    "id": "held-x",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "float" ],
                                    "patching_rect": [ 25.0, 250.0, 170.0, 22.0 ],
                                    "text": "f 0.5"
                                }
                            },
                            {
                                "box": {
                                    "id": "point",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 25.0, 310.0, 650.0, 22.0 ],
                                    "text": "pack 0.5 0.5 0.2025"
                                }
                            },
                            {
                                "box": {
                                    "id": "map",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 450.0, 85.0, 270.0, 22.0 ],
                                    "text": "r vbs432-map"
                                }
                            },
                            {
                                "box": {
                                    "id": "radius",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 450.0, 140.0, 270.0, 22.0 ],
                                    "text": "route radius"
                                }
                            },
                            {
                                "box": {
                                    "id": "radius-order",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "bang", "float" ],
                                    "patching_rect": [ 450.0, 195.0, 270.0, 22.0 ],
                                    "text": "t b f"
                                }
                            },
                            {
                                "box": {
                                    "id": "limit",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 25.0, 365.0, 170.0, 22.0 ],
                                    "text": "qlim 25"
                                }
                            },
                            {
                                "box": {
                                    "id": "geometry",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 5,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 80.0, 1300.0, 1680.0 ],
                                        "default_fontsize": 13.0,
                                        "boxes": [
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "in",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 65.0, 30.0, 22.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "fan",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 7,
                                                    "outlettype": [ "", "", "", "", "", "", "" ],
                                                    "patching_rect": [ 25.0, 205.0, 1150.0, 22.0 ],
                                                    "text": "t l l l l l l l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "scores",
                                                    "maxclass": "newobj",
                                                    "numinlets": 7,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 655.0, 1050.0, 22.0 ],
                                                    "text": "pack f f f f f f f"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "label0",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 260.0, 180.0, 22.0 ],
                                                    "text": "1: drone-1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "score0",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 220.0, 260.0, 1000.0, 22.0 ],
                                                    "text": "expr 1000. + ((($f2-0.071428571429)*($f2-0.071428571429))-1000.) * (($f2+$f3 >= 0.000000000000) && ($f2-$f3 <= 0.142857142857))"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "label1",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 315.0, 180.0, 22.0 ],
                                                    "text": "2: drone-2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "score1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 220.0, 315.0, 1000.0, 22.0 ],
                                                    "text": "expr 1000. + ((($f2-0.214285714286)*($f2-0.214285714286))-1000.) * (($f2+$f3 >= 0.142857142857) && ($f2-$f3 <= 0.285714285714))"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "label2",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 370.0, 180.0, 22.0 ],
                                                    "text": "3: drone-sweep"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "score2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 220.0, 370.0, 1000.0, 22.0 ],
                                                    "text": "expr 1000. + ((($f2-0.357142857143)*($f2-0.357142857143))-1000.) * (($f2+$f3 >= 0.285714285714) && ($f2-$f3 <= 0.428571428571))"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "label3",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 425.0, 180.0, 22.0 ],
                                                    "text": "4: blip"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "score3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 220.0, 425.0, 1000.0, 22.0 ],
                                                    "text": "expr 1000. + ((($f2-0.785714285714)*($f2-0.785714285714))-1000.) * (($f2+$f3 >= 0.714285714286) && ($f2-$f3 <= 0.857142857143))"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "label4",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 480.0, 180.0, 22.0 ],
                                                    "text": "5: low-blip"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "score4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 220.0, 480.0, 1000.0, 22.0 ],
                                                    "text": "expr 1000. + ((($f2-0.500000000000)*($f2-0.500000000000))-1000.) * (($f2+$f3 >= 0.428571428571) && ($f2-$f3 <= 0.571428571429))"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "label5",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 535.0, 180.0, 22.0 ],
                                                    "text": "6: clicky"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "score5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 220.0, 535.0, 1000.0, 22.0 ],
                                                    "text": "expr 1000. + ((($f2-0.642857142857)*($f2-0.642857142857))-1000.) * (($f2+$f3 >= 0.571428571429) && ($f2-$f3 <= 0.714285714286))"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "label6",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 590.0, 180.0, 22.0 ],
                                                    "text": "7: choir"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "score6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 220.0, 590.0, 1000.0, 22.0 ],
                                                    "text": "expr 1000. + ((($f2-0.928571428571)*($f2-0.928571428571))-1000.) * (($f2+$f3 >= 0.857142857143) && ($f2-$f3 <= 1.000000000000))"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "count-order",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 25.0, 705.0, 1050.0, 22.0 ],
                                                    "text": "t l l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "count",
                                                    "maxclass": "newobj",
                                                    "numinlets": 7,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 755.0, 1050.0, 22.0 ],
                                                    "text": "expr ($f1<999.)+($f2<999.)+($f3<999.)+($f4<999.)+($f5<999.)+($f6<999.)+($f7<999.)"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "weight-fan",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 7,
                                                    "outlettype": [ "", "", "", "", "", "", "" ],
                                                    "patching_rect": [ 25.0, 805.0, 1050.0, 22.0 ],
                                                    "text": "t l l l l l l l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "weights",
                                                    "maxclass": "newobj",
                                                    "numinlets": 7,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 1240.0, 1050.0, 22.0 ],
                                                    "text": "pack f f f f f f f"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "weight0",
                                                    "maxclass": "newobj",
                                                    "numinlets": 9,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 220.0, 855.0, 1000.0, 22.0 ],
                                                    "text": "expr (($f1<999.) && (($i8<=3) || ($i9==0) || ($i9+1==0))) / (0.02+$f1)"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "weight1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 9,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 220.0, 910.0, 1000.0, 22.0 ],
                                                    "text": "expr (($f2<999.) && (($i8<=3) || ($i9==1) || ($i9+1==1))) / (0.02+$f2)"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "weight2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 9,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 220.0, 965.0, 1000.0, 22.0 ],
                                                    "text": "expr (($f3<999.) && (($i8<=3) || ($i9==2) || ($i9+1==2))) / (0.02+$f3)"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "weight3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 9,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 220.0, 1020.0, 1000.0, 22.0 ],
                                                    "text": "expr (($f4<999.) && (($i8<=3) || ($i9==5) || ($i9+1==5))) / (0.02+$f4)"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "weight4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 9,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 220.0, 1075.0, 1000.0, 22.0 ],
                                                    "text": "expr (($f5<999.) && (($i8<=3) || ($i9==3) || ($i9+1==3))) / (0.02+$f5)"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "weight5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 9,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 220.0, 1130.0, 1000.0, 22.0 ],
                                                    "text": "expr (($f6<999.) && (($i8<=3) || ($i9==4) || ($i9+1==4))) / (0.02+$f6)"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "weight6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 9,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 220.0, 1185.0, 1000.0, 22.0 ],
                                                    "text": "expr (($f7<999.) && (($i8<=3) || ($i9==6) || ($i9+1==6))) / (0.02+$f7)"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "norm-order",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 25.0, 1290.0, 1050.0, 22.0 ],
                                                    "text": "t l l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "sum",
                                                    "maxclass": "newobj",
                                                    "numinlets": 7,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 1340.0, 1050.0, 22.0 ],
                                                    "text": "expr max(0.000001\\,$f1+$f2+$f3+$f4+$f5+$f6+$f7)"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "unpack",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 7,
                                                    "outlettype": [ "float", "float", "float", "float", "float", "float", "float" ],
                                                    "patching_rect": [ 25.0, 1390.0, 1050.0, 22.0 ],
                                                    "text": "unpack f f f f f f f"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "normalised",
                                                    "maxclass": "newobj",
                                                    "numinlets": 7,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 1490.0, 1050.0, 22.0 ],
                                                    "text": "pack f f f f f f f"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "out",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 1540.0, 30.0, 22.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "div0",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "float" ],
                                                    "patching_rect": [ 25.0, 1440.0, 165.0, 22.0 ],
                                                    "text": "/ 1."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "div1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "float" ],
                                                    "patching_rect": [ 195.0, 1440.0, 165.0, 22.0 ],
                                                    "text": "/ 1."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "div2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "float" ],
                                                    "patching_rect": [ 365.0, 1440.0, 165.0, 22.0 ],
                                                    "text": "/ 1."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "div3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "float" ],
                                                    "patching_rect": [ 535.0, 1440.0, 165.0, 22.0 ],
                                                    "text": "/ 1."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "div4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "float" ],
                                                    "patching_rect": [ 705.0, 1440.0, 165.0, 22.0 ],
                                                    "text": "/ 1."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "div5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "float" ],
                                                    "patching_rect": [ 875.0, 1440.0, 165.0, 22.0 ],
                                                    "text": "/ 1."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "div6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "float" ],
                                                    "patching_rect": [ 1045.0, 1440.0, 165.0, 22.0 ],
                                                    "text": "/ 1."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "input-order",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 25.0, 110.0, 1150.0, 22.0 ],
                                                    "text": "t l l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "nearest-low",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 155.0, 1150.0, 22.0 ],
                                                    "text": "expr min(5.\\, max(0.\\, floor($f2*7.-0.5)))"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wlabel0",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 855.0, 180.0, 22.0 ],
                                                    "text": "1: sample weight"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wlabel1",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 910.0, 180.0, 22.0 ],
                                                    "text": "2: sample weight"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wlabel2",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 965.0, 180.0, 22.0 ],
                                                    "text": "3: sample weight"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wlabel3",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 1020.0, 180.0, 22.0 ],
                                                    "text": "4: sample weight"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wlabel4",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 1075.0, 180.0, 22.0 ],
                                                    "text": "5: sample weight"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wlabel5",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 1130.0, 180.0, 22.0 ],
                                                    "text": "6: sample weight"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wlabel6",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 1185.0, 180.0, 22.0 ],
                                                    "text": "7: sample weight"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "weight0", 7 ],
                                                    "order": 6,
                                                    "source": [ "count", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight1", 7 ],
                                                    "order": 5,
                                                    "source": [ "count", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight2", 7 ],
                                                    "order": 4,
                                                    "source": [ "count", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight3", 7 ],
                                                    "order": 3,
                                                    "source": [ "count", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight4", 7 ],
                                                    "order": 2,
                                                    "source": [ "count", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight5", 7 ],
                                                    "order": 1,
                                                    "source": [ "count", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight6", 7 ],
                                                    "order": 0,
                                                    "source": [ "count", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "count", 0 ],
                                                    "source": [ "count-order", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight-fan", 0 ],
                                                    "source": [ "count-order", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "normalised", 0 ],
                                                    "source": [ "div0", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "normalised", 1 ],
                                                    "source": [ "div1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "normalised", 2 ],
                                                    "source": [ "div2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "normalised", 3 ],
                                                    "source": [ "div3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "normalised", 4 ],
                                                    "source": [ "div4", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "normalised", 5 ],
                                                    "source": [ "div5", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "normalised", 6 ],
                                                    "source": [ "div6", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "score0", 0 ],
                                                    "source": [ "fan", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "score1", 0 ],
                                                    "source": [ "fan", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "score2", 0 ],
                                                    "source": [ "fan", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "score3", 0 ],
                                                    "source": [ "fan", 3 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "score4", 0 ],
                                                    "source": [ "fan", 4 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "score5", 0 ],
                                                    "source": [ "fan", 5 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "score6", 0 ],
                                                    "source": [ "fan", 6 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "input-order", 0 ],
                                                    "source": [ "in", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "fan", 0 ],
                                                    "source": [ "input-order", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "nearest-low", 0 ],
                                                    "source": [ "input-order", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight0", 8 ],
                                                    "order": 6,
                                                    "source": [ "nearest-low", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight1", 8 ],
                                                    "order": 5,
                                                    "source": [ "nearest-low", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight2", 8 ],
                                                    "order": 4,
                                                    "source": [ "nearest-low", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight3", 8 ],
                                                    "order": 3,
                                                    "source": [ "nearest-low", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight4", 8 ],
                                                    "order": 2,
                                                    "source": [ "nearest-low", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight5", 8 ],
                                                    "order": 1,
                                                    "source": [ "nearest-low", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight6", 8 ],
                                                    "order": 0,
                                                    "source": [ "nearest-low", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "sum", 0 ],
                                                    "source": [ "norm-order", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "unpack", 0 ],
                                                    "source": [ "norm-order", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "out", 0 ],
                                                    "source": [ "normalised", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "scores", 0 ],
                                                    "source": [ "score0", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "scores", 1 ],
                                                    "source": [ "score1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "scores", 2 ],
                                                    "source": [ "score2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "scores", 3 ],
                                                    "source": [ "score3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "scores", 4 ],
                                                    "source": [ "score4", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "scores", 5 ],
                                                    "source": [ "score5", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "scores", 6 ],
                                                    "source": [ "score6", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "count-order", 0 ],
                                                    "source": [ "scores", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "div0", 1 ],
                                                    "order": 6,
                                                    "source": [ "sum", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "div1", 1 ],
                                                    "order": 5,
                                                    "source": [ "sum", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "div2", 1 ],
                                                    "order": 4,
                                                    "source": [ "sum", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "div3", 1 ],
                                                    "order": 3,
                                                    "source": [ "sum", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "div4", 1 ],
                                                    "order": 2,
                                                    "source": [ "sum", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "div5", 1 ],
                                                    "order": 1,
                                                    "source": [ "sum", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "div6", 1 ],
                                                    "order": 0,
                                                    "source": [ "sum", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "div0", 0 ],
                                                    "source": [ "unpack", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "div1", 0 ],
                                                    "source": [ "unpack", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "div2", 0 ],
                                                    "source": [ "unpack", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "div3", 0 ],
                                                    "source": [ "unpack", 3 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "div4", 0 ],
                                                    "source": [ "unpack", 4 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "div5", 0 ],
                                                    "source": [ "unpack", 5 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "div6", 0 ],
                                                    "source": [ "unpack", 6 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight0", 0 ],
                                                    "source": [ "weight-fan", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight1", 0 ],
                                                    "source": [ "weight-fan", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight2", 0 ],
                                                    "source": [ "weight-fan", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight3", 0 ],
                                                    "source": [ "weight-fan", 3 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight4", 0 ],
                                                    "source": [ "weight-fan", 4 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight5", 0 ],
                                                    "source": [ "weight-fan", 5 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weight6", 0 ],
                                                    "source": [ "weight-fan", 6 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weights", 0 ],
                                                    "source": [ "weight0", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weights", 1 ],
                                                    "source": [ "weight1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weights", 2 ],
                                                    "source": [ "weight2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weights", 3 ],
                                                    "source": [ "weight3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weights", 4 ],
                                                    "source": [ "weight4", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weights", 5 ],
                                                    "source": [ "weight5", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "weights", 6 ],
                                                    "source": [ "weight6", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "norm-order", 0 ],
                                                    "source": [ "weights", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 25.0, 420.0, 330.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "fontsize": 13.0
                                    },
                                    "text": "p sample-y-bands"
                                }
                            },
                            {
                                "box": {
                                    "id": "weights",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 7,
                                    "outlettype": [ "float", "float", "float", "float", "float", "float", "float" ],
                                    "patching_rect": [ 25.0, 472.0, 1280.0, 22.0 ],
                                    "text": "unpack f f f f f f f"
                                }
                            },
                            {
                                "box": {
                                    "id": "buildup",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 5,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 80.0, 1130.0, 940.0 ],
                                        "default_fontsize": 13.0,
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "play",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 90.0, 320.0, 22.0 ],
                                                    "text": "r vbs432-play-ui"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "occupancy",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 385.0, 90.0, 320.0, 22.0 ],
                                                    "text": "r vbs432-radius-has-fragment"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "notes",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 745.0, 90.0, 320.0, 22.0 ],
                                                    "text": "r vbs432-voice"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "stop-select",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "bang", "" ],
                                                    "patching_rect": [ 25.0, 150.0, 200.0, 22.0 ],
                                                    "text": "sel 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "note-zero",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 205.0, 60.0, 22.0 ],
                                                    "text": "0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "note-route",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 745.0, 150.0, 240.0, 22.0 ],
                                                    "text": "route note"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "note-bang",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "bang" ],
                                                    "patching_rect": [ 745.0, 205.0, 240.0, 22.0 ],
                                                    "text": "t b"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "note-one",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 745.0, 260.0, 60.0, 22.0 ],
                                                    "text": "1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "note-change",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "", "int", "int" ],
                                                    "patching_rect": [ 745.0, 315.0, 240.0, 22.0 ],
                                                    "text": "change 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "enabled",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 385.0, 315.0, 300.0, 22.0 ],
                                                    "text": "r vbs432-samples-enabled"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "states",
                                                    "maxclass": "newobj",
                                                    "numinlets": 5,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 385.0, 1040.0, 22.0 ],
                                                    "text": "pak 0 0 0 1 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "all",
                                                    "maxclass": "newobj",
                                                    "numinlets": 5,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 440.0, 1040.0, 22.0 ],
                                                    "text": "expr $i1 && $i3 && $i4 && ($i2 || $i5)"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "change",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "", "int", "int" ],
                                                    "patching_rect": [ 25.0, 495.0, 240.0, 22.0 ],
                                                    "text": "change 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "select",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "bang", "bang", "" ],
                                                    "patching_rect": [ 25.0, 550.0, 730.0, 22.0 ],
                                                    "text": "sel 0 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "off-order",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "bang", "bang" ],
                                                    "patching_rect": [ 25.0, 610.0, 320.0, 22.0 ],
                                                    "text": "t b b"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "cancel",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 190.0, 665.0, 100.0, 22.0 ],
                                                    "text": "stop"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "off",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 665.0, 60.0, 22.0 ],
                                                    "text": "0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wait",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "bang" ],
                                                    "patching_rect": [ 595.0, 610.0, 240.0, 22.0 ],
                                                    "text": "delay 5000"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "on",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 595.0, 665.0, 60.0, 22.0 ],
                                                    "text": "1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "latch",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "int", "int" ],
                                                    "patching_rect": [ 25.0, 730.0, 730.0, 22.0 ],
                                                    "text": "t i i"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "out",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 795.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "change", 0 ],
                                                    "source": [ "all", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "wait", 0 ],
                                                    "source": [ "cancel", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "select", 0 ],
                                                    "source": [ "change", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "states", 3 ],
                                                    "source": [ "enabled", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "out", 0 ],
                                                    "source": [ "latch", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "states", 4 ],
                                                    "source": [ "latch", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "note-one", 0 ],
                                                    "source": [ "note-bang", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "states", 2 ],
                                                    "source": [ "note-change", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "note-change", 0 ],
                                                    "source": [ "note-one", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "note-bang", 0 ],
                                                    "source": [ "note-route", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "note-change", 0 ],
                                                    "source": [ "note-zero", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "note-route", 0 ],
                                                    "source": [ "notes", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "states", 1 ],
                                                    "source": [ "occupancy", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "latch", 0 ],
                                                    "source": [ "off", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "cancel", 0 ],
                                                    "source": [ "off-order", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "off", 0 ],
                                                    "source": [ "off-order", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "latch", 0 ],
                                                    "source": [ "on", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "states", 0 ],
                                                    "order": 0,
                                                    "source": [ "play", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "stop-select", 0 ],
                                                    "order": 1,
                                                    "source": [ "play", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "off-order", 0 ],
                                                    "source": [ "select", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "wait", 0 ],
                                                    "source": [ "select", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "all", 0 ],
                                                    "source": [ "states", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "note-zero", 0 ],
                                                    "source": [ "stop-select", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "on", 0 ],
                                                    "source": [ "wait", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 1080.0, 85.0, 380.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "fontsize": 13.0
                                    },
                                    "text": "p five-second-start"
                                }
                            },
                            {
                                "box": {
                                    "id": "status",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 5,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 80.0, 1170.0, 650.0 ],
                                        "default_fontsize": 13.0,
                                        "boxes": [
                                            {
                                                "box": {
                                                    "comment": "Sample layer audible (0/1)",
                                                    "id": "in",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 80.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "enabled",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 385.0, 80.0, 270.0, 22.0 ],
                                                    "text": "r vbs432-samples-enabled"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "states",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 150.0, 550.0, 22.0 ],
                                                    "text": "pak 0 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "state",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 210.0, 550.0, 22.0 ],
                                                    "text": "expr $i2 * ($i1 + 1)"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "select",
                                                    "maxclass": "newobj",
                                                    "numinlets": 4,
                                                    "numoutlets": 4,
                                                    "outlettype": [ "bang", "bang", "bang", "" ],
                                                    "patching_rect": [ 25.0, 270.0, 1000.0, 22.0 ],
                                                    "text": "sel 0 1 2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "off",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 330.0, 260.0, 22.0 ],
                                                    "text": "set Samples OFF"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "waiting",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 385.0, 330.0, 730.0, 22.0 ],
                                                    "text": "set Samples / select fragments to build up"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "playing",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 745.0, 385.0, 360.0, 22.0 ],
                                                    "text": "set Samples / playing"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 460.0, 360.0, 22.0 ],
                                                    "text": "s vbs432-sample-status"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "states", 1 ],
                                                    "source": [ "enabled", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "states", 0 ],
                                                    "source": [ "in", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "send", 0 ],
                                                    "source": [ "off", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "send", 0 ],
                                                    "source": [ "playing", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "off", 0 ],
                                                    "source": [ "select", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "playing", 0 ],
                                                    "source": [ "select", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "waiting", 0 ],
                                                    "source": [ "select", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "select", 0 ],
                                                    "source": [ "state", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "state", 0 ],
                                                    "source": [ "states", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "send", 0 ],
                                                    "source": [ "waiting", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 1440.0, 544.0, 330.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "fontsize": 13.0
                                    },
                                    "text": "p sample-status"
                                }
                            },
                            {
                                "box": {
                                    "id": "poly",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "signal" ],
                                    "patching_rect": [ 25.0, 800.0, 1280.0, 22.0 ],
                                    "text": "poly~ \"Samples [subpatch]\" 7"
                                }
                            },
                            {
                                "box": {
                                    "id": "gate0",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 25.0, 620.0, 175.0, 22.0 ],
                                    "text": "pak 0. 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "mult0",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 25.0, 675.0, 175.0, 22.0 ],
                                    "text": "expr $f1*$i2"
                                }
                            },
                            {
                                "box": {
                                    "id": "target0",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 25.0, 730.0, 175.0, 22.0 ],
                                    "text": "prepend setvalue 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "gate1",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 220.0, 620.0, 175.0, 22.0 ],
                                    "text": "pak 0. 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "mult1",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 220.0, 675.0, 175.0, 22.0 ],
                                    "text": "expr $f1*$i2"
                                }
                            },
                            {
                                "box": {
                                    "id": "target1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 220.0, 730.0, 175.0, 22.0 ],
                                    "text": "prepend setvalue 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "gate2",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 415.0, 620.0, 175.0, 22.0 ],
                                    "text": "pak 0. 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "mult2",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 415.0, 675.0, 175.0, 22.0 ],
                                    "text": "expr $f1*$i2"
                                }
                            },
                            {
                                "box": {
                                    "id": "target2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 415.0, 730.0, 175.0, 22.0 ],
                                    "text": "prepend setvalue 3"
                                }
                            },
                            {
                                "box": {
                                    "id": "gate3",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 610.0, 620.0, 175.0, 22.0 ],
                                    "text": "pak 0. 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "mult3",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 610.0, 675.0, 175.0, 22.0 ],
                                    "text": "expr $f1*$i2"
                                }
                            },
                            {
                                "box": {
                                    "id": "target3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 610.0, 730.0, 175.0, 22.0 ],
                                    "text": "prepend setvalue 4"
                                }
                            },
                            {
                                "box": {
                                    "id": "gate4",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 805.0, 620.0, 175.0, 22.0 ],
                                    "text": "pak 0. 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "mult4",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 805.0, 675.0, 175.0, 22.0 ],
                                    "text": "expr $f1*$i2"
                                }
                            },
                            {
                                "box": {
                                    "id": "target4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 805.0, 730.0, 175.0, 22.0 ],
                                    "text": "prepend setvalue 5"
                                }
                            },
                            {
                                "box": {
                                    "id": "init",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 420.0, 365.0, 350.0, 22.0 ],
                                    "text": "loadmess 0.5 0.5 0.2025"
                                }
                            },
                            {
                                "box": {
                                    "id": "send0",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 25.0, 860.0, 450.0, 22.0 ],
                                    "text": "s~ vbs432-sample-left"
                                }
                            },
                            {
                                "box": {
                                    "id": "send1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 575.0, 860.0, 450.0, 22.0 ],
                                    "text": "s~ vbs432-sample-right"
                                }
                            },
                            {
                                "box": {
                                    "id": "buffers",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 5,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 80.0, 1800.0, 700.0 ],
                                        "default_fontsize": 13.0,
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "load",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 80.0, 250.0, 22.0 ],
                                                    "text": "loadmess path"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "defer",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 130.0, 250.0, 22.0 ],
                                                    "text": "deferlow"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "path",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 25.0, 180.0, 250.0, 22.0 ],
                                                    "save": [ "#N", "thispatcher", ";", "#Q", "end", ";" ],
                                                    "text": "thispatcher"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "buffer0",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "float", "bang" ],
                                                    "patching_rect": [ 25.0, 420.0, 230.0, 22.0 ],
                                                    "text": "buffer~ vbs432-sample-1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "file0",
                                                    "linecount": 2,
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 270.0, 230.0, 22.0 ],
                                                    "text": "sprintf symout %sSamples/drone-1.wav"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "read0",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 360.0, 230.0, 22.0 ],
                                                    "text": "prepend replace"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "buffer1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "float", "bang" ],
                                                    "patching_rect": [ 275.0, 420.0, 230.0, 22.0 ],
                                                    "text": "buffer~ vbs432-sample-2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "file1",
                                                    "linecount": 3,
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 275.0, 270.0, 230.0, 22.0 ],
                                                    "text": "sprintf symout %sSamples/drone-2.wav"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "read1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 275.0, 360.0, 230.0, 22.0 ],
                                                    "text": "prepend replace"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "buffer2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "float", "bang" ],
                                                    "patching_rect": [ 525.0, 420.0, 230.0, 22.0 ],
                                                    "text": "buffer~ vbs432-sample-3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "file2",
                                                    "linecount": 3,
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 525.0, 270.0, 230.0, 22.0 ],
                                                    "text": "sprintf symout %sSamples/drone-sweep.wav"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "read2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 525.0, 360.0, 230.0, 22.0 ],
                                                    "text": "prepend replace"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "buffer3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "float", "bang" ],
                                                    "patching_rect": [ 775.0, 420.0, 230.0, 22.0 ],
                                                    "text": "buffer~ vbs432-sample-4"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "file3",
                                                    "linecount": 3,
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 775.0, 270.0, 230.0, 22.0 ],
                                                    "text": "sprintf symout %sSamples/blip.wav"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "read3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 775.0, 360.0, 230.0, 22.0 ],
                                                    "text": "prepend replace"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "buffer4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "float", "bang" ],
                                                    "patching_rect": [ 1025.0, 420.0, 230.0, 22.0 ],
                                                    "text": "buffer~ vbs432-sample-5"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "file4",
                                                    "linecount": 2,
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 1025.0, 270.0, 230.0, 22.0 ],
                                                    "text": "sprintf symout %sSamples/low-blip.wav"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "read4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 1025.0, 360.0, 230.0, 22.0 ],
                                                    "text": "prepend replace"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "file5",
                                                    "linecount": 2,
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 1275.0, 270.0, 230.0, 22.0 ],
                                                    "text": "sprintf symout %sSamples/clicky.wav"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "read5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 1275.0, 360.0, 230.0, 22.0 ],
                                                    "text": "prepend replace"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "buffer5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "float", "bang" ],
                                                    "patching_rect": [ 1275.0, 420.0, 230.0, 22.0 ],
                                                    "text": "buffer~ vbs432-sample-6"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "file6",
                                                    "linecount": 2,
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 1525.0, 270.0, 230.0, 22.0 ],
                                                    "text": "sprintf symout %sSamples/choir.wav"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "read6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 1525.0, 360.0, 230.0, 22.0 ],
                                                    "text": "prepend replace"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "buffer6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "float", "bang" ],
                                                    "patching_rect": [ 1525.0, 420.0, 230.0, 22.0 ],
                                                    "text": "buffer~ vbs432-sample-7"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "path", 0 ],
                                                    "source": [ "defer", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "read0", 0 ],
                                                    "source": [ "file0", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "read1", 0 ],
                                                    "source": [ "file1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "read2", 0 ],
                                                    "source": [ "file2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "read3", 0 ],
                                                    "source": [ "file3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "read4", 0 ],
                                                    "source": [ "file4", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "read5", 0 ],
                                                    "source": [ "file5", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "read6", 0 ],
                                                    "source": [ "file6", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "defer", 0 ],
                                                    "source": [ "load", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "file0", 0 ],
                                                    "order": 6,
                                                    "source": [ "path", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "file1", 0 ],
                                                    "order": 5,
                                                    "source": [ "path", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "file2", 0 ],
                                                    "order": 4,
                                                    "source": [ "path", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "file3", 0 ],
                                                    "order": 3,
                                                    "source": [ "path", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "file4", 0 ],
                                                    "order": 2,
                                                    "source": [ "path", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "file5", 0 ],
                                                    "order": 1,
                                                    "source": [ "path", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "file6", 0 ],
                                                    "order": 0,
                                                    "source": [ "path", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "buffer0", 0 ],
                                                    "source": [ "read0", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "buffer1", 0 ],
                                                    "source": [ "read1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "buffer2", 0 ],
                                                    "source": [ "read2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "buffer3", 0 ],
                                                    "source": [ "read3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "buffer4", 0 ],
                                                    "source": [ "read4", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "buffer5", 0 ],
                                                    "source": [ "read5", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "buffer6", 0 ],
                                                    "source": [ "read6", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 25.0, 1010.0, 330.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "fontsize": 13.0
                                    },
                                    "text": "p sample-buffers"
                                }
                            },
                            {
                                "box": {
                                    "id": "occupancy",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 5,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 80.0, 1050.0, 520.0 ],
                                        "default_fontsize": 13.0,
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "position",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 100.0, 350.0, 22.0 ],
                                                    "text": "r vbs432-position"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "position-message",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 165.0, 350.0, 22.0 ],
                                                    "text": "prepend sampleposition"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "radius",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 580.0, 100.0, 350.0, 22.0 ],
                                                    "text": "r vbs432-map"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "radius-route",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 580.0, 165.0, 350.0, 22.0 ],
                                                    "text": "route radius"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "radius-message",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 580.0, 230.0, 350.0, 22.0 ],
                                                    "text": "prepend sampleradius"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 320.0, 900.0, 22.0 ],
                                                    "text": "s vbs432-analysis-control"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "position-message", 0 ],
                                                    "source": [ "position", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "send", 0 ],
                                                    "source": [ "position-message", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "radius-route", 0 ],
                                                    "source": [ "radius", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "send", 0 ],
                                                    "source": [ "radius-message", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "radius-message", 0 ],
                                                    "source": [ "radius-route", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 25.0, 1070.0, 330.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "fontsize": 13.0
                                    },
                                    "text": "p fragment-occupancy"
                                }
                            },
                            {
                                "box": {
                                    "id": "has-fragment",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1190.0, 172.0, 350.0, 22.0 ],
                                    "text": "r vbs432-radius-has-fragment"
                                }
                            },
                            {
                                "box": {
                                    "id": "audible-states",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1165.0, 245.0, 350.0, 22.0 ],
                                    "text": "pak 0 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "audible",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1165.0, 303.0, 350.0, 22.0 ],
                                    "text": "expr $i1 && $i2"
                                }
                            },
                            {
                                "box": {
                                    "id": "audible-change",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "", "int", "int" ],
                                    "patching_rect": [ 1350.0, 470.0, 350.0, 22.0 ],
                                    "text": "change 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "built-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 740.0, 175.0, 330.0, 22.0 ],
                                    "text": "s vbs432-sample-built"
                                }
                            },
                            {
                                "box": {
                                    "id": "gate5",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1000.0, 620.0, 175.0, 22.0 ],
                                    "text": "pak 0. 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "mult5",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1000.0, 675.0, 175.0, 22.0 ],
                                    "text": "expr $f1*$i2"
                                }
                            },
                            {
                                "box": {
                                    "id": "target5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1000.0, 730.0, 175.0, 22.0 ],
                                    "text": "prepend setvalue 6"
                                }
                            },
                            {
                                "box": {
                                    "id": "gate6",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1195.0, 620.0, 175.0, 22.0 ],
                                    "text": "pak 0. 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "mult6",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1195.0, 675.0, 175.0, 22.0 ],
                                    "text": "expr $f1*$i2"
                                }
                            },
                            {
                                "box": {
                                    "id": "target6",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1195.0, 730.0, 175.0, 22.0 ],
                                    "text": "prepend setvalue 7"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "audible-change", 0 ],
                                    "source": [ "audible", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "gate0", 1 ],
                                    "order": 7,
                                    "source": [ "audible-change", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "gate1", 1 ],
                                    "order": 6,
                                    "source": [ "audible-change", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "gate2", 1 ],
                                    "order": 5,
                                    "source": [ "audible-change", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "gate3", 1 ],
                                    "order": 4,
                                    "source": [ "audible-change", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "gate4", 1 ],
                                    "order": 2,
                                    "source": [ "audible-change", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "gate5", 1 ],
                                    "order": 1,
                                    "source": [ "audible-change", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "gate6", 1 ],
                                    "order": 0,
                                    "source": [ "audible-change", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "status", 0 ],
                                    "order": 3,
                                    "source": [ "audible-change", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "audible", 0 ],
                                    "source": [ "audible-states", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "audible-states", 0 ],
                                    "order": 0,
                                    "source": [ "buildup", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "built-send", 0 ],
                                    "order": 1,
                                    "source": [ "buildup", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "mult0", 0 ],
                                    "source": [ "gate0", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "mult1", 0 ],
                                    "source": [ "gate1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "mult2", 0 ],
                                    "source": [ "gate2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "mult3", 0 ],
                                    "source": [ "gate3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "mult4", 0 ],
                                    "source": [ "gate4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "mult5", 0 ],
                                    "source": [ "gate5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "mult6", 0 ],
                                    "source": [ "gate6", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "weights", 0 ],
                                    "source": [ "geometry", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "audible-states", 1 ],
                                    "source": [ "has-fragment", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "point", 0 ],
                                    "source": [ "held-x", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "geometry", 0 ],
                                    "source": [ "init", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "geometry", 0 ],
                                    "source": [ "limit", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "radius", 0 ],
                                    "source": [ "map", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "target0", 0 ],
                                    "source": [ "mult0", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "target1", 0 ],
                                    "source": [ "mult1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "target2", 0 ],
                                    "source": [ "mult2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "target3", 0 ],
                                    "source": [ "mult3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "target4", 0 ],
                                    "source": [ "mult4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "target5", 0 ],
                                    "source": [ "mult5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "target6", 0 ],
                                    "source": [ "mult6", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "limit", 0 ],
                                    "source": [ "point", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "send0", 0 ],
                                    "source": [ "poly", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "send1", 0 ],
                                    "source": [ "poly", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "xy", 0 ],
                                    "source": [ "position", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "radius-order", 0 ],
                                    "source": [ "radius", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "held-x", 0 ],
                                    "source": [ "radius-order", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "point", 2 ],
                                    "source": [ "radius-order", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "poly", 0 ],
                                    "source": [ "target0", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "poly", 0 ],
                                    "source": [ "target1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "poly", 0 ],
                                    "source": [ "target2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "poly", 0 ],
                                    "source": [ "target3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "poly", 0 ],
                                    "source": [ "target4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "poly", 0 ],
                                    "source": [ "target5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "poly", 0 ],
                                    "source": [ "target6", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "gate0", 0 ],
                                    "source": [ "weights", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "gate1", 0 ],
                                    "source": [ "weights", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "gate2", 0 ],
                                    "source": [ "weights", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "gate3", 0 ],
                                    "source": [ "weights", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "gate4", 0 ],
                                    "source": [ "weights", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "gate5", 0 ],
                                    "source": [ "weights", 5 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "gate6", 0 ],
                                    "source": [ "weights", 6 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "held-x", 0 ],
                                    "source": [ "x", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "x", 0 ],
                                    "source": [ "xy", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "y", 0 ],
                                    "source": [ "xy", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "point", 1 ],
                                    "source": [ "y", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 410.0, 310.0, 330.0, 23.0 ],
                    "saved_object_attributes": {
                        "fontsize": 13.0
                    },
                    "text": "p sustained-sample-layer"
                }
            },
            {
                "box": {
                    "id": "samples-pressure-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 790.0, 1190.0, 300.0, 23.0 ],
                    "text": "s vbs432-sample-pressure"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "sample-legend",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 3780.0, 650.0, 21.0 ],
                    "text": "7 sample bands · bottom: drone-1 → top: choir"
                }
            },
            {
                "box": {
                    "id": "samples-enabled",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1170.0, 4010.0, 27.0, 27.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 295.0, 564.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "samples-enabled-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1210.0, 4010.0, 260.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 330.0, 566.0, 210.0, 21.0 ],
                    "text": "DATA KNOT SAMPLES"
                }
            },
            {
                "box": {
                    "id": "samples-enabled-init",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 790.0, 3960.0, 150.0, 23.0 ],
                    "text": "loadmess 1"
                }
            },
            {
                "box": {
                    "id": "samples-enabled-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1170.0, 4060.0, 290.0, 23.0 ],
                    "text": "s vbs432-samples-enabled"
                }
            },
            {
                "box": {
                    "id": "midi-default",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 5,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 100.0, 100.0, 620.0, 350.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "init",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 35.0, 200.0, 22.0 ],
                                    "text": "loadmess \"to Max 1\""
                                }
                            },
                            {
                                "box": {
                                    "id": "defer",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 85.0, 160.0, 22.0 ],
                                    "text": "deferlow"
                                }
                            },
                            {
                                "box": {
                                    "id": "order",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 30.0, 135.0, 160.0, 22.0 ],
                                    "text": "t s s"
                                }
                            },
                            {
                                "box": {
                                    "id": "display",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 185.0, 200.0, 22.0 ],
                                    "text": "prepend setsymbol"
                                }
                            },
                            {
                                "box": {
                                    "id": "send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 295.0, 185.0, 230.0, 22.0 ],
                                    "text": "s vbs432-midi-port"
                                }
                            },
                            {
                                "box": {
                                    "comment": "",
                                    "id": "out",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 30.0, 240.0, 30.0, 30.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "order", 0 ],
                                    "source": [ "defer", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "out", 0 ],
                                    "source": [ "display", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "defer", 0 ],
                                    "source": [ "init", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "display", 0 ],
                                    "source": [ "order", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "send", 0 ],
                                    "source": [ "order", 1 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 790.0, 2754.0, 260.0, 23.0 ],
                    "text": "p default-midi-input"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "sample-volume-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 4220.0, 445.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 388.0, 225.0, 21.0 ],
                    "text": "SAMPLE VOLUME"
                }
            },
            {
                "box": {
                    "hint": "Midpoint = previous sample level. Maximum = 12 dB above it. Zero silences samples.",
                    "id": "sample-volume",
                    "maxclass": "slider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 30.0, 4260.0, 320.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 580.0, 413.0, 225.0, 22.0 ],
                    "size": 1001.0
                }
            },
            {
                "box": {
                    "id": "sample-volume-init",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 4260.0, 220.0, 23.0 ],
                    "text": "loadmess 500"
                }
            },
            {
                "box": {
                    "id": "sample-volume-control",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 5,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 80.0, 80.0, 880.0, 360.0 ],
                        "default_fontsize": 13.0,
                        "boxes": [
                            {
                                "box": {
                                    "comment": "",
                                    "id": "in",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 25.0, 80.0, 30.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "curve",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 25.0, 150.0, 780.0, 22.0 ],
                                    "text": "expr 1.119361 * ($f1/500.) * ($f1/500.)"
                                }
                            },
                            {
                                "box": {
                                    "id": "send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 25.0, 220.0, 350.0, 22.0 ],
                                    "text": "s vbs432-sample-volume"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "send", 0 ],
                                    "source": [ "curve", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "curve", 0 ],
                                    "source": [ "in", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 30.0, 4310.0, 320.0, 23.0 ],
                    "saved_object_attributes": {
                        "fontsize": 13.0
                    },
                    "text": "p sample-volume-control"
                }
            },
            {
                "box": {
                    "id": "fixed-key-init",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 790.0, 4290.0, 380.0, 23.0 ],
                    "text": "loadmess 0"
                }
            },
            {
                "box": {
                    "id": "fixed-key-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 790.0, 4340.0, 380.0, 23.0 ],
                    "text": "s vbs432-sample-key-semitones"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "blend-scale", 0 ],
                    "source": [ "blend", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "blend", 0 ],
                    "source": [ "blend-init", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "blend-send", 0 ],
                    "source": [ "blend-scale", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "bpm-send", 0 ],
                    "source": [ "bpm", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "bpm", 0 ],
                    "source": [ "bpm-init", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "clock-mode", 0 ],
                    "source": [ "clock-init", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "clock-send", 0 ],
                    "source": [ "clock-mode", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "division-text", 0 ],
                    "source": [ "division-r", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "division-label", 0 ],
                    "source": [ "division-text", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "fixed-key-send", 0 ],
                    "source": [ "fixed-key-init", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "hold-pre", 0 ],
                    "source": [ "hold", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "hold", 0 ],
                    "source": [ "hold-init", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "hold-send", 0 ],
                    "source": [ "hold-pre", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "input-meter", 0 ],
                    "source": [ "input-r", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "length-pre", 0 ],
                    "source": [ "length", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "length", 0 ],
                    "source": [ "length-init", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "length-send", 0 ],
                    "source": [ "length-pre", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "blend", 0 ],
                    "source": [ "mapping-receive-blend", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "radius", 0 ],
                    "source": [ "mapping-receive-radius", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "midi-menu", 0 ],
                    "source": [ "midi-default", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "midi-menu", 0 ],
                    "source": [ "midi-info", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "midi-info", 1 ],
                    "source": [ "midi-init", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "midi-send", 0 ],
                    "source": [ "midi-menu", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "midi-pulse", 0 ],
                    "source": [ "midi-pulse-r", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "midi-refresh-msg", 0 ],
                    "source": [ "midi-refresh", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "midi-info", 1 ],
                    "source": [ "midi-refresh-msg", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "monlevel", 0 ],
                    "source": [ "monitor", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "monsend", 0 ],
                    "source": [ "monlevel", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-meter", 0 ],
                    "source": [ "output-r", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "play-pre", 0 ],
                    "source": [ "play", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "play-send", 0 ],
                    "source": [ "play-pre", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "play-set", 0 ],
                    "source": [ "play-r", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "play", 0 ],
                    "source": [ "play-set", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "plotter", 0 ],
                    "source": [ "plot-in", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "plotter", 0 ],
                    "source": [ "plotinit", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pressure-scale", 0 ],
                    "source": [ "pressure", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pressure", 0 ],
                    "source": [ "pressure-init", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pressure-send", 0 ],
                    "source": [ "pressure-pre", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pressure", 0 ],
                    "source": [ "pressure-receive", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "pressure-pre", 0 ],
                    "order": 1,
                    "source": [ "pressure-scale", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "samples-pressure-send", 0 ],
                    "order": 0,
                    "source": [ "pressure-scale", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "radius-scale", 0 ],
                    "source": [ "radius", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "radius-overlay", 0 ],
                    "source": [ "radius-display", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "radius", 0 ],
                    "source": [ "radius-init", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "radius-display", 0 ],
                    "source": [ "radius-overlay", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "radius-send", 0 ],
                    "source": [ "radius-pre", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "radius-pre", 0 ],
                    "source": [ "radius-scale", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "record-pre", 0 ],
                    "source": [ "record", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "record-send", 0 ],
                    "source": [ "record-pre", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "record-set", 0 ],
                    "source": [ "record-r", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "record", 0 ],
                    "source": [ "record-set", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "repeat-gap-send", 0 ],
                    "source": [ "repeat-gap", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "repeat-gap", 0 ],
                    "source": [ "repeat-gap-init", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "reverb-scale", 0 ],
                    "source": [ "reverb", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "reverb", 0 ],
                    "source": [ "reverb-init", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "reverb-send", 0 ],
                    "source": [ "reverb-scale", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "sample-volume-control", 0 ],
                    "source": [ "sample-volume", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "sample-volume", 0 ],
                    "source": [ "sample-volume-init", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "samples-enabled-send", 0 ],
                    "source": [ "samples-enabled", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "samples-enabled", 0 ],
                    "source": [ "samples-enabled-init", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "source-menu", 0 ],
                    "source": [ "source-init", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "source-plus", 0 ],
                    "source": [ "source-menu", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "source-send", 0 ],
                    "source": [ "source-plus", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "sustain-pre", 0 ],
                    "source": [ "sustain", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "sustain", 0 ],
                    "source": [ "sustain-init", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "sustain-send", 0 ],
                    "source": [ "sustain-pre", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "monitor", 0 ],
                    "source": [ "switch-monitor-receive", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "samples-enabled", 0 ],
                    "source": [ "switch-samples-receive", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "threshold-message", 0 ],
                    "source": [ "threshold", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "threshold", 0 ],
                    "source": [ "threshold-init", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "threshold-send", 0 ],
                    "source": [ "threshold-message", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "volume-scale", 0 ],
                    "source": [ "volume", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "volume", 0 ],
                    "source": [ "volume-init", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "volume-send", 0 ],
                    "source": [ "volume-scale", 0 ]
                }
            }
        ],
        "autosave": 0
    }
}