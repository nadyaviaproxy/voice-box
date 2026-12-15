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
    "description": "Plays the prepared vocal samples using dk.concatplayer~.",
    "rect": [
      80,
      80,
      1200,
      850
    ],
    "default_fontsize": 13.0,
    "boxes": [
      {
        "box": {
          "id": "in",
          "maxclass": "newobj",
          "patching_rect": [
            25,
            85,
            90,
            22
          ],
          "text": "in 1"
        }
      },
      {
        "box": {
          "id": "clip",
          "maxclass": "newobj",
          "patching_rect": [
            25,
            130,
            200,
            22
          ],
          "text": "clip 0. 1."
        }
      },
      {
        "box": {
          "id": "weight-order",
          "maxclass": "newobj",
          "patching_rect": [
            25,
            175,
            520,
            22
          ],
          "text": "t f f"
        }
      },
      {
        "box": {
          "id": "gain-target",
          "maxclass": "newobj",
          "patching_rect": [
            25,
            230,
            250,
            22
          ],
          "text": "* 0.2975"
        }
      },
      {
        "box": {
          "id": "gain-pack",
          "maxclass": "newobj",
          "patching_rect": [
            25,
            325,
            250,
            22
          ],
          "text": "p sample-envelope",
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
            "rect": [
              80,
              80,
              760,
              620
            ],
            "default_fontsize": 13.0,
            "boxes": [
              {
                "box": {
                  "id": "in",
                  "maxclass": "inlet",
                  "patching_rect": [
                    25,
                    80,
                    30,
                    30
                  ],
                  "numinlets": 0,
                  "numoutlets": 1
                }
              },
              {
                "box": {
                  "id": "order",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    150,
                    650,
                    22
                  ],
                  "text": "t f f b"
                }
              },
              {
                "box": {
                  "id": "last",
                  "maxclass": "newobj",
                  "patching_rect": [
                    540,
                    210,
                    135,
                    22
                  ],
                  "text": "f 0."
                }
              },
              {
                "box": {
                  "id": "duration",
                  "maxclass": "newobj",
                  "patching_rect": [
                    285,
                    275,
                    390,
                    22
                  ],
                  "text": "expr 700 + 2300 * ($f1 < $f2)"
                }
              },
              {
                "box": {
                  "id": "save",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    335,
                    190,
                    22
                  ],
                  "text": "t f f"
                }
              },
              {
                "box": {
                  "id": "pack",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    405,
                    650,
                    22
                  ],
                  "text": "pack f i"
                }
              },
              {
                "box": {
                  "id": "out",
                  "maxclass": "outlet",
                  "patching_rect": [
                    25,
                    475,
                    30,
                    30
                  ],
                  "numinlets": 1,
                  "numoutlets": 0
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "in",
                    0
                  ],
                  "destination": [
                    "order",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "order",
                    2
                  ],
                  "destination": [
                    "last",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "last",
                    0
                  ],
                  "destination": [
                    "duration",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "order",
                    1
                  ],
                  "destination": [
                    "duration",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "duration",
                    0
                  ],
                  "destination": [
                    "pack",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "order",
                    0
                  ],
                  "destination": [
                    "save",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "save",
                    1
                  ],
                  "destination": [
                    "last",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "save",
                    0
                  ],
                  "destination": [
                    "pack",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "pack",
                    0
                  ],
                  "destination": [
                    "out",
                    0
                  ]
                }
              }
            ]
          },
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "list"
          ]
        }
      },
      {
        "box": {
          "id": "gain-line",
          "maxclass": "newobj",
          "patching_rect": [
            25,
            652,
            230,
            22
          ],
          "text": "line~ 0."
        }
      },
      {
        "box": {
          "id": "active",
          "maxclass": "newobj",
          "patching_rect": [
            420,
            230,
            230,
            22
          ],
          "text": "> 0.00001"
        }
      },
      {
        "box": {
          "id": "change",
          "maxclass": "newobj",
          "patching_rect": [
            420,
            280,
            230,
            22
          ],
          "text": "change 0"
        }
      },
      {
        "box": {
          "id": "select",
          "maxclass": "newobj",
          "patching_rect": [
            420,
            325,
            390,
            22
          ],
          "text": "sel 0 1"
        }
      },
      {
        "box": {
          "id": "off-delay",
          "maxclass": "newobj",
          "patching_rect": [
            420,
            482,
            180,
            22
          ],
          "text": "delay 3300"
        }
      },
      {
        "box": {
          "id": "sleep",
          "maxclass": "newobj",
          "patching_rect": [
            420,
            535,
            180,
            22
          ],
          "text": "t b b"
        }
      },
      {
        "box": {
          "id": "stop",
          "maxclass": "message",
          "patching_rect": [
            565,
            584,
            60,
            22
          ],
          "text": "0"
        }
      },
      {
        "box": {
          "id": "mute",
          "maxclass": "message",
          "patching_rect": [
            420,
            584,
            100,
            22
          ],
          "text": "mute 1"
        }
      },
      {
        "box": {
          "id": "wake",
          "maxclass": "newobj",
          "patching_rect": [
            745,
            378,
            340,
            22
          ],
          "text": "t b b b"
        }
      },
      {
        "box": {
          "id": "cancel",
          "maxclass": "message",
          "patching_rect": [
            1035,
            432,
            100,
            22
          ],
          "text": "stop"
        }
      },
      {
        "box": {
          "id": "unmute",
          "maxclass": "message",
          "patching_rect": [
            922,
            432,
            100,
            22
          ],
          "text": "mute 0"
        }
      },
      {
        "box": {
          "id": "start",
          "maxclass": "message",
          "patching_rect": [
            755,
            432,
            60,
            22
          ],
          "text": "1"
        }
      },
      {
        "box": {
          "id": "run",
          "maxclass": "newobj",
          "patching_rect": [
            780,
            652,
            340,
            22
          ],
          "text": "s #0-dkst-run"
        }
      },
      {
        "box": {
          "id": "poly",
          "maxclass": "newobj",
          "patching_rect": [
            1140,
            650,
            160,
            22
          ],
          "text": "thispoly~"
        }
      },
      {
        "box": {
          "id": "grain",
          "maxclass": "newobj",
          "patching_rect": [
            25,
            816,
            270,
            22
          ],
          "text": "p grain-control",
          "patcher": {
            "fileversion": 1,
            "rect": [
              80,
              80,
              1200,
              900
            ],
            "default_fontname": "Arial",
            "default_fontsize": 13.0,
            "boxes": [
              {
                "box": {
                  "id": "run",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    85,
                    220,
                    22
                  ],
                  "text": "r #0-dkst-run"
                }
              },
              {
                "box": {
                  "id": "rate",
                  "maxclass": "newobj",
                  "patching_rect": [
                    350,
                    85,
                    220,
                    22
                  ],
                  "text": "r #0-dkst-rate"
                }
              },
              {
                "box": {
                  "id": "interval",
                  "maxclass": "newobj",
                  "patching_rect": [
                    350,
                    135,
                    330,
                    22
                  ],
                  "text": "expr 1000. / max(2., $f1)"
                }
              },
              {
                "box": {
                  "id": "metro",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    190,
                    220,
                    22
                  ],
                  "text": "metro 33.333"
                }
              },
              {
                "box": {
                  "id": "order",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    250,
                    650,
                    22
                  ],
                  "text": "t b b"
                }
              },
              {
                "box": {
                  "id": "bend",
                  "maxclass": "newobj",
                  "patching_rect": [
                    745,
                    310,
                    220,
                    22
                  ],
                  "text": "r #0-dkst-bend"
                }
              },
              {
                "box": {
                  "id": "bend-value",
                  "maxclass": "newobj",
                  "patching_rect": [
                    600,
                    360,
                    220,
                    22
                  ],
                  "text": "f 0."
                }
              },
              {
                "box": {
                  "id": "speed",
                  "maxclass": "newobj",
                  "patching_rect": [
                    600,
                    420,
                    530,
                    22
                  ],
                  "text": "expr 100. * pow(2., ($f1+$f2)/12.)"
                }
              },
              {
                "box": {
                  "id": "speed-message",
                  "maxclass": "newobj",
                  "patching_rect": [
                    620,
                    670,
                    220,
                    22
                  ],
                  "text": "prepend speed"
                }
              },
              {
                "box": {
                  "id": "random",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    310,
                    220,
                    22
                  ],
                  "text": "random 20001"
                }
              },
              {
                "box": {
                  "id": "unit",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    360,
                    300,
                    22
                  ],
                  "text": "expr ($f1/10000.)-1."
                }
              },
              {
                "box": {
                  "id": "scatter",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    420,
                    220,
                    22
                  ],
                  "text": "* 0."
                }
              },
              {
                "box": {
                  "id": "variation",
                  "maxclass": "newobj",
                  "patching_rect": [
                    350,
                    310,
                    240,
                    22
                  ],
                  "text": "r #0-dkst-variation"
                }
              },
              {
                "box": {
                  "id": "spread",
                  "maxclass": "newobj",
                  "patching_rect": [
                    350,
                    360,
                    220,
                    22
                  ],
                  "text": "* 3500."
                }
              },
              {
                "box": {
                  "id": "position",
                  "maxclass": "newobj",
                  "patching_rect": [
                    350,
                    410,
                    240,
                    22
                  ],
                  "text": "r #0-dkst-position"
                }
              },
              {
                "box": {
                  "id": "ms",
                  "maxclass": "newobj",
                  "patching_rect": [
                    350,
                    455,
                    220,
                    22
                  ],
                  "text": "* 7000."
                }
              },
              {
                "box": {
                  "id": "centre",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    522,
                    220,
                    22
                  ],
                  "text": "+ 3500."
                }
              },
              {
                "box": {
                  "id": "clip",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    572,
                    220,
                    22
                  ],
                  "text": "clip 0. 7300."
                }
              },
              {
                "box": {
                  "id": "buffer",
                  "maxclass": "newobj",
                  "patching_rect": [
                    275,
                    589,
                    220,
                    22
                  ],
                  "text": "r #0-dkst-buffer"
                }
              },
              {
                "box": {
                  "id": "pack",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    670,
                    300,
                    22
                  ],
                  "text": "pack f #0-dkst-1"
                }
              },
              {
                "box": {
                  "id": "grain",
                  "maxclass": "newobj",
                  "patching_rect": [
                    905,
                    550,
                    240,
                    22
                  ],
                  "text": "r #0-dkst-grain"
                }
              },
              {
                "box": {
                  "id": "size",
                  "maxclass": "newobj",
                  "patching_rect": [
                    905,
                    610,
                    220,
                    22
                  ],
                  "text": "/ 0.4644"
                }
              },
              {
                "box": {
                  "id": "size-message",
                  "maxclass": "newobj",
                  "patching_rect": [
                    905,
                    670,
                    220,
                    22
                  ],
                  "text": "prepend size"
                }
              },
              {
                "box": {
                  "id": "width",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1190,
                    550,
                    240,
                    22
                  ],
                  "text": "r #0-dkst-width"
                }
              },
              {
                "box": {
                  "id": "width-message",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1190,
                    670,
                    220,
                    22
                  ],
                  "text": "prepend width"
                }
              },
              {
                "box": {
                  "id": "send",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    798,
                    1100,
                    22
                  ],
                  "text": "s #0-dkst-player"
                }
              },
              {
                "box": {
                  "id": "key",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1060,
                    275,
                    330,
                    22
                  ],
                  "text": "r vbs432-sample-key-semitones"
                }
              },
              {
                "box": {
                  "id": "key-limit",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1060,
                    330,
                    220,
                    22
                  ],
                  "text": "clip -6 5"
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "rate",
                    0
                  ],
                  "destination": [
                    "interval",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "run",
                    0
                  ],
                  "destination": [
                    "metro",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "interval",
                    0
                  ],
                  "destination": [
                    "metro",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "metro",
                    0
                  ],
                  "destination": [
                    "order",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "bend",
                    0
                  ],
                  "destination": [
                    "bend-value",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "order",
                    1
                  ],
                  "destination": [
                    "bend-value",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "bend-value",
                    0
                  ],
                  "destination": [
                    "speed",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "speed",
                    0
                  ],
                  "destination": [
                    "speed-message",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "order",
                    0
                  ],
                  "destination": [
                    "random",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "random",
                    0
                  ],
                  "destination": [
                    "unit",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "unit",
                    0
                  ],
                  "destination": [
                    "scatter",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "variation",
                    0
                  ],
                  "destination": [
                    "spread",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "spread",
                    0
                  ],
                  "destination": [
                    "scatter",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "position",
                    0
                  ],
                  "destination": [
                    "ms",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "scatter",
                    0
                  ],
                  "destination": [
                    "centre",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "ms",
                    0
                  ],
                  "destination": [
                    "centre",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "centre",
                    0
                  ],
                  "destination": [
                    "clip",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "clip",
                    0
                  ],
                  "destination": [
                    "pack",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "buffer",
                    0
                  ],
                  "destination": [
                    "pack",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "grain",
                    0
                  ],
                  "destination": [
                    "size",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "size",
                    0
                  ],
                  "destination": [
                    "size-message",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "width",
                    0
                  ],
                  "destination": [
                    "width-message",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "pack",
                    0
                  ],
                  "destination": [
                    "send",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "speed-message",
                    0
                  ],
                  "destination": [
                    "send",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "size-message",
                    0
                  ],
                  "destination": [
                    "send",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "width-message",
                    0
                  ],
                  "destination": [
                    "send",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "key",
                    0
                  ],
                  "destination": [
                    "key-limit",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "key-limit",
                    0
                  ],
                  "destination": [
                    "speed",
                    1
                  ]
                }
              }
            ]
          },
          "numinlets": 0,
          "numoutlets": 0,
          "outlettype": []
        }
      },
      {
        "box": {
          "id": "motion",
          "maxclass": "newobj",
          "patching_rect": [
            375,
            816,
            320,
            22
          ],
          "text": "p automatic-motion-and-pressure",
          "patcher": {
            "fileversion": 1,
            "rect": [
              80,
              80,
              1350,
              900
            ],
            "default_fontname": "Arial",
            "default_fontsize": 13.0,
            "boxes": [
              {
                "box": {
                  "id": "run",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    90,
                    220,
                    22
                  ],
                  "text": "r #0-dkst-run"
                }
              },
              {
                "box": {
                  "id": "run-order",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    140,
                    350,
                    22
                  ],
                  "text": "t i i"
                }
              },
              {
                "box": {
                  "id": "start",
                  "maxclass": "newobj",
                  "patching_rect": [
                    400,
                    140,
                    220,
                    22
                  ],
                  "text": "sel 1"
                }
              },
              {
                "box": {
                  "id": "phase",
                  "maxclass": "message",
                  "patching_rect": [
                    400,
                    190,
                    100,
                    22
                  ],
                  "text": "0.25"
                }
              },
              {
                "box": {
                  "id": "slow",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    240,
                    230,
                    22
                  ],
                  "text": "cycle~ 0.033"
                }
              },
              {
                "box": {
                  "id": "slow-amount",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    295,
                    220,
                    22
                  ],
                  "text": "*~ 0.08"
                }
              },
              {
                "box": {
                  "id": "second",
                  "maxclass": "newobj",
                  "patching_rect": [
                    300,
                    240,
                    230,
                    22
                  ],
                  "text": "cycle~ 0.071"
                }
              },
              {
                "box": {
                  "id": "second-amount",
                  "maxclass": "newobj",
                  "patching_rect": [
                    300,
                    295,
                    220,
                    22
                  ],
                  "text": "*~ 0.025"
                }
              },
              {
                "box": {
                  "id": "sum",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    350,
                    220,
                    22
                  ],
                  "text": "+~"
                }
              },
              {
                "box": {
                  "id": "centre",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    405,
                    220,
                    22
                  ],
                  "text": "+~ 0.5"
                }
              },
              {
                "box": {
                  "id": "metro",
                  "maxclass": "newobj",
                  "patching_rect": [
                    400,
                    350,
                    220,
                    22
                  ],
                  "text": "metro 40"
                }
              },
              {
                "box": {
                  "id": "snapshot",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    465,
                    220,
                    22
                  ],
                  "text": "snapshot~"
                }
              },
              {
                "box": {
                  "id": "limit",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    525,
                    220,
                    22
                  ],
                  "text": "clip 0. 1."
                }
              },
              {
                "box": {
                  "id": "position-send",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    585,
                    250,
                    22
                  ],
                  "text": "s #0-dkst-position"
                }
              },
              {
                "box": {
                  "id": "init",
                  "maxclass": "newobj",
                  "patching_rect": [
                    300,
                    525,
                    220,
                    22
                  ],
                  "text": "loadmess 0.5"
                }
              },
              {
                "box": {
                  "id": "pressure",
                  "maxclass": "newobj",
                  "patching_rect": [
                    750,
                    90,
                    250,
                    22
                  ],
                  "text": "r vbs432-sample-pressure"
                }
              },
              {
                "box": {
                  "id": "pressure-clip",
                  "maxclass": "newobj",
                  "patching_rect": [
                    750,
                    140,
                    220,
                    22
                  ],
                  "text": "clip 0. 1."
                }
              },
              {
                "box": {
                  "id": "threshold",
                  "maxclass": "newobj",
                  "patching_rect": [
                    750,
                    205,
                    540,
                    22
                  ],
                  "text": "expr 0.5 * min(1., max(0., ($f1-0.9)/0.1))"
                }
              },
              {
                "box": {
                  "id": "smooth",
                  "maxclass": "newobj",
                  "patching_rect": [
                    750,
                    270,
                    220,
                    22
                  ],
                  "text": "pack f 100"
                }
              },
              {
                "box": {
                  "id": "glide",
                  "maxclass": "newobj",
                  "patching_rect": [
                    750,
                    325,
                    220,
                    22
                  ],
                  "text": "line 0. 10"
                }
              },
              {
                "box": {
                  "id": "bend-send",
                  "maxclass": "newobj",
                  "patching_rect": [
                    750,
                    385,
                    250,
                    22
                  ],
                  "text": "s #0-dkst-bend"
                }
              },
              {
                "box": {
                  "id": "cents",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1000,
                    385,
                    220,
                    22
                  ],
                  "text": "* 100."
                }
              },
              {
                "box": {
                  "id": "cents-send",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1000,
                    445,
                    290,
                    22
                  ],
                  "text": "s #0-dkst-bend-cents"
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "run",
                    0
                  ],
                  "destination": [
                    "run-order",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "run-order",
                    1
                  ],
                  "destination": [
                    "start",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "start",
                    0
                  ],
                  "destination": [
                    "phase",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "slow",
                    0
                  ],
                  "destination": [
                    "slow-amount",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "phase",
                    0
                  ],
                  "destination": [
                    "slow",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "second",
                    0
                  ],
                  "destination": [
                    "second-amount",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "phase",
                    0
                  ],
                  "destination": [
                    "second",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "slow-amount",
                    0
                  ],
                  "destination": [
                    "sum",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "second-amount",
                    0
                  ],
                  "destination": [
                    "sum",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "sum",
                    0
                  ],
                  "destination": [
                    "centre",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "run-order",
                    0
                  ],
                  "destination": [
                    "metro",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "centre",
                    0
                  ],
                  "destination": [
                    "snapshot",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "metro",
                    0
                  ],
                  "destination": [
                    "snapshot",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "snapshot",
                    0
                  ],
                  "destination": [
                    "limit",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "limit",
                    0
                  ],
                  "destination": [
                    "position-send",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "init",
                    0
                  ],
                  "destination": [
                    "position-send",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "pressure",
                    0
                  ],
                  "destination": [
                    "pressure-clip",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "pressure-clip",
                    0
                  ],
                  "destination": [
                    "threshold",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "threshold",
                    0
                  ],
                  "destination": [
                    "smooth",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "smooth",
                    0
                  ],
                  "destination": [
                    "glide",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "glide",
                    0
                  ],
                  "destination": [
                    "bend-send",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "glide",
                    0
                  ],
                  "destination": [
                    "cents",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "cents",
                    0
                  ],
                  "destination": [
                    "cents-send",
                    0
                  ]
                }
              }
            ]
          },
          "numinlets": 0,
          "numoutlets": 0,
          "outlettype": []
        }
      },
      {
        "box": {
          "id": "engine",
          "maxclass": "newobj",
          "patching_rect": [
            305,
            652,
            280,
            22
          ],
          "text": "p granular-engine",
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 9,
              "minor": 0,
              "revision": 0,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              60,
              70,
              1120,
              715
            ],
            "default_fontsize": 13.0,
            "default_fontname": "Arial",
            "boxes": [
              {
                "box": {
                  "id": "commands",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    30,
                    300,
                    22
                  ],
                  "text": "r #0-dkst-player"
                }
              },
              {
                "box": {
                  "id": "player",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    85,
                    585,
                    45
                  ],
                  "text": "dk.concatplayer~ @voices 8 @window hann @width 50 @loudnesscomp 0 @pitchcomp 0"
                }
              },
              {
                "box": {
                  "id": "grain",
                  "maxclass": "newobj",
                  "patching_rect": [
                    645,
                    30,
                    180,
                    22
                  ],
                  "text": "r #0-dkst-grain"
                }
              },
              {
                "box": {
                  "id": "rate",
                  "maxclass": "newobj",
                  "patching_rect": [
                    880,
                    30,
                    180,
                    22
                  ],
                  "text": "r #0-dkst-rate"
                }
              },
              {
                "box": {
                  "id": "overlap",
                  "maxclass": "newobj",
                  "patching_rect": [
                    645,
                    76,
                    254,
                    22
                  ],
                  "text": "pak 180. 30."
                }
              },
              {
                "box": {
                  "id": "normal",
                  "maxclass": "newobj",
                  "patching_rect": [
                    645,
                    122,
                    440,
                    22
                  ],
                  "text": "expr 0.8 / sqrt(max(1., $f1*$f2/1000.))"
                }
              },
              {
                "box": {
                  "id": "norm-pack",
                  "maxclass": "newobj",
                  "patching_rect": [
                    645,
                    168,
                    150,
                    22
                  ],
                  "text": "pack f 80"
                }
              },
              {
                "box": {
                  "id": "norm-line",
                  "maxclass": "newobj",
                  "patching_rect": [
                    645,
                    214,
                    150,
                    22
                  ],
                  "text": "line~ 0.35"
                }
              },
              {
                "box": {
                  "id": "drive",
                  "maxclass": "newobj",
                  "patching_rect": [
                    875,
                    230,
                    180,
                    22
                  ],
                  "text": "r #0-dkst-drive"
                }
              },
              {
                "box": {
                  "id": "drive-pack",
                  "maxclass": "newobj",
                  "patching_rect": [
                    875,
                    276,
                    150,
                    22
                  ],
                  "text": "pack f 80"
                }
              },
              {
                "box": {
                  "id": "drive-line",
                  "maxclass": "newobj",
                  "patching_rect": [
                    875,
                    322,
                    150,
                    22
                  ],
                  "text": "line~ 1."
                }
              },
              {
                "box": {
                  "id": "trim",
                  "maxclass": "newobj",
                  "patching_rect": [
                    645,
                    376,
                    180,
                    22
                  ],
                  "text": "r #0-dkst-trim"
                }
              },
              {
                "box": {
                  "id": "trim-pack",
                  "maxclass": "newobj",
                  "patching_rect": [
                    645,
                    422,
                    150,
                    22
                  ],
                  "text": "pack f 80"
                }
              },
              {
                "box": {
                  "id": "trim-line",
                  "maxclass": "newobj",
                  "patching_rect": [
                    645,
                    468,
                    150,
                    22
                  ],
                  "text": "line~ 1."
                }
              },
              {
                "box": {
                  "id": "normal0",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    270,
                    190,
                    22
                  ],
                  "text": "*~"
                }
              },
              {
                "box": {
                  "id": "drive0",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    375,
                    190,
                    22
                  ],
                  "text": "*~"
                }
              },
              {
                "box": {
                  "id": "saturate0",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    433,
                    190,
                    22
                  ],
                  "text": "overdrive~ 2."
                }
              },
              {
                "box": {
                  "id": "trim0",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    525,
                    190,
                    22
                  ],
                  "text": "*~"
                }
              },
              {
                "box": {
                  "id": "normal1",
                  "maxclass": "newobj",
                  "patching_rect": [
                    330,
                    270,
                    190,
                    22
                  ],
                  "text": "*~"
                }
              },
              {
                "box": {
                  "id": "drive1",
                  "maxclass": "newobj",
                  "patching_rect": [
                    330,
                    375,
                    190,
                    22
                  ],
                  "text": "*~"
                }
              },
              {
                "box": {
                  "id": "saturate1",
                  "maxclass": "newobj",
                  "patching_rect": [
                    330,
                    433,
                    190,
                    22
                  ],
                  "text": "overdrive~ 2."
                }
              },
              {
                "box": {
                  "id": "trim1",
                  "maxclass": "newobj",
                  "patching_rect": [
                    330,
                    525,
                    190,
                    22
                  ],
                  "text": "*~"
                }
              },
              {
                "box": {
                  "id": "limiter",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    588,
                    324,
                    22
                  ],
                  "text": "limi~ 2 @threshold -3. @release 100. @dcblock 1"
                }
              },
              {
                "box": {
                  "id": "out0",
                  "maxclass": "outlet",
                  "patching_rect": [
                    25,
                    650,
                    30,
                    22
                  ]
                }
              },
              {
                "box": {
                  "id": "out1",
                  "maxclass": "outlet",
                  "patching_rect": [
                    330,
                    650,
                    30,
                    22
                  ]
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "commands",
                    0
                  ],
                  "destination": [
                    "player",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "grain",
                    0
                  ],
                  "destination": [
                    "overlap",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "rate",
                    0
                  ],
                  "destination": [
                    "overlap",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "overlap",
                    0
                  ],
                  "destination": [
                    "normal",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "normal",
                    0
                  ],
                  "destination": [
                    "norm-pack",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "norm-pack",
                    0
                  ],
                  "destination": [
                    "norm-line",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "drive",
                    0
                  ],
                  "destination": [
                    "drive-pack",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "drive-pack",
                    0
                  ],
                  "destination": [
                    "drive-line",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "trim",
                    0
                  ],
                  "destination": [
                    "trim-pack",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "trim-pack",
                    0
                  ],
                  "destination": [
                    "trim-line",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "player",
                    0
                  ],
                  "destination": [
                    "normal0",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "norm-line",
                    0
                  ],
                  "destination": [
                    "normal0",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "normal0",
                    0
                  ],
                  "destination": [
                    "drive0",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "drive-line",
                    0
                  ],
                  "destination": [
                    "drive0",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "drive0",
                    0
                  ],
                  "destination": [
                    "saturate0",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "saturate0",
                    0
                  ],
                  "destination": [
                    "trim0",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "trim-line",
                    0
                  ],
                  "destination": [
                    "trim0",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "player",
                    1
                  ],
                  "destination": [
                    "normal1",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "norm-line",
                    0
                  ],
                  "destination": [
                    "normal1",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "normal1",
                    0
                  ],
                  "destination": [
                    "drive1",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "drive-line",
                    0
                  ],
                  "destination": [
                    "drive1",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "drive1",
                    0
                  ],
                  "destination": [
                    "saturate1",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "saturate1",
                    0
                  ],
                  "destination": [
                    "trim1",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "trim-line",
                    0
                  ],
                  "destination": [
                    "trim1",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "trim0",
                    0
                  ],
                  "destination": [
                    "limiter",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "trim1",
                    0
                  ],
                  "destination": [
                    "limiter",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "limiter",
                    0
                  ],
                  "destination": [
                    "out0",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "limiter",
                    1
                  ],
                  "destination": [
                    "out1",
                    0
                  ]
                }
              }
            ]
          },
          "numinlets": 0,
          "numoutlets": 2,
          "outlettype": [
            "signal",
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "gain0",
          "maxclass": "newobj",
          "patching_rect": [
            25,
            710,
            200,
            22
          ],
          "text": "*~"
        }
      },
      {
        "box": {
          "id": "out0",
          "maxclass": "newobj",
          "patching_rect": [
            25,
            765,
            150,
            22
          ],
          "text": "out~ 1"
        }
      },
      {
        "box": {
          "id": "gain1",
          "maxclass": "newobj",
          "patching_rect": [
            343,
            710,
            200,
            22
          ],
          "text": "*~"
        }
      },
      {
        "box": {
          "id": "out1",
          "maxclass": "newobj",
          "patching_rect": [
            343,
            765,
            150,
            22
          ],
          "text": "out~ 2"
        }
      },
      {
        "box": {
          "id": "preset",
          "maxclass": "newobj",
          "patching_rect": [
            1140,
            700,
            320,
            22
          ],
          "text": "p fixed-preset",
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
            "rect": [
              80,
              80,
              1400,
              700
            ],
            "default_fontsize": 13.0,
            "boxes": [
              {
                "box": {
                  "id": "in",
                  "maxclass": "inlet",
                  "patching_rect": [
                    25,
                    75,
                    30,
                    30
                  ],
                  "numinlets": 0,
                  "numoutlets": 1
                }
              },
              {
                "box": {
                  "id": "sel",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    130,
                    1140,
                    22
                  ],
                  "text": "sel 1 2 3 4 5 6 7"
                }
              },
              {
                "box": {
                  "id": "p0",
                  "maxclass": "message",
                  "patching_rect": [
                    25,
                    220,
                    315,
                    50
                  ],
                  "text": "vbs432-sample-1 180 30 0.08 1.25 50 1.0"
                }
              },
              {
                "box": {
                  "id": "p1",
                  "maxclass": "message",
                  "patching_rect": [
                    355,
                    220,
                    315,
                    50
                  ],
                  "text": "vbs432-sample-2 150 25 0.12 2.4 40 1.0"
                }
              },
              {
                "box": {
                  "id": "p2",
                  "maxclass": "message",
                  "patching_rect": [
                    685,
                    220,
                    315,
                    50
                  ],
                  "text": "vbs432-sample-3 125 15 0.35 1.65 60 1.0"
                }
              },
              {
                "box": {
                  "id": "p3",
                  "maxclass": "message",
                  "patching_rect": [
                    1015,
                    220,
                    315,
                    50
                  ],
                  "text": "vbs432-sample-4 130 12 0.24 1.2 55 1.0"
                }
              },
              {
                "box": {
                  "id": "p4",
                  "maxclass": "message",
                  "patching_rect": [
                    25,
                    295,
                    315,
                    50
                  ],
                  "text": "vbs432-sample-5 90 9 0.55 2.8 45 1.0"
                }
              },
              {
                "box": {
                  "id": "unpack",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    400,
                    1200,
                    22
                  ],
                  "text": "unpack s f f f f f f"
                }
              },
              {
                "box": {
                  "id": "s0",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    470,
                    185,
                    22
                  ],
                  "text": "s #0-dkst-buffer"
                }
              },
              {
                "box": {
                  "id": "s1",
                  "maxclass": "newobj",
                  "patching_rect": [
                    220,
                    470,
                    185,
                    22
                  ],
                  "text": "s #0-dkst-grain"
                }
              },
              {
                "box": {
                  "id": "s2",
                  "maxclass": "newobj",
                  "patching_rect": [
                    415,
                    470,
                    185,
                    22
                  ],
                  "text": "s #0-dkst-rate"
                }
              },
              {
                "box": {
                  "id": "s3",
                  "maxclass": "newobj",
                  "patching_rect": [
                    610,
                    470,
                    185,
                    22
                  ],
                  "text": "s #0-dkst-variation"
                }
              },
              {
                "box": {
                  "id": "s4",
                  "maxclass": "newobj",
                  "patching_rect": [
                    805,
                    470,
                    185,
                    22
                  ],
                  "text": "s #0-dkst-drive"
                }
              },
              {
                "box": {
                  "id": "s5",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1000,
                    470,
                    185,
                    22
                  ],
                  "text": "s #0-dkst-width"
                }
              },
              {
                "box": {
                  "id": "s6",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1195,
                    470,
                    185,
                    22
                  ],
                  "text": "s #0-dkst-trim"
                }
              },
              {
                "box": {
                  "id": "p5",
                  "maxclass": "message",
                  "patching_rect": [
                    355,
                    295,
                    315,
                    22
                  ],
                  "text": "vbs432-sample-6 45 35 0.18 1.0 55 1.0"
                }
              },
              {
                "box": {
                  "id": "p6",
                  "maxclass": "message",
                  "patching_rect": [
                    685,
                    295,
                    315,
                    22
                  ],
                  "text": "vbs432-sample-7 220 30 0.10 1.0 55 1.0"
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "in",
                    0
                  ],
                  "destination": [
                    "sel",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "sel",
                    0
                  ],
                  "destination": [
                    "p0",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "sel",
                    1
                  ],
                  "destination": [
                    "p1",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "sel",
                    2
                  ],
                  "destination": [
                    "p2",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "sel",
                    3
                  ],
                  "destination": [
                    "p3",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "sel",
                    4
                  ],
                  "destination": [
                    "p4",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "p0",
                    0
                  ],
                  "destination": [
                    "unpack",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "p1",
                    0
                  ],
                  "destination": [
                    "unpack",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "p2",
                    0
                  ],
                  "destination": [
                    "unpack",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "p3",
                    0
                  ],
                  "destination": [
                    "unpack",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "p4",
                    0
                  ],
                  "destination": [
                    "unpack",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "unpack",
                    0
                  ],
                  "destination": [
                    "s0",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "unpack",
                    1
                  ],
                  "destination": [
                    "s1",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "unpack",
                    2
                  ],
                  "destination": [
                    "s2",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "unpack",
                    3
                  ],
                  "destination": [
                    "s3",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "unpack",
                    4
                  ],
                  "destination": [
                    "s4",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "unpack",
                    5
                  ],
                  "destination": [
                    "s5",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "unpack",
                    6
                  ],
                  "destination": [
                    "s6",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "sel",
                    5
                  ],
                  "destination": [
                    "p5",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "p5",
                    0
                  ],
                  "destination": [
                    "unpack",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "sel",
                    6
                  ],
                  "destination": [
                    "p6",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "p6",
                    0
                  ],
                  "destination": [
                    "unpack",
                    0
                  ]
                }
              }
            ]
          },
          "numinlets": 1,
          "numoutlets": 0,
          "outlettype": []
        }
      },
      {
        "box": {
          "id": "load",
          "maxclass": "newobj",
          "patching_rect": [
            1200,
            260,
            160,
            22
          ],
          "text": "loadbang"
        }
      },
      {
        "box": {
          "id": "init",
          "maxclass": "newobj",
          "patching_rect": [
            1200,
            315,
            160,
            22
          ],
          "text": "t b b"
        }
      },
      {
        "box": {
          "id": "init-mute",
          "maxclass": "message",
          "patching_rect": [
            1200,
            370,
            120,
            22
          ],
          "text": "mute 1"
        }
      },
      {
        "box": {
          "id": "gain-change",
          "maxclass": "newobj",
          "patching_rect": [
            25,
            280,
            250,
            22
          ],
          "text": "change 0."
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "source": [
            "in",
            0
          ],
          "destination": [
            "clip",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "clip",
            0
          ],
          "destination": [
            "weight-order",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "weight-order",
            0
          ],
          "destination": [
            "gain-target",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "gain-target",
            0
          ],
          "destination": [
            "gain-change",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "gain-pack",
            0
          ],
          "destination": [
            "gain-line",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "weight-order",
            1
          ],
          "destination": [
            "active",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "active",
            0
          ],
          "destination": [
            "change",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "change",
            0
          ],
          "destination": [
            "select",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "select",
            0
          ],
          "destination": [
            "off-delay",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "off-delay",
            0
          ],
          "destination": [
            "sleep",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "sleep",
            1
          ],
          "destination": [
            "stop",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "stop",
            0
          ],
          "destination": [
            "run",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "sleep",
            0
          ],
          "destination": [
            "mute",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "mute",
            0
          ],
          "destination": [
            "poly",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "select",
            1
          ],
          "destination": [
            "wake",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "wake",
            2
          ],
          "destination": [
            "cancel",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "cancel",
            0
          ],
          "destination": [
            "off-delay",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "wake",
            1
          ],
          "destination": [
            "unmute",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "unmute",
            0
          ],
          "destination": [
            "poly",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "wake",
            0
          ],
          "destination": [
            "start",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "start",
            0
          ],
          "destination": [
            "run",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "engine",
            0
          ],
          "destination": [
            "gain0",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "gain-line",
            0
          ],
          "destination": [
            "gain0",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "gain0",
            0
          ],
          "destination": [
            "out0",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "engine",
            1
          ],
          "destination": [
            "gain1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "gain-line",
            0
          ],
          "destination": [
            "gain1",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "gain1",
            0
          ],
          "destination": [
            "out1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "load",
            0
          ],
          "destination": [
            "init",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "init",
            1
          ],
          "destination": [
            "poly",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "init",
            0
          ],
          "destination": [
            "init-mute",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "init-mute",
            0
          ],
          "destination": [
            "poly",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "poly",
            0
          ],
          "destination": [
            "preset",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "gain-change",
            0
          ],
          "destination": [
            "gain-pack",
            0
          ]
        }
      }
    ]
  }
}
