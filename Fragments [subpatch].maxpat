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
    "description": "Plays a selected fragment from the live recording buffer.",
    "rect": [
      80,
      80,
      980,
      930
    ],
    "boxes": [
      {
        "box": {
          "id": "in",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            30,
            55,
            30,
            30
          ],
          "saved_object_attributes": {
            "attr_comment": "",
            "c": ""
          },
          "text": "in 1"
        }
      },
      {
        "box": {
          "id": "sleep",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": [
            "int",
            "int",
            "int"
          ],
          "patching_rect": [
            690,
            290,
            90,
            22
          ],
          "text": "thispoly~"
        }
      },
      {
        "box": {
          "id": "play",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "signal",
            "bang"
          ],
          "patching_rect": [
            30,
            500,
            460,
            22
          ],
          "text": "play~ #1 1 @loopinterp 1 @interptime 3."
        }
      },
      {
        "box": {
          "id": "fade",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "signal",
            "bang"
          ],
          "patching_rect": [
            690,
            500,
            80,
            22
          ],
          "text": "line~"
        }
      },
      {
        "box": {
          "id": "mult",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ],
          "patching_rect": [
            30,
            645,
            65,
            22
          ],
          "text": "*~"
        }
      },
      {
        "box": {
          "id": "gain",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ],
          "patching_rect": [
            30,
            705,
            85,
            22
          ],
          "text": "*~ 0.5"
        }
      },
      {
        "box": {
          "id": "out",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            30,
            765,
            70,
            22
          ],
          "saved_object_attributes": {
            "attr_comment": "",
            "c": ""
          },
          "text": "out~ 1"
        }
      },
      {
        "box": {
          "id": "parameters",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ],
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
              134.0,
              99.0,
              1100.0,
              745.0
            ],
            "boxes": [
              {
                "box": {
                  "id": "unpack",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "float",
                    "float",
                    ""
                  ],
                  "patching_rect": [
                    100.0,
                    140.0,
                    98.4,
                    22.0
                  ],
                  "text": "unpack f f s"
                }
              },
              {
                "box": {
                  "id": "sequence",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "float",
                    "float"
                  ],
                  "patching_rect": [
                    100.0,
                    210.0,
                    55.0,
                    22.0
                  ],
                  "text": "t f f"
                }
              },
              {
                "box": {
                  "id": "duration",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    470.0,
                    210.0,
                    165.4,
                    22.0
                  ],
                  "text": "expr max(40.\\, $f2-$f1)"
                }
              },
              {
                "box": {
                  "id": "length",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 2,
                  "outlettype": [
                    "float",
                    "int"
                  ],
                  "patching_rect": [
                    470.0,
                    320.0,
                    98.4,
                    22.0
                  ],
                  "text": "maximum 600."
                }
              },
              {
                "box": {
                  "id": "sustain",
                  "maxclass": "newobj",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    720.0,
                    265.0,
                    172.1,
                    22.0
                  ],
                  "text": "r vbs432-sustain-ms"
                }
              },
              {
                "box": {
                  "id": "tail",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "float"
                  ],
                  "patching_rect": [
                    470.0,
                    380.0,
                    55.0,
                    22.0
                  ],
                  "text": "- 10."
                }
              },
              {
                "box": {
                  "id": "env2",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    470.0,
                    440.0,
                    118.5,
                    22.0
                  ],
                  "text": "0, 1 5 1 $1 0 5"
                }
              },
              {
                "box": {
                  "id": "pack",
                  "maxclass": "newobj",
                  "numinlets": 3,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    200.0,
                    360.0,
                    85.0,
                    22.0
                  ],
                  "text": "pack f f f"
                }
              },
              {
                "box": {
                  "id": "playmsg",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    200.0,
                    420.0,
                    165.4,
                    22.0
                  ],
                  "text": "loop 0, start $1 $2 $3"
                }
              },
              {
                "box": {
                  "id": "set-source",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    30.0,
                    360.0,
                    91.7,
                    22.0
                  ],
                  "text": "prepend set"
                }
              },
              {
                "box": {
                  "comment": "Slice start, end and source buffer",
                  "id": "port-in-0",
                  "index": 1,
                  "maxclass": "inlet",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    100.0,
                    80.0,
                    25.0,
                    25.0
                  ]
                }
              },
              {
                "box": {
                  "comment": "Buffer selection and loop playback messages",
                  "id": "port-out-0",
                  "index": 1,
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    200.0,
                    540.0,
                    25.0,
                    25.0
                  ]
                }
              },
              {
                "box": {
                  "comment": "Playback envelope",
                  "id": "port-out-1",
                  "index": 2,
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    470.0,
                    540.0,
                    25.0,
                    25.0
                  ]
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "destination": [
                    "length",
                    0
                  ],
                  "order": 0,
                  "source": [
                    "duration",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "pack",
                    2
                  ],
                  "order": 1,
                  "source": [
                    "duration",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "port-out-1",
                    0
                  ],
                  "source": [
                    "env2",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "tail",
                    0
                  ],
                  "source": [
                    "length",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "playmsg",
                    0
                  ],
                  "source": [
                    "pack",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "port-out-0",
                    0
                  ],
                  "source": [
                    "playmsg",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "unpack",
                    0
                  ],
                  "source": [
                    "port-in-0",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "duration",
                    0
                  ],
                  "source": [
                    "sequence",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "pack",
                    0
                  ],
                  "source": [
                    "sequence",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "port-out-0",
                    0
                  ],
                  "source": [
                    "set-source",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "length",
                    1
                  ],
                  "source": [
                    "sustain",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "env2",
                    0
                  ],
                  "source": [
                    "tail",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "duration",
                    1
                  ],
                  "order": 0,
                  "source": [
                    "unpack",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "pack",
                    1
                  ],
                  "order": 1,
                  "source": [
                    "unpack",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "sequence",
                    0
                  ],
                  "source": [
                    "unpack",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "set-source",
                    0
                  ],
                  "source": [
                    "unpack",
                    2
                  ]
                }
              }
            ]
          },
          "patching_rect": [
            30,
            290,
            170,
            22
          ],
          "text": "p slice-timing"
        }
      },
      {
        "box": {
          "id": "lifecycle",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 4,
          "outlettype": [
            "",
            "",
            "",
            ""
          ],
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
              70.0,
              70.0,
              1100.0,
              850.0
            ],
            "boxes": [
              {
                "box": {
                  "id": "route",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    ""
                  ],
                  "patching_rect": [
                    80.0,
                    135.0,
                    85.0,
                    22.0
                  ],
                  "text": "route stop"
                }
              },
              {
                "box": {
                  "id": "start",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    "bang"
                  ],
                  "patching_rect": [
                    80.0,
                    440.0,
                    55.0,
                    22.0
                  ],
                  "text": "t l b"
                }
              },
              {
                "box": {
                  "id": "wake",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    270.0,
                    495.0,
                    78.30000000000001,
                    22.0
                  ],
                  "text": "mute 0, 1"
                }
              },
              {
                "box": {
                  "id": "stopfade",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    700.0,
                    330.0,
                    55.0,
                    22.0
                  ],
                  "text": "0 25"
                }
              },
              {
                "box": {
                  "id": "done",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    700.0,
                    550.0,
                    55.0,
                    22.0
                  ],
                  "text": "stop"
                }
              },
              {
                "box": {
                  "id": "sleepmsg",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    850.0,
                    550.0,
                    78.30000000000001,
                    22.0
                  ],
                  "text": "0, mute 1"
                }
              },
              {
                "box": {
                  "id": "init",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    850.0,
                    610.0,
                    118.5,
                    22.0
                  ],
                  "text": "loadmess mute 1"
                }
              },
              {
                "box": {
                  "id": "reserve-order",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 4,
                  "outlettype": [
                    "bang",
                    "bang",
                    "",
                    "bang"
                  ],
                  "patching_rect": [
                    80.0,
                    205.0,
                    78.30000000000001,
                    22.0
                  ],
                  "text": "t b b l b"
                }
              },
              {
                "box": {
                  "id": "reserve",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    380.0,
                    265.0,
                    55.0,
                    22.0
                  ],
                  "text": "1"
                }
              },
              {
                "box": {
                  "id": "pending",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    ""
                  ],
                  "patching_rect": [
                    80.0,
                    385.0,
                    58.2,
                    22.0
                  ],
                  "text": "zl.reg"
                }
              },
              {
                "box": {
                  "id": "close-end",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    510.0,
                    265.0,
                    55.0,
                    22.0
                  ],
                  "text": "0"
                }
              },
              {
                "box": {
                  "id": "completion",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    700.0,
                    495.0,
                    71.6,
                    22.0
                  ],
                  "text": "gate 1 1"
                }
              },
              {
                "box": {
                  "id": "fade-old",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    250.0,
                    265.0,
                    55.0,
                    22.0
                  ],
                  "text": "0 5"
                }
              },
              {
                "box": {
                  "id": "wait",
                  "maxclass": "newobj",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "bang"
                  ],
                  "patching_rect": [
                    80.0,
                    330.0,
                    64.9,
                    22.0
                  ],
                  "text": "delay 6"
                }
              },
              {
                "box": {
                  "id": "open-end",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    450.0,
                    495.0,
                    55.0,
                    22.0
                  ],
                  "text": "1"
                }
              },
              {
                "box": {
                  "id": "stop-order",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "outlettype": [
                    "bang",
                    "bang",
                    "bang"
                  ],
                  "patching_rect": [
                    700.0,
                    135.0,
                    64.9,
                    22.0
                  ],
                  "text": "t b b b"
                }
              },
              {
                "box": {
                  "id": "cancel-pending",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    700.0,
                    205.0,
                    55.0,
                    22.0
                  ],
                  "text": "stop"
                }
              },
              {
                "box": {
                  "id": "stop-wake",
                  "maxclass": "message",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    850.0,
                    265.0,
                    58.2,
                    22.0
                  ],
                  "text": "mute 0"
                }
              },
              {
                "box": {
                  "comment": "Incoming note or stop",
                  "id": "port-in-0",
                  "index": 1,
                  "maxclass": "inlet",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    80.0,
                    80.0,
                    25.0,
                    25.0
                  ]
                }
              },
              {
                "box": {
                  "comment": "Envelope finished",
                  "id": "port-in-1",
                  "index": 2,
                  "maxclass": "inlet",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    "bang"
                  ],
                  "patching_rect": [
                    700.0,
                    440.0,
                    25.0,
                    25.0
                  ]
                }
              },
              {
                "box": {
                  "comment": "Prepared slice note",
                  "id": "port-out-0",
                  "index": 1,
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    80.0,
                    720.0,
                    25.0,
                    25.0
                  ]
                }
              },
              {
                "box": {
                  "comment": "Stop buffer player",
                  "id": "port-out-1",
                  "index": 2,
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    270.0,
                    720.0,
                    25.0,
                    25.0
                  ]
                }
              },
              {
                "box": {
                  "comment": "Fade / stop envelope",
                  "id": "port-out-2",
                  "index": 3,
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    460.0,
                    720.0,
                    25.0,
                    25.0
                  ]
                }
              },
              {
                "box": {
                  "comment": "Voice busy and mute state",
                  "id": "port-out-3",
                  "index": 4,
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    850.0,
                    720.0,
                    25.0,
                    25.0
                  ]
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "destination": [
                    "wait",
                    0
                  ],
                  "source": [
                    "cancel-pending",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "completion",
                    0
                  ],
                  "source": [
                    "close-end",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "done",
                    0
                  ],
                  "order": 1,
                  "source": [
                    "completion",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "sleepmsg",
                    0
                  ],
                  "order": 0,
                  "source": [
                    "completion",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "port-out-1",
                    0
                  ],
                  "source": [
                    "done",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "port-out-2",
                    0
                  ],
                  "source": [
                    "fade-old",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "port-out-3",
                    0
                  ],
                  "source": [
                    "init",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "completion",
                    0
                  ],
                  "source": [
                    "open-end",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "start",
                    0
                  ],
                  "source": [
                    "pending",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "route",
                    0
                  ],
                  "source": [
                    "port-in-0",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "completion",
                    1
                  ],
                  "source": [
                    "port-in-1",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "port-out-3",
                    0
                  ],
                  "source": [
                    "reserve",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "close-end",
                    0
                  ],
                  "order": 0,
                  "source": [
                    "reserve-order",
                    3
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "fade-old",
                    0
                  ],
                  "source": [
                    "reserve-order",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "pending",
                    1
                  ],
                  "source": [
                    "reserve-order",
                    2
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "reserve",
                    0
                  ],
                  "order": 1,
                  "source": [
                    "reserve-order",
                    3
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "wait",
                    0
                  ],
                  "source": [
                    "reserve-order",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "reserve-order",
                    0
                  ],
                  "source": [
                    "route",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "stop-order",
                    0
                  ],
                  "source": [
                    "route",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "port-out-3",
                    0
                  ],
                  "source": [
                    "sleepmsg",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "open-end",
                    0
                  ],
                  "order": 0,
                  "source": [
                    "start",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "port-out-0",
                    0
                  ],
                  "source": [
                    "start",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "wake",
                    0
                  ],
                  "order": 1,
                  "source": [
                    "start",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "cancel-pending",
                    0
                  ],
                  "source": [
                    "stop-order",
                    2
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "open-end",
                    0
                  ],
                  "order": 1,
                  "source": [
                    "stop-order",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "stop-wake",
                    0
                  ],
                  "order": 0,
                  "source": [
                    "stop-order",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "stopfade",
                    0
                  ],
                  "source": [
                    "stop-order",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "port-out-3",
                    0
                  ],
                  "source": [
                    "stop-wake",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "port-out-2",
                    0
                  ],
                  "source": [
                    "stopfade",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "pending",
                    0
                  ],
                  "source": [
                    "wait",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "destination": [
                    "port-out-3",
                    0
                  ],
                  "source": [
                    "wake",
                    0
                  ]
                }
              }
            ]
          },
          "patching_rect": [
            30,
            180,
            170,
            22
          ],
          "text": "p note-lifecycle"
        }
      },
      {
        "box": {
          "id": "input-order",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            105,
            90,
            22
          ],
          "text": "t l b"
        }
      },
      {
        "box": {
          "id": "repeat",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            400,
            185,
            22
          ],
          "text": "p fragment-repeat",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ],
          "patcher": {
            "fileversion": 1,
            "rect": [
              80,
              80,
              1150,
              800
            ],
            "default_fontsize": 13.0,
            "boxes": [
              {
                "box": {
                  "id": "in",
                  "maxclass": "inlet",
                  "patching_rect": [
                    30,
                    70,
                    30,
                    30
                  ],
                  "index": 1
                }
              },
              {
                "box": {
                  "id": "cancel-in",
                  "maxclass": "inlet",
                  "patching_rect": [
                    850,
                    70,
                    30,
                    30
                  ],
                  "index": 2,
                  "comment": "Cancel scheduled repeats before stealing this voice"
                }
              },
              {
                "box": {
                  "id": "route",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30,
                    125,
                    200,
                    22
                  ],
                  "text": "route start stop"
                }
              },
              {
                "box": {
                  "id": "start-order",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30,
                    185,
                    170,
                    22
                  ],
                  "text": "t b l l b"
                }
              },
              {
                "box": {
                  "id": "duration-unpack",
                  "maxclass": "newobj",
                  "patching_rect": [
                    320,
                    240,
                    160,
                    22
                  ],
                  "text": "unpack f f f"
                }
              },
              {
                "box": {
                  "id": "duration",
                  "maxclass": "newobj",
                  "patching_rect": [
                    320,
                    300,
                    90,
                    22
                  ],
                  "text": "f 40."
                }
              },
              {
                "box": {
                  "id": "stored",
                  "maxclass": "newobj",
                  "patching_rect": [
                    160,
                    365,
                    100,
                    22
                  ],
                  "text": "zl.reg"
                }
              },
              {
                "box": {
                  "id": "cycle",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30,
                    300,
                    100,
                    22
                  ],
                  "text": "t b b b"
                }
              },
              {
                "box": {
                  "id": "gap",
                  "maxclass": "newobj",
                  "patching_rect": [
                    540,
                    185,
                    260,
                    22
                  ],
                  "text": "r vbs432-repeat-gap-ms"
                }
              },
              {
                "box": {
                  "id": "gap-clip",
                  "maxclass": "newobj",
                  "patching_rect": [
                    540,
                    240,
                    160,
                    22
                  ],
                  "text": "clip 0. 1000."
                }
              },
              {
                "box": {
                  "id": "interval",
                  "maxclass": "newobj",
                  "patching_rect": [
                    540,
                    365,
                    110,
                    22
                  ],
                  "text": "+ 50."
                }
              },
              {
                "box": {
                  "id": "delay",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30,
                    510,
                    110,
                    22
                  ],
                  "text": "delay 220"
                }
              },
              {
                "box": {
                  "id": "cancel",
                  "maxclass": "message",
                  "patching_rect": [
                    850,
                    300,
                    70,
                    22
                  ],
                  "text": "stop"
                }
              },
              {
                "box": {
                  "id": "stop-player",
                  "maxclass": "message",
                  "patching_rect": [
                    1010,
                    300,
                    70,
                    22
                  ],
                  "text": "stop"
                }
              },
              {
                "box": {
                  "id": "start-message",
                  "maxclass": "newobj",
                  "patching_rect": [
                    160,
                    430,
                    150,
                    22
                  ],
                  "text": "prepend start"
                }
              },
              {
                "box": {
                  "id": "edge-length",
                  "maxclass": "newobj",
                  "patching_rect": [
                    320,
                    365,
                    100,
                    22
                  ],
                  "text": "- 10."
                }
              },
              {
                "box": {
                  "id": "edge-message",
                  "maxclass": "message",
                  "patching_rect": [
                    320,
                    430,
                    200,
                    22
                  ],
                  "text": "0, 1 5 1 $1 0 5"
                }
              },
              {
                "box": {
                  "id": "out",
                  "maxclass": "outlet",
                  "patching_rect": [
                    160,
                    610,
                    30,
                    30
                  ],
                  "index": 1,
                  "comment": "Original-rate one-shot playback commands"
                }
              },
              {
                "box": {
                  "id": "edge-out",
                  "maxclass": "outlet",
                  "patching_rect": [
                    320,
                    610,
                    30,
                    30
                  ],
                  "index": 2,
                  "comment": "Short fade at each fragment edge"
                }
              },
              {
                "box": {
                  "id": "mode",
                  "maxclass": "newobj",
                  "patching_rect": [
                    850,
                    125,
                    250,
                    22
                  ],
                  "text": "r vbs432-clock-mode"
                }
              },
              {
                "box": {
                  "id": "free",
                  "maxclass": "newobj",
                  "patching_rect": [
                    850,
                    185,
                    80,
                    22
                  ],
                  "text": "== 0"
                }
              },
              {
                "box": {
                  "id": "free-change",
                  "maxclass": "newobj",
                  "patching_rect": [
                    850,
                    240,
                    100,
                    22
                  ],
                  "text": "t i b"
                }
              },
              {
                "box": {
                  "id": "repeat-gate",
                  "maxclass": "newobj",
                  "patching_rect": [
                    30,
                    430,
                    110,
                    22
                  ],
                  "text": "gate 1 1"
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
                    "route",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "route",
                    0
                  ],
                  "destination": [
                    "start-order",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "route",
                    1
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
                    "route",
                    1
                  ],
                  "destination": [
                    "stop-player",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "route",
                    2
                  ],
                  "destination": [
                    "out",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "cancel-in",
                    0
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
                    "delay",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "stop-player",
                    0
                  ],
                  "destination": [
                    "out",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "start-order",
                    3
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
                    "start-order",
                    2
                  ],
                  "destination": [
                    "duration-unpack",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "start-order",
                    1
                  ],
                  "destination": [
                    "stored",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "start-order",
                    0
                  ],
                  "destination": [
                    "cycle",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "duration-unpack",
                    2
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
                    "cycle",
                    2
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
                    "interval",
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
                    "delay",
                    1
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
                    "edge-length",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "edge-length",
                    0
                  ],
                  "destination": [
                    "edge-message",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "edge-message",
                    0
                  ],
                  "destination": [
                    "edge-out",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "cycle",
                    1
                  ],
                  "destination": [
                    "stored",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "stored",
                    0
                  ],
                  "destination": [
                    "start-message",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "start-message",
                    0
                  ],
                  "destination": [
                    "out",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "delay",
                    0
                  ],
                  "destination": [
                    "cycle",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "gap",
                    0
                  ],
                  "destination": [
                    "gap-clip",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "gap-clip",
                    0
                  ],
                  "destination": [
                    "interval",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "mode",
                    0
                  ],
                  "destination": [
                    "free",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "free",
                    0
                  ],
                  "destination": [
                    "free-change",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "free-change",
                    1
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
                    "free-change",
                    0
                  ],
                  "destination": [
                    "repeat-gate",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "cycle",
                    0
                  ],
                  "destination": [
                    "repeat-gate",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "repeat-gate",
                    0
                  ],
                  "destination": [
                    "delay",
                    0
                  ]
                }
              }
            ]
          }
        }
      },
      {
        "box": {
          "id": "edge",
          "maxclass": "newobj",
          "patching_rect": [
            530,
            500,
            80,
            22
          ],
          "text": "line~"
        }
      },
      {
        "box": {
          "id": "edge-multiply",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            575,
            65,
            22
          ],
          "text": "*~"
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "destination": [
            "lifecycle",
            1
          ],
          "source": [
            "fade",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "mult",
            1
          ],
          "source": [
            "fade",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "out",
            0
          ],
          "source": [
            "gain",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "fade",
            0
          ],
          "source": [
            "lifecycle",
            2
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "parameters",
            0
          ],
          "source": [
            "lifecycle",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "sleep",
            0
          ],
          "source": [
            "lifecycle",
            3
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "gain",
            0
          ],
          "source": [
            "mult",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "fade",
            0
          ],
          "source": [
            "parameters",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "in",
            0
          ],
          "destination": [
            "input-order",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "input-order",
            1
          ],
          "destination": [
            "repeat",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "input-order",
            0
          ],
          "destination": [
            "lifecycle",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "parameters",
            0
          ],
          "destination": [
            "repeat",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "lifecycle",
            1
          ],
          "destination": [
            "repeat",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "repeat",
            0
          ],
          "destination": [
            "play",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "repeat",
            1
          ],
          "destination": [
            "edge",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "play",
            0
          ],
          "destination": [
            "edge-multiply",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "edge",
            0
          ],
          "destination": [
            "edge-multiply",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "edge-multiply",
            0
          ],
          "destination": [
            "mult",
            0
          ]
        }
      }
    ],
    "autosave": 0
  }
}
