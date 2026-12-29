// Generated Code Do Not Modify
// package org.allbinary.game.input
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RTSPlayerGameInput

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "inputProcessorArray", jr.new_array("L", 1, [jr.get_field(jr.call_static("InputFactory", "getInstance_0", []), "MAX")]))
    jr.set_field(this, "removeInputProcessorArray", jr.new_array("L", 1, [jr.get_field(jr.call_static("InputFactory", "getInstance_0", []), "MAX")]))
    jr.set_field(this, "isSingleKeyProcessing", case jr.truth(jr.call(jr.call_static("Features", "getInstance_0", []), "isFeature_1", [jr.get_field(jr.call_static("InputFeatureFactory", "getInstance_0", []), "SINGLE_KEY_REPEAT_PRESS")])) { True -> jr.JBool(True) False -> jr.call(jr.call_static("Features", "getInstance_0", []), "isFeature_1", [jr.get_field(jr.call_static("InputFeatureFactory", "getInstance_0", []), "SINGLE_KEY_PRESS")]) })
    jr.set_field(this, "motionGestureInputList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "selectedRtsFormInput", jr.call_static("NullRTSFormInputFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m14__setallbinarygamelayermanager(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager] = jargs
        jr.call(jr.get_field(this, "selectedRTSLayerPlayerGameInput"), "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
        case jr.truth(jr.ne(jr.get_field(this, "selectedRtsFormInput"), jr.call_static("NullRTSFormInputFactory", "getInstance_0", []))) {
            True -> {
            jr.call(jr.get_field(this, "selectedRtsFormInput"), "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m15__ondisplaychangeevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_display_change_event] = jargs
        jr.try_catch(fn() {
            jr.call(jr.get_inherited(this, "RTSPlayerGameInput", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "RTSPlayerGameInput", "commonStrings"), "START"), this, jr.JStr("onDisplayChangeEvent")])
            jr.call(jr.call(this, "getRTSLayerInfoPaintable_0", []), "update_0", [])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "RTSPlayerGameInput", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "RTSPlayerGameInput", "commonStrings"), "EXCEPTION"), this, jr.JStr("onDisplayChangeEvent"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m16__left(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.call(jr.get_field(this, "rtsPlayerLayerInterface"), "getCurrentScrollSelectionForm_0", []), "processInputKey_1", [jr.get_static("MidpCanvas", "LEFT")])
    jr.JNull
}

fn c1_m17__right(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.call(jr.get_field(this, "rtsPlayerLayerInterface"), "getCurrentScrollSelectionForm_0", []), "processInputKey_1", [jr.get_static("MidpCanvas", "RIGHT")])
    jr.JNull
}

fn c1_m18__initinputprocessors(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.aset(jr.get_field(this, "inputProcessorArray"), jr.get_static("MidpCanvas", "LEFT"), jr.new("RTSPlayerLeftGameInputProcessor", [this]))
        jr.aset(jr.get_field(this, "inputProcessorArray"), jr.get_static("MidpCanvas", "KEY_NUM0"), jr.aget(jr.get_field(this, "inputProcessorArray"), jr.get_static("MidpCanvas", "LEFT")))
        jr.aset(jr.get_field(this, "inputProcessorArray"), jr.get_static("MidpCanvas", "RIGHT"), jr.new("RTSPlayerRightGameInputProcessor", [this]))
        jr.aset(jr.get_field(this, "inputProcessorArray"), jr.get_static("MidpCanvas", "KEY_POUND"), jr.aget(jr.get_field(this, "inputProcessorArray"), jr.get_static("MidpCanvas", "RIGHT")))
        jr.aset(jr.get_field(this, "removeInputProcessorArray"), jr.get_static("MidpCanvas", "KEY_NUM1"), jr.new("RTSPlayerFireGameInputProcessor", [this]))
        jr.aset(jr.get_field(this, "removeInputProcessorArray"), jr.get_static("MidpCanvas", "KEY_NUM3"), jr.aget(jr.get_field(this, "removeInputProcessorArray"), jr.get_static("MidpCanvas", "KEY_NUM1")))
        jr.aset(jr.get_field(this, "removeInputProcessorArray"), jr.get_static("MidpCanvas", "KEY_NUM3"), jr.aget(jr.get_field(this, "removeInputProcessorArray"), jr.get_static("MidpCanvas", "KEY_NUM1")))
        jr.aset(jr.get_field(this, "removeInputProcessorArray"), jr.get_static("MidpCanvas", "LEFT"), jr.aget(jr.get_field(this, "removeInputProcessorArray"), jr.get_static("MidpCanvas", "KEY_NUM1")))
        jr.aset(jr.get_field(this, "removeInputProcessorArray"), jr.get_static("MidpCanvas", "RIGHT"), jr.aget(jr.get_field(this, "removeInputProcessorArray"), jr.get_static("MidpCanvas", "KEY_NUM1")))
        jr.aset(jr.get_field(this, "removeInputProcessorArray"), jr.get_static("MidpCanvas", "KEY_NUM0"), jr.aget(jr.get_field(this, "removeInputProcessorArray"), jr.get_static("MidpCanvas", "KEY_NUM1")))
        jr.aset(jr.get_field(this, "removeInputProcessorArray"), jr.get_static("MidpCanvas", "KEY_POUND"), jr.aget(jr.get_field(this, "removeInputProcessorArray"), jr.get_static("MidpCanvas", "KEY_NUM1")))
        jr.call_static("GameInputProcessorUtil", "init_1", [jr.get_field(this, "inputProcessorArray")])
        jr.call_static("GameInputProcessorUtil", "init_1", [jr.get_field(this, "removeInputProcessorArray")])
    jr.JNull
}

fn c1_m19__processinput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_manager] = jargs
        jr.try_catch(fn() {
            jr.call(this, "processMotionInput_1", [l_layer_manager])
            let l_size = jr.as_i(jr.call(jr.get_field(this, "inputList"), "size_0", []))
            let l_key = jr.cell(jr.as_i(jr.JInt(0)))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                let l_game_key_event = jr.call(jr.get_field(this, "inputList"), "get_1", [jr.get(l_index)])
                jr.set(l_key, jr.as_i(jr.call(l_game_key_event, "getKey_0", [])))
                jr.call(jr.call(this, "getScrollPlayerGameInput_0", []), "processInputKey_1", [jr.get(l_key)])
                jr.call(jr.call(this, "getSelectedBuildingPlayerGameInput_0", []), "processInputKey_1", [jr.get(l_key)])
                jr.call(jr.aget(jr.get_field(this, "inputProcessorArray"), jr.get(l_key)), "processEvent_2", [l_layer_manager, l_game_key_event])
                jr.call(jr.aget(jr.get_field(this, "removeInputProcessorArray"), jr.get(l_key)), "processEvent_2", [l_layer_manager, l_game_key_event])
                Nil
            })
                Nil
            }
            case jr.truth(jr.call(this, "isIsSingleKeyProcessing_0", [])) {
                True -> {
                jr.call_inherited(this, "RTSPlayerGameInput", "clear_0", [])
                Nil
            }
                False -> {
                jr.call_inherited(this, "RTSPlayerGameInput", "update_0", [])
                Nil
            }
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "RTSPlayerGameInput", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "RTSPlayerGameInput", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "RTSPlayerGameInput", "gameInputStrings"), "PROCESS_INPUT"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m20__processmotioninput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_manager] = jargs
    jr.JNull
}

fn c1_m21__select(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_motion_gesture_event] = jargs
        let l_point = jr.call(l_motion_gesture_event, "getCurrentPoint_0", [])
        let l_geographic_map_composite_interface = jr.call(jr.get_field(this, "gameCanvas"), "getLayerManager_0", [])
        let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
        let l_all_binary_tiled_layer = jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", [])
        let l_x = jr.as_i(jr.add(jr.call(l_point, "getX_0", []), jr.call(l_all_binary_tiled_layer, "getXP_0", [])))
        let l_y = jr.as_i(jr.add(jr.call(l_point, "getY_0", []), jr.call(l_all_binary_tiled_layer, "getYP_0", [])))
        let l_geographic_map_cell_position = jr.cell(jr.call(l_geographic_map_interface, "getCellPositionAtXYNoThrow_2", [l_x, l_y]))
        case jr.truth(jr.ne(jr.get(l_geographic_map_cell_position), jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) {
            True -> {
            jr.call(jr.call_static("SecondaryPlayerQueueFactory", "getInstance_0", []), "add_1", [jr.call_static("SelectSound", "getInstance_0", [])])
            let l_layer = jr.cell(jr.call(jr.get_field(this, "layerPositionFinderInterface"), "getLayerInterface_1", [jr.get(l_geographic_map_cell_position)]))
            case jr.truth(jr.eq(jr.get(l_layer), jr.get_static("AllBinaryLayer", "NULL_ALLBINARY_LAYER"))) {
                True -> {
                jr.set(l_layer, jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
                Nil
            }
                False -> {
                jr.set(l_geographic_map_cell_position, jr.call(l_geographic_map_interface, "getCellPositionAtXY_2", [jr.call(jr.get(l_layer), "getXP_0", []), jr.call(jr.get(l_layer), "getYP_0", [])]))
                Nil
            }
            }
            let l_found_r_t_s_layer = jr.get(l_layer)
            jr.call(this, "setSelectedRTSLayer_2", [l_found_r_t_s_layer, jr.get(l_geographic_map_cell_position)])
            Nil
        }
            False -> {
            let l_common_labels = jr.call_static("CommonLabels", "getInstance_0", [])
            jr.call(jr.get_inherited(this, "RTSPlayerGameInput", "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("Off Of Map -")]), "append_1", [jr.get_field(l_common_labels, "WIDTH_LABEL")]), "appendint_1", [jr.to_i(jr.call(l_all_binary_tiled_layer, "getWidth_0", []))]), "append_1", [jr.get_field(l_common_labels, "HEIGHT_LABEL")]), "appendint_1", [jr.to_i(jr.call(l_all_binary_tiled_layer, "getHeight_0", []))]), "toString_0", []), this, jr.JStr("select")])
            Nil
        }
        }
    jr.JNull
}

fn c1_m22__setselectedrtslayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer, l_geographic_map_cell_position] = jargs
        jr.call(jr.call(this, "getSelectedBuildingPlayerGameInput_0", []), "setSelectedRTSLayer_1", [l_rts_layer])
    jr.JNull
}

fn c1_m23__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        let l_geographic_map_cell_position = jr.call(jr.call(this, "getSelectedRtsFormInput_0", []), "getSelectedGeographicCellPosition_0", [])
        let l_geographic_map_composite_interface = jr.call(jr.get_field(this, "gameCanvas"), "getLayerManager_0", [])
        let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
        let l_all_binary_tiled_layer = jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", [])
        jr.call(l_graphics, "setColor_1", [jr.call(jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "GREEN"), "intValue_0", [])])
        let l_list = jr.call(jr.call(this, "getSelectedBuildingPlayerGameInput_0", []), "getPaintSelectedRTSLayersList_0", [])
        let l_width = jr.cell(jr.as_i(jr.JInt(0)))
        let l_height = jr.cell(jr.as_i(jr.JInt(0)))
        case jr.truth(jr.gt(jr.call(l_list, "size_0", []), jr.JInt(0))) {
            True -> {
            {
                let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_list, "size_0", []), jr.JInt(1))))
                jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
                let l_rts_layer = jr.call(l_list, "get_1", [jr.get(l_index)])
                jr.set(l_width, jr.as_i(jr.call(l_rts_layer, "getWidth_0", [])))
                jr.set(l_height, jr.as_i(jr.call(l_rts_layer, "getHeight_0", [])))
                jr.call(l_graphics, "drawRect_4", [jr.sub(jr.call(l_rts_layer, "getXP_0", []), jr.call(l_all_binary_tiled_layer, "getXP_0", [])), jr.sub(jr.call(l_rts_layer, "getYP_0", []), jr.call(l_all_binary_tiled_layer, "getYP_0", [])), jr.get(l_width), jr.get(l_height)])
                Nil
            })
                Nil
            }
            Nil
        }
            False -> case jr.truth(jr.ne(l_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) {
            True -> {
            let l_point = jr.call(l_geographic_map_cell_position, "getPoint_0", [])
            jr.set(l_width, jr.as_i(jr.call(l_all_binary_tiled_layer, "getCellWidth_0", [])))
            jr.set(l_height, jr.as_i(jr.call(l_all_binary_tiled_layer, "getCellHeight_0", [])))
            jr.call(l_graphics, "drawRect_4", [jr.sub(jr.call(l_point, "getX_0", []), jr.call(l_all_binary_tiled_layer, "getXP_0", [])), jr.sub(jr.call(l_point, "getY_0", []), jr.call(l_all_binary_tiled_layer, "getYP_0", [])), jr.get(l_width), jr.get(l_height)])
            Nil
        }
            False -> Nil
        }
        }
    jr.JNull
}

fn c1_m24__updatepaintable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m25__getselectedbuildingplayergameinput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "selectedRTSLayerPlayerGameInput")
}

fn c1_m26__getselectedrtsforminput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "selectedRtsFormInput")
}

fn c1_m27__setselectedrtsforminput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_selected_rts_form_input] = jargs
        jr.call(jr.get_inherited(this, "RTSPlayerGameInput", "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("RTSFormInput: ")]), "append_1", [jr.call(jr.call_static("StringUtil", "getInstance_0", []), "toString_1", [l_selected_rts_form_input])]), "toString_0", []), this, jr.JStr("setSelectedRtsFormInput")])
        jr.set_field(this, "selectedRtsFormInput", l_selected_rts_form_input)
    jr.JNull
}

fn c1_m28__getrtsplayerlayerinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "rtsPlayerLayerInterface")
}

fn c1_m29__getrtslayerinfopaintable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "towerInfoPaintable")
}

fn c1_m30__getmotiongestureinputlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "motionGestureInputList")
}

fn c1_m31__getgamecanvas(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "gameCanvas")
}

fn c1_m32__isissinglekeyprocessing(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "isSingleKeyProcessing")
}

fn c1_m33__getscrollplayergameinput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "scrollPlayerGameInput")
}

fn c1_jinit13(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_canvas, l_input_list, l_player_input_id, l_tower_info_paintable, l_rts_player_layer_interface, l_layer_position_finder_interface, l_select_r_t_s_layer_visitor_factory_interface] = jargs
    let l_player_input_id = jr.as_i(l_player_input_id)
        jr.super_init("PlayerGameInput", this, [l_input_list, jr.new("BasicArrayListD", []), l_player_input_id])
        c1_jfields(this)
        jr.call(this, "initInputProcessors_0", [])
        jr.set_field(this, "gameCanvas", l_game_canvas)
        jr.set_field(this, "inputList", l_input_list)
        jr.set_field(this, "towerInfoPaintable", l_tower_info_paintable)
        jr.set_field(this, "rtsPlayerLayerInterface", l_rts_player_layer_interface)
        jr.set_field(this, "selectedRTSLayerPlayerGameInput", jr.new("SelectedRTSLayersPlayerGameInput", [jr.call(this, "getRTSLayerInfoPaintable_0", []), jr.call(this, "getRtsPlayerLayerInterface_0", []), jr.get_field(this, "inputList"), l_player_input_id, l_select_r_t_s_layer_visitor_factory_interface]))
        case jr.truth(jr.ne(jr.get_field(this, "rtsPlayerLayerInterface"), jr.get_static("NullRTSLayer", "NULL_RTS_LAYER"))) {
            True -> {
            jr.call(this, "setSelectedRtsFormInput_1", [jr.call(jr.get_field(this, "rtsPlayerLayerInterface"), "getRTSFormInput_0", [])])
            Nil
        }
            False -> Nil
        }
        let l_geographic_map_composite_interface = jr.call(jr.get_field(this, "gameCanvas"), "getLayerManager_0", [])
        let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
        jr.set_field(this, "scrollPlayerGameInput", jr.new("ScrollMapPlayerGameInput", [l_geographic_map_interface, jr.get_field(this, "inputList"), l_player_input_id]))
        jr.set_field(this, "layerPositionFinderInterface", l_layer_position_finder_interface)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RTSPlayerGameInput",
        "org.allbinary.game.input.RTSPlayerGameInput",
        "PlayerGameInput",
        [],
        False,
        [#("inputProcessorArray", jr.JNull), #("removeInputProcessorArray", jr.JNull), #("inputList", jr.JNull), #("isSingleKeyProcessing", jr.JBool(False)), #("gameCanvas", jr.JNull), #("motionGestureInputList", jr.JNull), #("scrollPlayerGameInput", jr.JNull), #("selectedRTSLayerPlayerGameInput", jr.JNull), #("towerInfoPaintable", jr.JNull), #("rtsPlayerLayerInterface", jr.JNull), #("layerPositionFinderInterface", jr.JNull), #("selectedRtsFormInput", jr.JNull)],
        [],
        [
            jr.Method("setAllBinaryGameLayerManager_1", ["AllBinaryGameLayerManager"], False, c1_m14__setallbinarygamelayermanager), 
            jr.Method("onDisplayChangeEvent_1", ["DisplayChangeEvent"], False, c1_m15__ondisplaychangeevent), 
            jr.Method("left_0", [], False, c1_m16__left), 
            jr.Method("right_0", [], False, c1_m17__right), 
            jr.Method("initInputProcessors_0", [], False, c1_m18__initinputprocessors), 
            jr.Method("processInput_1", ["AllBinaryLayerManager"], False, c1_m19__processinput), 
            jr.Method("processMotionInput_1", ["AllBinaryLayerManager"], False, c1_m20__processmotioninput), 
            jr.Method("select_1", ["MotionGestureEvent"], False, c1_m21__select), 
            jr.Method("setSelectedRTSLayer_2", ["CollidableDestroyableDamageableLayer", "GeographicMapCellPosition"], False, c1_m22__setselectedrtslayer), 
            jr.Method("paint_1", ["Graphics"], False, c1_m23__paint), 
            jr.Method("updatePaintable_0", [], False, c1_m24__updatepaintable), 
            jr.Method("getSelectedBuildingPlayerGameInput_0", [], False, c1_m25__getselectedbuildingplayergameinput), 
            jr.Method("getSelectedRtsFormInput_0", [], False, c1_m26__getselectedrtsforminput), 
            jr.Method("setSelectedRtsFormInput_1", ["RTSFormInput"], False, c1_m27__setselectedrtsforminput), 
            jr.Method("getRtsPlayerLayerInterface_0", [], False, c1_m28__getrtsplayerlayerinterface), 
            jr.Method("getRTSLayerInfoPaintable_0", [], False, c1_m29__getrtslayerinfopaintable), 
            jr.Method("getMotionGestureInputList_0", [], False, c1_m30__getmotiongestureinputlist), 
            jr.Method("getGameCanvas_0", [], False, c1_m31__getgamecanvas), 
            jr.Method("isIsSingleKeyProcessing_0", [], False, c1_m32__isissinglekeyprocessing), 
            jr.Method("getScrollPlayerGameInput_0", [], False, c1_m33__getscrollplayergameinput), 
            jr.Method("jinit_7", ["AllBinaryGameCanvas", "BasicArrayList", "int", "RTSLayerInfoPaintable", "RTSPlayerLayerInterface", "LayerPositionFinderInterface", "SelectRTSLayerVisitorFactoryInterface"], False, c1_jinit13)],
        c1_jfields,
        c1_jclinit,
    )
}

