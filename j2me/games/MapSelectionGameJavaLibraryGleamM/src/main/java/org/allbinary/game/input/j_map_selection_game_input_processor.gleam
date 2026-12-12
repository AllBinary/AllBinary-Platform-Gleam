// Generated Code Do Not Modify
// package org.allbinary.game.input
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class MapSelectionGameInputProcessor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "inputTimeHelper", jr.new("TimeDelayHelper", [jr.JInt(650)]))
    jr.set_field(this, "abRunnable", jr.new_with("MapSelectionGameInputProcessor$MapSelectionRunnable", this, [], [this]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m11__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.call(this, "getPlayerGameInput_0", []), "update_0", [])
    jr.JNull
}

fn c1_m12__oninput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_list] = jargs
        let l_size = jr.as_i(jr.call(l_list, "size_0", []))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_any_type = jr.call(l_list, "get_1", [jr.get(l_index)])
            let l_key = jr.as_i(jr.call_static("GameKeyEventUtil", "getKey_1", [l_any_type]))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(l_key, jr.get_static("MidpCanvas", "LEFT"))) { True -> jr.JBool(True) False -> jr.eq(l_key, jr.get_static("MidpCanvas", "RIGHT")) }) { True -> jr.JBool(True) False -> jr.eq(l_key, jr.get_static("MidpCanvas", "UP")) }) { True -> jr.JBool(True) False -> jr.eq(l_key, jr.get_static("MidpCanvas", "DOWN")) }) {
                True -> {
                case jr.truth(jr.call(jr.get_field(this, "inputTimeHelper"), "isTimeTNT_0", [])) {
                    True -> {
                    jr.call(jr.call_static("SecondaryPlayerQueueFactory", "getInstance_0", []), "add_1", [jr.call_static("SelectSound", "getInstance_0", [])])
                    jr.call(jr.call(jr.get_field(this, "preGameSelectorPaintable"), "getPreGameSelectionForm_0", []), "processInputKey_1", [l_key])
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> case jr.truth(jr.eq(l_key, jr.get_static("MidpCanvas", "KEY_NUM0"))) {
                True -> {
                let l_selected_index = jr.as_i(jr.call(jr.call(jr.get_field(this, "preGameSelectorPaintable"), "getPreGameSelectionForm_0", []), "getSelectedIndex_0", []))
                case jr.truth(case jr.truth(jr.lt(l_selected_index, jr.get_field(this, "lockedIndex"))) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.call_static("LockedUtil", "getInstance_0", []), "isLocked_0", [])) }) {
                    True -> {
                    case jr.truth(jr.not(jr.call(jr.get_field(this, "abRunnable"), "isRunning_0", []))) {
                        True -> {
                        jr.call(jr.get_field(this, "abRunnable"), "setRunning_1", [jr.JBool(True)])
                        jr.call(jr.call_static("ThreadObjectUtil", "getInstance_0", []), "processThread_1", [jr.get_field(this, "abRunnable")])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.brk("")
                    Nil
                }
                    False -> {
                    jr.call(jr.call_static("LockedFeatureNotificationUtil", "getInstance_0", []), "fire_0", [])
                    Nil
                }
                }
                Nil
            }
                False -> Nil
            }
            }
            jr.call(l_list, "clear_0", [])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m13__processinput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_manager] = jargs
    jr.JNull
}

fn c1_m14__initinputprocessors(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m15__getname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call_inherited(this, "MapSelectionGameInputProcessor", "toString_0", [])
}

fn c1_m16__getplayergameinput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "playerGameInput")
}

fn c1_jinit10(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_canvas, l_race_track_geographic_map_interface_factory_interface, l_map_selector_paintable, l_locked_index] = jargs
    let l_locked_index = jr.as_i(l_locked_index)
    jr.super_init("Processor", this, [])
    c1_jfields(this)
        jr.set_field(this, "gameCanvas", l_game_canvas)
        jr.set_field(this, "raceTrackGeographicMapInterfaceFactoryInterface", l_race_track_geographic_map_interface_factory_interface)
        jr.set_field(this, "preGameSelectorPaintable", l_map_selector_paintable)
        jr.set_field(this, "playerGameInput", jr.new("GameInputProcessorComposite", [jr.JStr("Map Selection"), this]))
        jr.set_field(this, "lockedIndex", jr.as_i(l_locked_index))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "MapSelectionGameInputProcessor",
        "org.allbinary.game.input.MapSelectionGameInputProcessor",
        "Processor",
        ["GameInputProcessorInterface", "PlayerGameInputCompositeInterface"],
        False,
        [#("logUtil", jr.JNull), #("gameCanvas", jr.JNull), #("raceTrackGeographicMapInterfaceFactoryInterface", jr.JNull), #("preGameSelectorPaintable", jr.JNull), #("inputTimeHelper", jr.JNull), #("playerGameInput", jr.JNull), #("lockedIndex", jr.JInt(0)), #("abRunnable", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c1_m11__process), 
            jr.Method("onInput_1", ["BasicArrayList"], False, c1_m12__oninput), 
            jr.Method("processInput_1", ["AllBinaryLayerManager"], False, c1_m13__processinput), 
            jr.Method("initInputProcessors_0", [], False, c1_m14__initinputprocessors), 
            jr.Method("getName_0", [], False, c1_m15__getname), 
            jr.Method("getPlayerGameInput_0", [], False, c1_m16__getplayergameinput), 
            jr.Method("jinit_4", ["AllBinaryGameCanvas", "MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface", "PreGameSelectorPaintable", "int"], False, c1_jinit10)],
        c1_jfields,
        c1_jclinit,
    )
}

// class MapSelectionGameInputProcessor$MapSelectionRunnable

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m3__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.try_catch(fn() {
                jr.call_inherited(this, "MapSelectionGameInputProcessor$MapSelectionRunnable", "setRunning_1", [jr.JBool(True)])
                jr.call(jr.call_static("SecondaryPlayerQueueFactory", "getInstance_0", []), "add_1", [jr.call_static("SelectSound", "getInstance_0", [])])
                let l_track = jr.as_i(jr.add(jr.call(jr.call(jr.get_field(jr.get_field(this, "inputProcessor"), "preGameSelectorPaintable"), "getPreGameSelectionForm_0", []), "getSelectedIndex_0", []), jr.JInt(1)))
                let l_wave = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "inputProcessor"), "raceTrackGeographicMapInterfaceFactoryInterface"), "getFirstWaveWithTrack_1", [l_track]))
                jr.call(jr.call(jr.call(jr.get_field(jr.get_field(this, "inputProcessor"), "gameCanvas"), "getLayerManager_0", []), "getGameInfo_0", []), "setCurrentLevel_1", [l_wave])
                jr.call(jr.get_field(jr.get_field(this, "inputProcessor"), "gameCanvas"), "buildGameInit_1", [jr.JBool(False)])
                jr.call(jr.call_static("GameKeyEventHandler", "getInstance_0", []), "removeListener_1", [jr.call(jr.get_field(this, "inputProcessor"), "getPlayerGameInput_0", [])])
                jr.call_inherited(this, "MapSelectionGameInputProcessor$MapSelectionRunnable", "setRunning_1", [jr.JBool(False)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call_inherited(this, "MapSelectionGameInputProcessor$MapSelectionRunnable", "setRunning_1", [jr.JBool(False)])
                let l_log_util = jr.call_static("LogUtil", "getInstance_0", [])
                let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
                jr.call(l_log_util, "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.get_field(l_common_strings, "RUN"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JNull
}

fn c2_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_input_processor] = jargs
    jr.super_init("ABRunnable", this, [])
    c2_jfields(this)
            jr.set_field(this, "inputProcessor", l_input_processor)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "MapSelectionGameInputProcessor$MapSelectionRunnable",
        "org.allbinary.game.input.MapSelectionGameInputProcessor$MapSelectionRunnable",
        "ABRunnable",
        [],
        False,
        [#("jouter", jr.JNull), #("inputProcessor", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c2_m3__run), 
            jr.Method("jinit_1", ["MapSelectionGameInputProcessor"], False, c2_jinit2)],
        c2_jfields,
        c2_jclinit,
    )
}

