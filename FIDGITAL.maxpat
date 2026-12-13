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
        "rect": [ 104.0, 116.0, 1271.0, 672.0 ],
        "boxes": [
            {
                "box": {
                    "format": 6,
                    "id": "obj-6",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 974.0, 269.0, 50.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-5",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 878.0, 252.0, 36.0, 22.0 ],
                    "text": "!- 0.3"
                }
            },
            {
                "box": {
                    "id": "obj-4",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 699.0, 269.0, 40.0, 22.0 ],
                    "text": "*~ 0.3"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "obj-32",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 855.0, 304.5555725097656, 50.0, 22.0 ]
                }
            },
            {
                "box": {
                    "annotation": "## A spectral delay effect ##",
                    "bgmode": 1,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-53",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "az.sdelayr~.maxpat",
                    "numinlets": 6,
                    "numoutlets": 1,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "multichannelsignal" ],
                    "patching_rect": [ 788.0, 403.0, 449.0, 175.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 61.0, 273.5, 415.0, 156.0 ],
                    "prototypename": "pixl",
                    "varname": "sdelayr[1]",
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "annotation": "## A mono-to-stereo reverberator ##",
                    "bgmode": 1,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-52",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "az.reverber8r~.maxpat",
                    "numinlets": 5,
                    "numoutlets": 1,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "multichannelsignal" ],
                    "patching_rect": [ 355.0, 441.0, 189.0, 111.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 655.0, 258.5, 189.0, 111.0 ],
                    "prototypename": "pixl",
                    "varname": "reverber8r",
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "id": "obj-29",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 754.0, 157.0, 97.0, 22.0 ],
                    "text": "udpreceive 7563"
                }
            },
            {
                "box": {
                    "id": "obj-24",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "" ],
                    "patching_rect": [ 864.0, 210.0, 89.0, 22.0 ],
                    "text": "route /fsr /knob"
                }
            },
            {
                "box": {
                    "id": "obj-23",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 209.0, 181.0, 78.0, 22.0 ],
                    "text": "clip~ -0.5 0.5"
                }
            },
            {
                "box": {
                    "id": "obj-22",
                    "maxclass": "meter~",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 236.0, 151.0, 80.0, 13.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-42",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 194.0, 99.0, 45.0, 22.0 ],
                    "text": "adc~ 1"
                }
            },
            {
                "box": {
                    "id": "obj-27",
                    "local": 1,
                    "maxclass": "ezdac~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [ 694.0, 592.0, 45.0, 45.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-21",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 741.0, 366.0, 40.0, 22.0 ],
                    "text": "*~ 0.4"
                }
            },
            {
                "box": {
                    "id": "obj-26",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 579.0, 269.0, 40.0, 22.0 ],
                    "text": "*~ 0.3"
                }
            },
            {
                "box": {
                    "id": "obj-50",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "signal" ],
                    "patching_rect": [ 694.0, 335.0, 124.0, 22.0 ],
                    "text": "dk.lpg~ @vcaness 60"
                }
            },
            {
                "box": {
                    "id": "obj-51",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "signal" ],
                    "patching_rect": [ 616.0, 349.0, 48.0, 22.0 ],
                    "text": "dk.lpg~"
                }
            },
            {
                "box": {
                    "id": "obj-49",
                    "linecount": 5,
                    "maxclass": "newobj",
                    "numinlets": 9,
                    "numoutlets": 9,
                    "outlettype": [ "signal", "signal", "signal", "signal", "signal", "multichannelsignal", "multichannelsignal", "multichannelsignal", "" ],
                    "patching_rect": [ 493.0, 146.0, 212.0, 76.0 ],
                    "text": "dk.quantussy~ @frequency 0.9 @chaos 1 @ramp 1.769 @curve 1.244 @ratea -0.397 @rateb 0.253 @ratec 1.995 @rated -0.697 @ratee 1.864 @upsample 1"
                }
            },
            {
                "box": {
                    "id": "obj-38",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "bang", "signal", "signal" ],
                    "patching_rect": [ 373.0, 289.0, 61.0, 22.0 ],
                    "text": "dk.onset~"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 21.0,
                    "id": "obj-1",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 22.0, 1200.0, 30.0 ],
                    "text": "THE FIDGITAL"
                }
            },
            {
                "box": {
                    "id": "obj-15",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 219.0, 236.0, 40.0, 22.0 ],
                    "text": "*~ 1.4"
                }
            },
            {
                "box": {
                    "id": "obj-16",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 226.0, 283.0, 71.0, 22.0 ],
                    "text": "*~ 1."
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-16", 0 ],
                    "source": [ "obj-15", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-38", 0 ],
                    "order": 0,
                    "source": [ "obj-16", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-52", 0 ],
                    "order": 2,
                    "source": [ "obj-16", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-53", 0 ],
                    "order": 1,
                    "source": [ "obj-16", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-53", 0 ],
                    "source": [ "obj-21", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-15", 0 ],
                    "source": [ "obj-23", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-32", 0 ],
                    "source": [ "obj-24", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-5", 0 ],
                    "order": 1,
                    "source": [ "obj-24", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "order": 0,
                    "source": [ "obj-24", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-51", 0 ],
                    "source": [ "obj-26", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-24", 0 ],
                    "source": [ "obj-29", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-52", 4 ],
                    "order": 1,
                    "source": [ "obj-32", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-53", 5 ],
                    "order": 0,
                    "source": [ "obj-32", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-50", 1 ],
                    "order": 0,
                    "source": [ "obj-38", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-51", 1 ],
                    "order": 1,
                    "source": [ "obj-38", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-50", 0 ],
                    "source": [ "obj-4", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-22", 0 ],
                    "order": 0,
                    "source": [ "obj-42", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-23", 0 ],
                    "order": 1,
                    "source": [ "obj-42", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-26", 0 ],
                    "source": [ "obj-49", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-4", 0 ],
                    "source": [ "obj-49", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-52", 1 ],
                    "source": [ "obj-5", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-21", 0 ],
                    "source": [ "obj-50", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-52", 0 ],
                    "source": [ "obj-51", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-27", 0 ],
                    "source": [ "obj-52", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-27", 1 ],
                    "source": [ "obj-53", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-52::obj-18": [ "decay", "decay", 0 ],
            "obj-52::obj-20": [ "pictctrl[1]", "pictctrl[1]", 0 ],
            "obj-52::obj-26": [ "cutoff", "cutoff", 0 ],
            "obj-52::obj-31": [ "wetdry", "wetdry", 0 ],
            "obj-52::obj-4": [ "pictctrl[3]", "pictctrl[1]", 0 ],
            "obj-52::obj-48": [ "pictctrl[2]", "pictctrl[2]", 0 ],
            "obj-52::obj-5": [ "size", "size", 0 ],
            "obj-52::obj-53": [ "pictctrl", "pictctrl", 0 ],
            "obj-52::obj-7": [ "onoff", "onoff", 0 ],
            "obj-53::obj-10": [ "feedback", "feedback", 0 ],
            "obj-53::obj-13": [ "rotate", "rotate", 0 ],
            "obj-53::obj-18": [ "multislider", "multislider", 0 ],
            "obj-53::obj-20": [ "pictctrl[5]", "pictctrl[1]", 0 ],
            "obj-53::obj-37": [ "pictctrl[4]", "pictctrl[1]", 0 ],
            "obj-53::obj-40": [ "maxtime", "maxtime", 0 ],
            "obj-53::obj-43": [ "pictctrl[6]", "pictctrl[1]", 0 ],
            "obj-53::obj-45": [ "wetdry[1]", "wetdry", 0 ],
            "obj-53::obj-53": [ "pictctrl[8]", "pictctrl", 0 ],
            "obj-53::obj-64": [ "pictctrl[7]", "pictctrl[1]", 0 ],
            "obj-53::obj-7": [ "onoff[1]", "onoff", 0 ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [ "-", "-", "-", "-", "-", "-", "-", "-" ],
                    "buttons": [ "-", "-", "-", "-", "-", "-", "-", "-" ]
                }
            },
            "parameter_overrides": {
                "obj-53::obj-20": {
                    "parameter_longname": "pictctrl[5]"
                },
                "obj-53::obj-43": {
                    "parameter_longname": "pictctrl[6]"
                },
                "obj-53::obj-45": {
                    "parameter_longname": "wetdry[1]"
                },
                "obj-53::obj-53": {
                    "parameter_longname": "pictctrl[8]"
                },
                "obj-53::obj-64": {
                    "parameter_longname": "pictctrl[7]"
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0
    }
}