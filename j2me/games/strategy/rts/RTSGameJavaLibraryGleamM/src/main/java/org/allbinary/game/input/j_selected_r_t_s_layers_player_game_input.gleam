// Generated Code Do Not Modify
// package org.allbinary.game.input
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class SelectedRTSLayersPlayerGameInput

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "inputProcessorArray", jr.new_array("L", 1, [jr.get_field(jr.call_static("InputFactory", "getInstance_0", []), "MAX")]))
    jr.set_field(this, "isSingleKeyProcessing", case jr.truth(jr.call(jr.call_static("Features", "getInstance_0", []), "isFeature_1", [jr.get_field(jr.call_static("InputFeatureFactory", "getInstance_0", []), "SINGLE_KEY_REPEAT_PRESS")])) { True -> jr.JBool(True) False -> jr.call(jr.call_static("Features", "getInstance_0", []), "isFeature_1", [jr.get_field(jr.call_static("InputFeatureFactory", "getInstance_0", []), "SINGLE_KEY_PRESS")]) })
    jr.set_field(this, "selectedRTSLayersList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "preSelectedRTSLayersList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "paintSelectedRTSLayersList", jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getImmutableInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m13__setallbinarygamelayermanager(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager] = jargs
        let l_geographic_map_composite_interface = l_all_binary_game_layer_manager
        let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
        jr.call(jr.get_field(this, "upgradeGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
        jr.call(jr.get_field(this, "noMoneyGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
        jr.call(jr.get_field(this, "downgradeGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
    jr.JNull
}

fn c1_m14__isselected(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "selectedRTSLayersList"), "contains_1", [l_rts_layer])) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(False))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m15__upgrade(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_any_changed = jr.cell(jr.JBool(False))
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(this, "selectedRTSLayersList"), "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_rts_layer = jr.call(jr.get_field(this, "selectedRTSLayersList"), "get_1", [jr.get(l_index)])
            case jr.truth(jr.call(l_rts_layer, "isUpgradeable_0", [])) {
                True -> {
                let l_capital = jr.call(jr.get_field(this, "rtsPlayerLayerInterface"), "getCapital_0", [])
                let l_upgrade_cost = jr.as_i(jr.call(l_rts_layer, "getUpgradeCost_0", []))
                case jr.truth(jr.le(l_upgrade_cost, jr.call(l_capital, "getTotalMoney_0", []))) {
                    True -> {
                    jr.set(l_any_changed, jr.JBool(True))
                    jr.call(jr.get_field(this, "rtsPlayerLayerInterface"), "add_1", [jr.call_static("UpgradeSound", "getInstance_0", [])])
                    jr.call(l_rts_layer, "upgrade_0", [])
                    jr.call(l_capital, "removeMoney_1", [l_upgrade_cost])
                    case jr.truth(jr.not(jr.call(jr.get_field(this, "rtsPlayerLayerInterface"), "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
                        True -> {
                        jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "upgradeGameNotificationEvent")])
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                    False -> {
                    jr.call(jr.get_field(this, "rtsPlayerLayerInterface"), "add_1", [jr.call_static("ErrorSound", "getInstance_0", [])])
                    case jr.truth(jr.not(jr.call(jr.get_field(this, "rtsPlayerLayerInterface"), "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
                        True -> {
                        jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "noMoneyGameNotificationEvent")])
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                }
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
        case jr.truth(jr.get(l_any_changed)) {
            True -> {
            let l_rts_player_game_input = jr.call(jr.get_field(this, "rtsPlayerLayerInterface"), "getPlayerGameInput_0", [])
            jr.call(l_rts_player_game_input, "updatePaintable_0", [])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m16__downgrade(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_any_changed = jr.cell(jr.JBool(False))
        {
            let l_index = jr.cell(jr.as_i(jr.call(jr.get_field(this, "selectedRTSLayersList"), "size_0", [])))
            jr.for_loop("", fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            let l_rts_layer = jr.call(jr.get_field(this, "selectedRTSLayersList"), "get_1", [jr.get(l_index)])
            case jr.truth(jr.call(l_rts_layer, "isDowngradeable_0", [])) {
                True -> {
                jr.set(l_any_changed, jr.JBool(True))
                jr.call(jr.get_field(this, "rtsPlayerLayerInterface"), "add_1", [jr.call_static("DowngradeSound", "getInstance_0", [])])
                let l_downgrade_cost = jr.as_i(jr.call(l_rts_layer, "getDowngradeCost_0", []))
                jr.call(l_rts_layer, "downgrade_0", [])
                let l_capital = jr.call(jr.get_field(this, "rtsPlayerLayerInterface"), "getCapital_0", [])
                jr.call(l_capital, "addMoney_1", [l_downgrade_cost])
                case jr.truth(jr.not(jr.call(jr.get_field(this, "rtsPlayerLayerInterface"), "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
                    True -> {
                    jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "downgradeGameNotificationEvent")])
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
        case jr.truth(jr.get(l_any_changed)) {
            True -> {
            let l_rts_player_game_input = jr.call(jr.get_field(this, "rtsPlayerLayerInterface"), "getPlayerGameInput_0", [])
            jr.call(l_rts_player_game_input, "updatePaintable_0", [])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m17__initinputprocessors(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.aset(jr.get_field(this, "inputProcessorArray"), jr.get_static("Canvas", "KEY_NUM1"), jr.new("SelectedRTSLayersPlayerUpgradeGameInputProcessor", [this]))
        jr.aset(jr.get_field(this, "inputProcessorArray"), jr.get_static("Canvas", "KEY_NUM3"), jr.new("SelectedRTSLayersPlayerDowngradeGameInputProcessor", [this]))
        jr.call_static("GameInputProcessorUtil", "init_1", [jr.get_field(this, "inputProcessorArray")])
    jr.JNull
}

fn c1_m18__processinputkey(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key] = jargs
    let l_key = jr.as_i(l_key)
        case jr.truth(jr.ne(jr.get_field(this, "selectedRTSLayersList"), jr.JNull)) {
            True -> {
            jr.call(jr.aget(jr.get_field(this, "inputProcessorArray"), l_key), "processEvent_2", [jr.call_static("AllBinaryGameLayerManager", "getNullInstance_0", []), jr.get_static("GameKeyEvent", "NONE")])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m19__processinput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_manager] = jargs
        jr.try_catch(fn() {
            let l_size = jr.as_i(jr.call(jr.get_field(this, "list"), "size_0", []))
            let l_key = jr.cell(jr.as_i(jr.JInt(0)))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                let l_game_key_event = jr.call(jr.get_field(this, "list"), "get_1", [jr.get(l_index)])
                jr.set(l_key, jr.as_i(jr.call(l_game_key_event, "getKey_0", [])))
                jr.call(this, "processInputKey_1", [jr.get(l_key)])
                Nil
            })
                Nil
            }
            case jr.truth(jr.get_field(this, "isSingleKeyProcessing")) {
                True -> {
                jr.call_inherited(this, "SelectedRTSLayersPlayerGameInput", "clear_0", [])
                Nil
            }
                False -> {
                jr.call_inherited(this, "SelectedRTSLayersPlayerGameInput", "update_0", [])
                Nil
            }
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "SelectedRTSLayersPlayerGameInput", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "SelectedRTSLayersPlayerGameInput", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "SelectedRTSLayersPlayerGameInput", "gameInputStrings"), "PROCESS_INPUT"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m20__getselectedbasicarraylist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "selectedRTSLayersList")
}

fn c1_m21__addselectedrtslayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_selected_layer] = jargs
        jr.set_field(this, "paintSelectedRTSLayersList", jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getImmutableInstance_0", []))
        case jr.truth(jr.eq(l_selected_layer, jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) {
            True -> {
            jr.call(this, "deselectAll_0", [])
            jr.call(jr.get_field(this, "selectedRTSLayersList"), "clear_0", [])
            Nil
        }
            False -> {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "selectedRTSLayersList"), "contains_1", [l_selected_layer]))) {
                True -> {
                jr.call(jr.get_field(this, "selectedRTSLayersList"), "add_1", [l_selected_layer])
                Nil
            }
                False -> Nil
            }
            Nil
        }
        }
        jr.set_field(this, "paintSelectedRTSLayersList", jr.get_field(this, "selectedRTSLayersList"))
    jr.JNull
}

fn c1_m22__setselectedrtslayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_selected_layer] = jargs
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.JStr("Selected Layer: ")])
        case jr.truth(jr.ne(l_selected_layer, jr.JNull)) {
            True -> {
            jr.call(l_string_buffer, "append_1", [jr.call(l_selected_layer, "getName_0", [])])
            Nil
        }
            False -> Nil
        }
        jr.call(jr.get_inherited(this, "SelectedRTSLayersPlayerGameInput", "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("setSelectedRTSLayer")])
        jr.set_field(this, "paintSelectedRTSLayersList", jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getImmutableInstance_0", []))
        jr.call(jr.get_field(this, "selectRTSLayerVisitorInterface"), "visit_1", [l_selected_layer])
        jr.call(this, "deselectAll_0", [])
        case jr.truth(jr.gt(jr.call(jr.get_field(this, "selectedRTSLayersList"), "size_0", []), jr.JInt(0))) {
            True -> {
            jr.call(jr.call(this, "getPreSelectedRTSLayersList_0", []), "clear_0", [])
            let l_temp_list = jr.call(this, "getPreSelectedRTSLayersList_0", [])
            jr.set_field(this, "preSelectedRTSLayersList", jr.get_field(this, "selectedRTSLayersList"))
            jr.set_field(this, "selectedRTSLayersList", l_temp_list)
            jr.call(jr.get_inherited(this, "SelectedRTSLayersPlayerGameInput", "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("Preselected: ")]), "append_1", [jr.call(jr.get_field(this, "preSelectedRTSLayersList"), "toString_0", [])]), "toString_0", []), this, jr.JStr("setSelectedRTSLayer")])
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.ne(l_selected_layer, jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) {
            True -> {
            jr.call(jr.get_field(this, "selectedRTSLayersList"), "add_1", [l_selected_layer])
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "paintSelectedRTSLayersList", jr.get_field(this, "selectedRTSLayersList"))
    jr.JNull
}

fn c1_m23__getlastselectedrtslayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.call(this, "isAnyRTSLayerSelected_0", [])) {
            True -> {
            jr.ret(jr.call(jr.get_field(this, "selectedRTSLayersList"), "get_1", [jr.sub(jr.call(jr.get_field(this, "selectedRTSLayersList"), "size_0", []), jr.JInt(1))]))
            Nil
        }
            False -> {
            jr.ret(jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m24__selectallpreselected(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.JStr("Select all Preselected: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.get_field(this, "preSelectedRTSLayersList"), "toString_0", [])])
        jr.call(jr.get_inherited(this, "SelectedRTSLayersPlayerGameInput", "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selectAllPreselected")])
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(this, "preSelectedRTSLayersList"), "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_rts_layer = jr.call(jr.get_field(this, "preSelectedRTSLayersList"), "get_1", [jr.get(l_index)])
            jr.call(l_rts_layer, "select_0", [])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m25__deselectallpreselected(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.JStr("Deselect all Preselected: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.get_field(this, "preSelectedRTSLayersList"), "toString_0", [])])
        jr.call(jr.get_inherited(this, "SelectedRTSLayersPlayerGameInput", "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("deselectAllPreselected")])
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(this, "preSelectedRTSLayersList"), "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_rts_layer = jr.call(jr.get_field(this, "preSelectedRTSLayersList"), "get_1", [jr.get(l_index)])
            jr.call(l_rts_layer, "deselect_0", [])
            Nil
        })
            Nil
        }
        jr.call(jr.get_field(this, "preSelectedRTSLayersList"), "clear_0", [])
    jr.JNull
}

fn c1_m26__deselectall(this: jr.V, jargs: List(jr.V)) -> jr.V {
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(this, "selectedRTSLayersList"), "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_rts_layer = jr.call(jr.get_field(this, "selectedRTSLayersList"), "get_1", [jr.get(l_index)])
            jr.call(l_rts_layer, "deselect_0", [])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m27__isanyrtslayerselected(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.eq(jr.call(jr.get_field(this, "selectedRTSLayersList"), "size_0", []), jr.JInt(0))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m28__getpaintselectedrtslayerslist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "paintSelectedRTSLayersList")
}

fn c1_m29__getpreselectedrtslayerslist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "preSelectedRTSLayersList")
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tower_info_paintable, l_rts_player_layer_interface, l_list, l_player_input_id, l_select_r_t_s_layer_visitor_factory_interface] = jargs
    let l_player_input_id = jr.as_i(l_player_input_id)
        jr.super_init("PlayerGameInput", this, [l_list, jr.new("BasicArrayListD", []), l_player_input_id])
        c1_jfields(this)
        jr.call(this, "initInputProcessors_0", [])
        jr.set_field(this, "rtsPlayerLayerInterface", l_rts_player_layer_interface)
        jr.set_field(this, "list", l_list)
        jr.set_field(this, "selectRTSLayerVisitorInterface", jr.call(l_select_r_t_s_layer_visitor_factory_interface, "create_1", [this]))
        let l_small_integer_singleton_factory = jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", [])
        let l_basic_color_factory = jr.call_static("BasicColorFactory", "getInstance_0", [])
        jr.set_field(this, "upgradeGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "UPGRADE"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "PINK"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
        jr.set_field(this, "noMoneyGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "NO_MONEY"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "PINK"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
        jr.set_field(this, "downgradeGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "DOWNGRADE"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "PINK"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "SelectedRTSLayersPlayerGameInput",
        "org.allbinary.game.input.SelectedRTSLayersPlayerGameInput",
        "PlayerGameInput",
        [],
        False,
        [#("inputProcessorArray", jr.JNull), #("list", jr.JNull), #("isSingleKeyProcessing", jr.JBool(False)), #("selectedRTSLayersList", jr.JNull), #("preSelectedRTSLayersList", jr.JNull), #("paintSelectedRTSLayersList", jr.JNull), #("rtsPlayerLayerInterface", jr.JNull), #("selectRTSLayerVisitorInterface", jr.JNull), #("upgradeGameNotificationEvent", jr.JNull), #("noMoneyGameNotificationEvent", jr.JNull), #("downgradeGameNotificationEvent", jr.JNull)],
        [],
        [
            jr.Method("setAllBinaryGameLayerManager_1", ["AllBinaryGameLayerManager"], False, c1_m13__setallbinarygamelayermanager), 
            jr.Method("isSelected_1", ["RTSLayer"], False, c1_m14__isselected), 
            jr.Method("upgrade_0", [], False, c1_m15__upgrade), 
            jr.Method("downgrade_0", [], False, c1_m16__downgrade), 
            jr.Method("initInputProcessors_0", [], False, c1_m17__initinputprocessors), 
            jr.Method("processInputKey_1", ["int"], False, c1_m18__processinputkey), 
            jr.Method("processInput_1", ["AllBinaryLayerManager"], False, c1_m19__processinput), 
            jr.Method("getSelectedBasicArrayList_0", [], False, c1_m20__getselectedbasicarraylist), 
            jr.Method("addSelectedRTSLayer_1", ["RTSLayer"], False, c1_m21__addselectedrtslayer), 
            jr.Method("setSelectedRTSLayer_1", ["CollidableDestroyableDamageableLayer"], False, c1_m22__setselectedrtslayer), 
            jr.Method("getLastSelectedRtsLayer_0", [], False, c1_m23__getlastselectedrtslayer), 
            jr.Method("selectAllPreselected_0", [], False, c1_m24__selectallpreselected), 
            jr.Method("deselectAllPreselected_0", [], False, c1_m25__deselectallpreselected), 
            jr.Method("deselectAll_0", [], False, c1_m26__deselectall), 
            jr.Method("isAnyRTSLayerSelected_0", [], False, c1_m27__isanyrtslayerselected), 
            jr.Method("getPaintSelectedRTSLayersList_0", [], False, c1_m28__getpaintselectedrtslayerslist), 
            jr.Method("getPreSelectedRTSLayersList_0", [], False, c1_m29__getpreselectedrtslayerslist), 
            jr.Method("jinit_5", ["RTSLayerInfoPaintable", "RTSPlayerLayerInterface", "BasicArrayList", "int", "SelectRTSLayerVisitorFactoryInterface"], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

