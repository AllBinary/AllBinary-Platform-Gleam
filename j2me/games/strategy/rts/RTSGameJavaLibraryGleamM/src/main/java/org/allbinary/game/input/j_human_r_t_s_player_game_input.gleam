// Generated Code Do Not Modify
// package org.allbinary.game.input
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class HumanRTSPlayerGameInput

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "isDragging", jr.JBool(False))
    jr.set_field(this, "gameStateFactory", jr.call_static("GameStateFactory", "getInstance_0", []))
    jr.set_field(this, "rectangleCollisionUtil", jr.call_static("RectangleCollisionUtil", "getInstance_0", []))
    jr.set_field(this, "touchMotionGestureFactory", jr.call_static("TouchMotionGestureFactory", "getInstance_0", []))
    jr.set_field(this, "PRESSED", jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "PRESSED"))
    jr.set_field(this, "RELEASED", jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "RELEASED"))
    jr.set_field(this, "selectedRtsLayer", jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
    jr.set_field(this, "startPoint", jr.get_field(jr.call_static("PointFactory", "getInstance_0", []), "ZERO_ZERO"))
    jr.set_field(this, "endPoint", jr.get_field(jr.call_static("PointFactory", "getInstance_0", []), "ZERO_ZERO"))
    jr.set_field(this, "POSSIBLE", jr.JStr("Possible: "))
    jr.set_field(this, "AT", jr.JStr("At: "))
    jr.set_field(this, "METHOD", jr.JStr("makeSelection"))
    jr.set_field(this, "ADDING", jr.JStr("Adding: "))
    jr.set_field(this, "SPACE", jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "SPACE"))
    jr.set_field(this, "multiSelectPaintable", jr.new("MultiSelectPaintable", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m11__setallbinarygamelayermanager(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager] = jargs
        let l_geographic_map_composite_interface = l_all_binary_game_layer_manager
        let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
        jr.call(jr.get_field(this, "notYoursGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
    jr.JNull
}

fn c1_m12__processdraggingmotioninput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_manager] = jargs
    jr.method(fn() {
            let l_motion_gesture_event = jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getMotionGestureInputList_0", []), "get_1", [jr.sub(jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getMotionGestureInputList_0", []), "size_0", []), jr.JInt(1))])
            let l_motion_gesture_input = jr.call(l_motion_gesture_event, "getMotionGesture_0", [])
            let l_rts_form_input = jr.call_inherited(this, "HumanRTSPlayerGameInput", "getSelectedRtsFormInput_0", [])
            case jr.truth(jr.eq(l_motion_gesture_input, jr.get_field(this, "PRESSED"))) {
            True -> {
            let l_point = jr.call(l_motion_gesture_event, "getCurrentPoint_0", [])
            case jr.truth(jr.call(jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRtsPlayerLayerInterface_0", []), "getCurrentScrollSelectionForm_0", []), "isInForm_1", [l_point])) {
                True -> {
                jr.set_field(this, "isDragging", jr.call(l_rts_form_input, "processSticky_4", [jr.call(this, "getSelectedRtsLayer_0", []), jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRtsPlayerLayerInterface_0", []), l_layer_manager, l_point]))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> case jr.truth(jr.eq(l_motion_gesture_input, jr.get_field(this, "RELEASED"))) {
            True -> {
            let l_point = jr.call(l_motion_gesture_event, "getCurrentPoint_0", [])
            case jr.truth(jr.call(jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRtsPlayerLayerInterface_0", []), "getCurrentScrollSelectionForm_0", []), "isInForm_1", [l_point])) {
                True -> {
                jr.call(l_rts_form_input, "processAtPoint_4", [jr.call(this, "getSelectedRtsLayer_0", []), jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRtsPlayerLayerInterface_0", []), l_layer_manager, l_point])
                Nil
            }
                False -> case jr.truth(jr.call(l_rts_form_input, "isStickyItemSelected_0", [])) {
                True -> {
                let l_previous_rts_form_input = l_rts_form_input
                jr.call_inherited(this, "HumanRTSPlayerGameInput", "select_1", [l_motion_gesture_event])
                jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getSelectedBuildingPlayerGameInput_0", []), "selectAllPreselected_0", [])
                jr.call(l_previous_rts_form_input, "processAtPoint_4", [jr.call(this, "getSelectedRtsLayer_0", []), jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRtsPlayerLayerInterface_0", []), l_layer_manager, l_point])
                jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getSelectedBuildingPlayerGameInput_0", []), "deselectAllPreselected_0", [])
                Nil
            }
                False -> {
                jr.call_inherited(this, "HumanRTSPlayerGameInput", "select_1", [l_motion_gesture_event])
                Nil
            }
            }
            }
            jr.call(l_rts_form_input, "setStickyItemSelected_1", [jr.JBool(False)])
            jr.call(l_rts_form_input, "setSelectedStickyItem_1", [jr.call_static("ABCustomItem", "getNullInstance_0", [])])
            jr.call(l_rts_form_input, "setSelectedStickyItemIndex_1", [jr.JInt(-1)])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m20__makeselection(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_rts_layer_list = jr.get_field(jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRtsPlayerLayerInterface_0", []), "getPlayerOwnedRTSLayers_0", []), "rtsLayerList")
        let l_rect_x1 = jr.cell(jr.as_i(jr.call(jr.get_field(this, "startPoint"), "getX_0", [])))
        let l_rect_y1 = jr.cell(jr.as_i(jr.call(jr.get_field(this, "startPoint"), "getY_0", [])))
        let l_rect_x2 = jr.cell(jr.as_i(jr.call(jr.get_field(this, "endPoint"), "getX_0", [])))
        let l_rect_y2 = jr.cell(jr.as_i(jr.call(jr.get_field(this, "endPoint"), "getY_0", [])))
        case jr.truth(jr.gt(jr.get(l_rect_x1), jr.get(l_rect_x2))) {
            True -> {
            jr.set(l_rect_x2, jr.as_i(jr.get(l_rect_x1)))
            jr.set(l_rect_x1, jr.as_i(jr.call(jr.get_field(this, "endPoint"), "getX_0", [])))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.gt(jr.get(l_rect_y1), jr.get(l_rect_y2))) {
            True -> {
            jr.set(l_rect_y2, jr.as_i(jr.get(l_rect_y1)))
            jr.set(l_rect_y1, jr.as_i(jr.call(jr.get_field(this, "endPoint"), "getY_0", [])))
            Nil
        }
            False -> Nil
        }
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.get_field(this, "AT")])
        jr.call(l_string_buffer, "appendint_1", [jr.get(l_rect_x1)])
        jr.call(l_string_buffer, "append_1", [jr.get_field(this, "SPACE")])
        jr.call(l_string_buffer, "appendint_1", [jr.get(l_rect_y1)])
        jr.call(l_string_buffer, "append_1", [jr.get_field(this, "SPACE")])
        jr.call(l_string_buffer, "appendint_1", [jr.get(l_rect_x2)])
        jr.call(l_string_buffer, "append_1", [jr.get_field(this, "SPACE")])
        jr.call(l_string_buffer, "appendint_1", [jr.get(l_rect_y2)])
        jr.call(jr.get_inherited(this, "HumanRTSPlayerGameInput", "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.get_field(this, "METHOD")])
        let l_rts_layer = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_rts_layer_list, "size_0", []), jr.JInt(1))))
            jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            jr.set(l_rts_layer, jr.call(l_rts_layer_list, "get_1", [jr.get(l_index)]))
            jr.call(l_string_buffer, "delete_2", [jr.JInt(0), jr.call(l_string_buffer, "length_0", [])])
            let l_view_position = jr.call(jr.get(l_rts_layer), "getViewPosition_0", [])
            jr.call(l_string_buffer, "append_1", [jr.get_field(this, "POSSIBLE")])
            jr.call(l_string_buffer, "append_1", [jr.call(jr.get(l_rts_layer), "getName_0", [])])
            jr.call(l_string_buffer, "append_1", [jr.get_field(this, "SPACE")])
            jr.call(l_string_buffer, "append_1", [jr.get_field(this, "AT")])
            jr.call(l_string_buffer, "appendint_1", [jr.to_i(jr.add(jr.call(l_view_position, "getX_0", []), jr.call(jr.get(l_rts_layer), "getHalfWidth_0", [])))])
            jr.call(l_string_buffer, "append_1", [jr.get_field(this, "SPACE")])
            jr.call(l_string_buffer, "appendint_1", [jr.to_i(jr.add(jr.call(l_view_position, "getY_0", []), jr.call(jr.get(l_rts_layer), "getHalfHeight_0", [])))])
            jr.call(jr.get_inherited(this, "HumanRTSPlayerGameInput", "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.get_field(this, "METHOD")])
            case jr.truth(jr.call(jr.get_field(this, "rectangleCollisionUtil"), "isInside_6", [jr.get(l_rect_x1), jr.get(l_rect_y1), jr.get(l_rect_x2), jr.get(l_rect_y2), jr.add(jr.call(l_view_position, "getX_0", []), jr.call(jr.get(l_rts_layer), "getHalfWidth_0", [])), jr.add(jr.call(l_view_position, "getY_0", []), jr.call(jr.get(l_rts_layer), "getHalfHeight_0", []))])) {
                True -> {
                jr.call(jr.get_inherited(this, "HumanRTSPlayerGameInput", "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.get_field(this, "ADDING")]), "append_1", [jr.call(jr.get(l_rts_layer), "getName_0", [])]), "toString_0", []), this, jr.get_field(this, "METHOD")])
                jr.call(jr.get(l_rts_layer), "select_0", [])
                jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getSelectedBuildingPlayerGameInput_0", []), "addSelectedRTSLayer_1", [jr.get(l_rts_layer)])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
        let l_game_layer = jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getSelectedBuildingPlayerGameInput_0", []), "getLastSelectedRtsLayer_0", [])
        case jr.truth(jr.ne(l_game_layer, jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) {
            True -> {
            let l_last_r_t_s_layer = l_game_layer
            case jr.truth(jr.ne(jr.call(l_last_r_t_s_layer, "getScrollSelectionForm_0", []), jr.call_static("ScrollSelectionForm", "getNullScrollSelectionForm_0", []))) {
                True -> {
                jr.call(this, "updateForm_2", [jr.call(l_last_r_t_s_layer, "getScrollSelectionForm_0", []), jr.call(l_last_r_t_s_layer, "getRTSFormInput_0", [])])
                jr.call(this, "setSelectedRtsLayer_1", [l_last_r_t_s_layer])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
        jr.call(this, "updatePaintable_0", [])
    jr.JNull
}

fn c1_m21__processselectionboxmotioninput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_manager] = jargs
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getMotionGestureInputList_0", []), "size_0", []), jr.JInt(1))))
            jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_motion_gesture_event = jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getMotionGestureInputList_0", []), "get_1", [jr.get(l_index)])
            let l_motion_gesture_input = jr.call(l_motion_gesture_event, "getMotionGesture_0", [])
            let l_point = jr.call(l_motion_gesture_event, "getCurrentPoint_0", [])
            case jr.truth(jr.eq(l_motion_gesture_input, jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "PRESSED"))) {
                True -> {
                jr.set_field(this, "startPoint", l_point)
                jr.set_field(this, "endPoint", l_point)
                Nil
            }
                False -> case jr.truth(jr.eq(l_motion_gesture_input, jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "RELEASED"))) {
                True -> {
                jr.set_field(this, "endPoint", l_point)
                jr.call(this, "makeSelection_0", [])
                jr.set_field(this, "startPoint", jr.get_field(jr.call_static("PointFactory", "getInstance_0", []), "ZERO_ZERO"))
                jr.set_field(this, "endPoint", jr.get_field(jr.call_static("PointFactory", "getInstance_0", []), "ZERO_ZERO"))
                Nil
            }
                False -> {
                jr.set_field(this, "endPoint", l_point)
                Nil
            }
            }
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m22__processmotioninput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_manager] = jargs
        case jr.truth(jr.gt(jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getMotionGestureInputList_0", []), "size_0", []), jr.JInt(0))) {
            True -> {
            let l_end_drag = jr.call(this, "processDraggingMotionInput_1", [l_layer_manager])
            case jr.truth(jr.not(jr.get_field(this, "isDragging"))) {
                True -> {
                jr.call(this, "processSelectionBoxMotionInput_1", [l_layer_manager])
                Nil
            }
                False -> Nil
            }
            case jr.truth(l_end_drag) {
                True -> {
                jr.set_field(this, "isDragging", jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
        jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getMotionGestureInputList_0", []), "clear_0", [])
    jr.JNull
}

fn c1_m23__setselectedrtsforminput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_selected_rts_form_input] = jargs
        let l_log_util = jr.call_static("LogUtil", "getInstance_0", [])
        jr.call(jr.get_inherited(this, "HumanRTSPlayerGameInput", "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.get_field(jr.call_static("CommonLabels", "getInstance_0", []), "START")]), "append_1", [jr.call(jr.call_static("StringUtil", "getInstance_0", []), "toString_1", [l_selected_rts_form_input])]), "toString_0", []), this, jr.JStr("setSelectedRtsFormInput")])
        jr.call_super("RTSPlayerGameInput", this, "setSelectedRtsFormInput_1", [l_selected_rts_form_input])
        jr.call(this, "setSelectedRtsLayer_1", [jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", [])])
    jr.JNull
}

fn c1_m24__updateformforlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        let l_scroll_selection_form = jr.call(l_rts_layer, "getScrollSelectionForm_0", [])
        case jr.truth(case jr.truth(jr.ne(l_scroll_selection_form, jr.call_static("ScrollSelectionForm", "getNullScrollSelectionForm_0", []))) { True -> jr.eq(jr.aget(jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRtsPlayerLayerInterface_0", []), "getGroupInterface_0", []), jr.JInt(0)), jr.aget(jr.call(l_rts_layer, "getGroupInterface_0", []), jr.JInt(0))) False -> jr.JBool(False) }) {
            True -> {
            jr.call(this, "updateForm_2", [l_scroll_selection_form, jr.call(l_rts_layer, "getRTSFormInput_0", [])])
            jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getSelectedBuildingPlayerGameInput_0", []), "setSelectedRTSLayer_1", [jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", [])])
            jr.call(this, "setSelectedRtsLayer_1", [l_rts_layer])
            Nil
        }
            False -> {
            jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRtsPlayerLayerInterface_0", []), "setCurrentScrollSelectionForm_1", [jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRtsPlayerLayerInterface_0", []), "getBuildingScrollSelectionForm_0", [])])
            jr.call(this, "setSelectedRtsFormInput_1", [jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRtsPlayerLayerInterface_0", []), "getRTSFormInput_0", [])])
            jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getSelectedBuildingPlayerGameInput_0", []), "setSelectedRTSLayer_1", [jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", [])])
            Nil
        }
        }
    jr.JNull
}

fn c1_m25__updateform(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scroll_selection_form, l_rtf_form_input] = jargs
        jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRtsPlayerLayerInterface_0", []), "setCurrentScrollSelectionForm_1", [l_scroll_selection_form])
        jr.call(this, "setSelectedRtsFormInput_1", [l_rtf_form_input])
    jr.JNull
}

fn c1_m26__setselectedrtslayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rt_s_layer, l_geographic_map_cell_position] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.ne(l_rt_s_layer, jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) { True -> jr.ne(jr.aget(jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRtsPlayerLayerInterface_0", []), "getGroupInterface_0", []), jr.JInt(0)), jr.aget(jr.call(l_rt_s_layer, "getGroupInterface_0", []), jr.JInt(0))) False -> jr.JBool(False) }) {
            True -> {
            jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRtsPlayerLayerInterface_0", []), "add_1", [jr.call_static("ErrorSound", "getInstance_0", [])])
            jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "notYoursGameNotificationEvent")])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_game_canvas = jr.call_inherited(this, "HumanRTSPlayerGameInput", "getGameCanvas_0", [])
            case jr.truth(jr.ne(l_rt_s_layer, jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) {
            True -> {
            jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRtsPlayerLayerInterface_0", []), "add_1", [jr.call_static("SelectBuildingSound", "getInstance_0", [])])
            let l_rts_layer = l_rt_s_layer
            jr.call(l_rts_layer, "select_0", [])
            jr.call(this, "updateFormForLayer_1", [l_rts_layer])
            case jr.truth(jr.eq(jr.call(l_game_canvas, "getGameState_0", []), jr.get_field(jr.get_field(this, "gameStateFactory"), "PLAYING_GAME_STATE"))) {
                True -> {
                case jr.truth(jr.call(l_rts_layer, "isSelfUpgradeable_0", [])) {
                    True -> {
                    jr.call(l_game_canvas, "updateCurrentTouchInputFactory_1", [jr.new("RTSTouchButtonsBuilder", [])])
                    Nil
                }
                    False -> {
                    jr.call(l_game_canvas, "updateCurrentTouchInputFactory_1", [jr.new("NoBuildingSelectedTouchButtonsBuilder", [])])
                    Nil
                }
                }
                Nil
            }
                False -> {
                let l_end_level_touch_buttons_builder = jr.new("EndLevelTouchButtonsBuilder", [])
                case jr.truth(jr.ne(jr.get_field(this, "touchButtonsBuilderFactory"), jr.JNull)) {
                    True -> {
                    jr.call(l_end_level_touch_buttons_builder, "add_1", [jr.call(jr.get_field(this, "touchButtonsBuilderFactory"), "getInstance_0", [])])
                    Nil
                }
                    False -> Nil
                }
                jr.call(l_game_canvas, "updateCurrentTouchInputFactory_1", [l_end_level_touch_buttons_builder])
                Nil
            }
            }
            Nil
        }
            False -> {
            jr.call(jr.get_inherited(this, "HumanRTSPlayerGameInput", "logUtil"), "putF_3", [jr.JStr("Set Player Default Form"), this, jr.JStr("setSelectedRTSLayer")])
            jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRtsPlayerLayerInterface_0", []), "setCurrentScrollSelectionForm_1", [jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRtsPlayerLayerInterface_0", []), "getBuildingScrollSelectionForm_0", [])])
            jr.call(this, "setSelectedRtsFormInput_1", [jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRtsPlayerLayerInterface_0", []), "getRTSFormInput_0", [])])
            jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getSelectedBuildingPlayerGameInput_0", []), "setSelectedRTSLayer_1", [jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", [])])
            case jr.truth(jr.eq(jr.call(l_game_canvas, "getGameState_0", []), jr.get_field(jr.get_field(this, "gameStateFactory"), "PLAYING_GAME_STATE"))) {
                True -> {
                jr.call(l_game_canvas, "updateCurrentTouchInputFactory_1", [jr.new("NoBuildingSelectedTouchButtonsBuilder", [])])
                Nil
            }
                False -> {
                let l_end_level_no_building_selected_touch_buttons_builder = jr.new("EndLevelNoBuildingSelectedTouchButtonsBuilder", [])
                case jr.truth(jr.ne(jr.get_field(this, "touchButtonsBuilderFactory"), jr.JNull)) {
                    True -> {
                    jr.call(l_end_level_no_building_selected_touch_buttons_builder, "add_1", [jr.call(jr.get_field(this, "touchButtonsBuilderFactory"), "getInstance_0", [])])
                    Nil
                }
                    False -> Nil
                }
                jr.call(l_game_canvas, "updateCurrentTouchInputFactory_1", [l_end_level_no_building_selected_touch_buttons_builder])
                Nil
            }
            }
            Nil
        }
        }
            jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getSelectedRtsFormInput_0", []), "setSelectedGeographicCellPosition_1", [l_geographic_map_cell_position])
            jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getSelectedBuildingPlayerGameInput_0", []), "setSelectedRTSLayer_1", [l_rt_s_layer])
            jr.call(this, "updatePaintable_0", [])
        jr.JNull
    })
}

fn c1_m28__updatepaintable(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_list = jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getSelectedBuildingPlayerGameInput_0", []), "getSelectedBasicArrayList_0", [])
        case jr.truth(jr.gt(jr.call(l_list, "size_0", []), jr.JInt(1))) {
            True -> {
            let l_geographic_map_composite_interface = jr.call_inherited(this, "HumanRTSPlayerGameInput", "getGameCanvas_0", [])
            let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
            jr.call(jr.get_field(this, "multiSelectPaintable"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
            jr.call(jr.get_field(this, "multiSelectPaintable"), "update_1", [l_list])
            jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRTSLayerInfoPaintable_0", []), "updateRTSLayerInfoSelection_1", [jr.get_field(this, "multiSelectPaintable")])
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_list, "size_0", []), jr.JInt(1))) {
            True -> {
            let l_rts_layer = jr.call(l_list, "get_1", [jr.JInt(0)])
            jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRTSLayerInfoPaintable_0", []), "updateRTSLayerInfoSelection_1", [jr.call(l_rts_layer, "createHudPaintable_0", [])])
            Nil
        }
            False -> {
            jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getRTSLayerInfoPaintable_0", []), "updateRTSLayerInfoInit_1", [jr.call_static("NullInitUpdatePaintable", "getInstance_0", [])])
            Nil
        }
        }
        }
    jr.JNull
}

fn c1_m29__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call_super("RTSPlayerGameInput", this, "paint_1", [l_graphics])
        case jr.truth(case jr.truth(jr.ne(jr.get_field(this, "startPoint"), jr.get_field(jr.call_static("PointFactory", "getInstance_0", []), "ZERO_ZERO"))) { True -> jr.ne(jr.get_field(this, "endPoint"), jr.get_field(jr.call_static("PointFactory", "getInstance_0", []), "ZERO_ZERO")) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_graphics, "setColor_1", [jr.call(jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "RED"), "intValue_0", [])])
            let l_rect_x1 = jr.cell(jr.as_i(jr.call(jr.get_field(this, "startPoint"), "getX_0", [])))
            let l_rect_y1 = jr.cell(jr.as_i(jr.call(jr.get_field(this, "startPoint"), "getY_0", [])))
            let l_rect_x2 = jr.cell(jr.as_i(jr.call(jr.get_field(this, "endPoint"), "getX_0", [])))
            let l_rect_y2 = jr.cell(jr.as_i(jr.call(jr.get_field(this, "endPoint"), "getY_0", [])))
            case jr.truth(jr.gt(jr.get(l_rect_x1), jr.get(l_rect_x2))) {
                True -> {
                jr.set(l_rect_x2, jr.as_i(jr.get(l_rect_x1)))
                jr.set(l_rect_x1, jr.as_i(jr.call(jr.get_field(this, "endPoint"), "getX_0", [])))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.gt(jr.get(l_rect_y1), jr.get(l_rect_y2))) {
                True -> {
                jr.set(l_rect_y2, jr.as_i(jr.get(l_rect_y1)))
                jr.set(l_rect_y1, jr.as_i(jr.call(jr.get_field(this, "endPoint"), "getY_0", [])))
                Nil
            }
                False -> Nil
            }
            jr.call(l_graphics, "drawRect_4", [jr.get(l_rect_x1), jr.get(l_rect_y1), jr.sub(jr.get(l_rect_x2), jr.get(l_rect_x1)), jr.sub(jr.get(l_rect_y2), jr.get(l_rect_y1))])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m30__onmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event] = jargs
        jr.call(jr.call_inherited(this, "HumanRTSPlayerGameInput", "getMotionGestureInputList_0", []), "add_1", [l_motion_gesture_event])
    jr.JNull
}

fn c1_m31__onscrolledmotiongestureevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event] = jargs
    jr.JNull
}

fn c1_m32__getselectedrtslayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "selectedRtsLayer")
}

fn c1_m33__setselectedrtslayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_selected_rts_layer] = jargs
        jr.set_field(this, "selectedRtsLayer", l_selected_rts_layer)
    jr.JNull
}

fn c1_jinit10(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_canvas, l_input_list, l_player_input_id, l_tower_info_paintable, l_rts_player_layer_interface, l_layer_position_finder_interface, l_select_r_t_s_layer_visitor_factory_interface, l_touch_buttons_builder_factory] = jargs
    let l_player_input_id = jr.as_i(l_player_input_id)
        jr.super_init("RTSPlayerGameInput", this, [l_game_canvas, l_input_list, l_player_input_id, l_tower_info_paintable, l_rts_player_layer_interface, l_layer_position_finder_interface, l_select_r_t_s_layer_visitor_factory_interface])
        c1_jfields(this)
        jr.set_field(this, "touchButtonsBuilderFactory", l_touch_buttons_builder_factory)
        let l_basic_color_factory = jr.call_static("BasicColorFactory", "getInstance_0", [])
        jr.set_field(this, "notYoursGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "NOT_YOURS"), jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "PINK"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
        jr.call(jr.call_static("BasicMotionGesturesHandler", "getInstance_0", []), "addListenerInterface_1", [this])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "HumanRTSPlayerGameInput",
        "org.allbinary.game.input.HumanRTSPlayerGameInput",
        "RTSPlayerGameInput",
        ["BaseMotionGestureEventListener"],
        False,
        [#("isDragging", jr.JBool(False)), #("gameStateFactory", jr.JNull), #("rectangleCollisionUtil", jr.JNull), #("touchMotionGestureFactory", jr.JNull), #("PRESSED", jr.JNull), #("RELEASED", jr.JNull), #("touchButtonsBuilderFactory", jr.JNull), #("notYoursGameNotificationEvent", jr.JNull), #("selectedRtsLayer", jr.JNull), #("startPoint", jr.JNull), #("endPoint", jr.JNull), #("POSSIBLE", jr.JNull), #("AT", jr.JNull), #("METHOD", jr.JNull), #("ADDING", jr.JNull), #("SPACE", jr.JNull), #("multiSelectPaintable", jr.JNull)],
        [],
        [
            jr.Method("setAllBinaryGameLayerManager_1", ["AllBinaryGameLayerManager"], False, c1_m11__setallbinarygamelayermanager), 
            jr.Method("processDraggingMotionInput_1", ["AllBinaryLayerManager"], False, c1_m12__processdraggingmotioninput), 
            jr.Method("makeSelection_0", [], False, c1_m20__makeselection), 
            jr.Method("processSelectionBoxMotionInput_1", ["AllBinaryLayerManager"], False, c1_m21__processselectionboxmotioninput), 
            jr.Method("processMotionInput_1", ["AllBinaryLayerManager"], False, c1_m22__processmotioninput), 
            jr.Method("setSelectedRtsFormInput_1", ["RTSFormInput"], False, c1_m23__setselectedrtsforminput), 
            jr.Method("updateFormForLayer_1", ["RTSLayer"], False, c1_m24__updateformforlayer), 
            jr.Method("updateForm_2", ["ScrollSelectionForm", "RTSFormInput"], False, c1_m25__updateform), 
            jr.Method("setSelectedRTSLayer_2", ["CollidableDestroyableDamageableLayer", "GeographicMapCellPosition"], False, c1_m26__setselectedrtslayer), 
            jr.Method("updatePaintable_0", [], False, c1_m28__updatepaintable), 
            jr.Method("paint_1", ["Graphics"], False, c1_m29__paint), 
            jr.Method("onMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m30__onmotiongestureevent), 
            jr.Method("onScrolledMotionGestureEvent_1", ["MotionGestureEvent"], False, c1_m31__onscrolledmotiongestureevent), 
            jr.Method("getSelectedRtsLayer_0", [], False, c1_m32__getselectedrtslayer), 
            jr.Method("setSelectedRtsLayer_1", ["CollidableDestroyableDamageableLayer"], False, c1_m33__setselectedrtslayer), 
            jr.Method("jinit_8", ["AllBinaryGameCanvas", "BasicArrayList", "int", "RTSLayerInfoPaintable", "RTSPlayerLayerInterface", "LayerPositionFinderInterface", "SelectRTSLayerVisitorFactoryInterface", "TouchButtonsBuilderFactory"], False, c1_jinit10)],
        c1_jfields,
        c1_jclinit,
    )
}

