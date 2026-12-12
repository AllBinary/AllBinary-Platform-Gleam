// Generated Code Do Not Modify
// package org.allbinary.game.input
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ScrollMapPlayerGameInput

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "inputProcessorArray", jr.new_array("L", 1, [jr.get_field(jr.call_static("InputFactory", "getInstance_0", []), "MAX")]))
    jr.set_field(this, "border", jr.as_i(jr.JInt(150)))
    jr.set_field(this, "isSingleKeyProcessing", case jr.truth(jr.call(jr.call_static("Features", "getInstance_0", []), "isFeature_1", [jr.get_field(jr.call_static("InputFeatureFactory", "getInstance_0", []), "SINGLE_KEY_REPEAT_PRESS")])) { True -> jr.JBool(True) False -> jr.call(jr.call_static("Features", "getInstance_0", []), "isFeature_1", [jr.get_field(jr.call_static("InputFeatureFactory", "getInstance_0", []), "SINGLE_KEY_PRESS")]) })
    jr.set_field(this, "scrollMapEvent", jr.new("ScrollMapEvent", [this]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m10__move(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_dx, l_dy] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
        let l_terrain_tiled_layer = jr.call(jr.get_field(this, "geographicMapInterface"), "getAllBinaryTiledLayer_0", [])
        jr.call(l_terrain_tiled_layer, "moveDXY_2", [jr.neg(l_dx), jr.neg(l_dy)])
        jr.call(jr.get_field(this, "scrollMapEvent"), "setDxDy_2", [jr.neg(l_dx), jr.neg(l_dy)])
        jr.call(jr.call_static("ScrollMapEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "scrollMapEvent")])
    jr.JNull
}

fn c1_m11__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "maxBottom", jr.as_i(jr.call(this, "getSpecialHeight_0", [])))
        jr.set_field(this, "maxRight", jr.as_i(jr.call(this, "getSpecialWidth_0", [])))
    jr.JNull
}

fn c1_m12__scrollmiddlex(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_terrain_tiled_layer = jr.call(jr.get_field(this, "geographicMapInterface"), "getAllBinaryTiledLayer_0", [])
        let l_display_info = jr.call_static("DisplayInfoSingleton", "getInstance_0", [])
        jr.call(this, "move_2", [jr.neg(jr.call(l_terrain_tiled_layer, "getXP_0", [])), jr.JInt(0)])
        case jr.truth(jr.lt(jr.call(l_terrain_tiled_layer, "getWidth_0", []), jr.call(l_display_info, "getLastWidth_0", []))) {
            True -> {
            let l_diff_x = jr.as_i(jr.shr(jr.sub(jr.call(l_display_info, "getLastWidth_0", []), jr.call(l_terrain_tiled_layer, "getWidth_0", [])), jr.JInt(1)))
            jr.call(this, "move_2", [jr.neg(l_diff_x), jr.JInt(0)])
            Nil
        }
            False -> {
            let l_diff_x = jr.as_i(jr.shr(jr.sub(jr.call(l_terrain_tiled_layer, "getWidth_0", []), jr.call(l_display_info, "getLastWidth_0", [])), jr.JInt(1)))
            jr.call(this, "move_2", [l_diff_x, jr.JInt(0)])
            Nil
        }
        }
    jr.JNull
}

fn c1_m13__scrolly(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_anchor] = jargs
    let l_anchor = jr.as_i(l_anchor)
        let l_terrain_tiled_layer = jr.call(jr.get_field(this, "geographicMapInterface"), "getAllBinaryTiledLayer_0", [])
        let l_display_info = jr.call_static("DisplayInfoSingleton", "getInstance_0", [])
        case jr.truth(jr.eq(l_anchor, jr.get_static("Graphics", "TOP"))) {
            True -> {
            jr.call(jr.get_inherited(this, "ScrollMapPlayerGameInput", "logUtil"), "putF_3", [jr.JStr("Top"), this, jr.JStr("scrollY")])
            Nil
        }
            False -> case jr.truth(jr.eq(l_anchor, jr.get_static("Graphics", "BOTTOM"))) {
            True -> {
            jr.call(jr.get_inherited(this, "ScrollMapPlayerGameInput", "logUtil"), "putF_3", [jr.JStr("Bottom"), this, jr.JStr("scrollY")])
            let l_diff_y = jr.as_i(jr.sub(jr.call(l_terrain_tiled_layer, "getHeight_0", []), jr.call(l_display_info, "getLastHeight_0", [])))
            jr.call(this, "move_2", [jr.JInt(0), l_diff_y])
            Nil
        }
            False -> case jr.truth(jr.eq(l_anchor, jr.get_static("Graphics", "VCENTER"))) {
            True -> {
            jr.call(jr.get_inherited(this, "ScrollMapPlayerGameInput", "logUtil"), "putF_3", [jr.JStr("Center"), this, jr.JStr("scrollY")])
            let l_diff_y = jr.as_i(jr.div(jr.sub(jr.call(l_terrain_tiled_layer, "getHeight_0", []), jr.call(l_display_info, "getLastHeight_0", [])), jr.JInt(2)))
            jr.call(this, "move_2", [jr.JInt(0), l_diff_y])
            Nil
        }
            False -> {
            jr.throw(jr.new("Exception", [jr.JStr("No Such Anchor Supported")]))
            Nil
        }
        }
        }
        }
    jr.JNull
}

fn c1_m14__up(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_y = jr.as_i(jr.sub(jr.call(jr.call(jr.get_field(this, "geographicMapInterface"), "getAllBinaryTiledLayer_0", []), "getYP_0", []), jr.JInt(10)))
        case jr.truth(jr.call(this, "keepOnMapMinY_1", [l_y])) {
            True -> {
            jr.call(this, "move_2", [jr.JInt(0), jr.JInt(-10)])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m15__down(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_y = jr.as_i(jr.add(jr.neg(jr.call(jr.call(jr.get_field(this, "geographicMapInterface"), "getAllBinaryTiledLayer_0", []), "getYP_0", [])), jr.JInt(10)))
        case jr.truth(jr.call(this, "keepOnMapMaxY_1", [l_y])) {
            True -> {
            jr.call(this, "move_2", [jr.JInt(0), jr.JInt(10)])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m16__right(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_x = jr.as_i(jr.add(jr.call(jr.call(jr.get_field(this, "geographicMapInterface"), "getAllBinaryTiledLayer_0", []), "getYP_0", []), jr.JInt(10)))
        case jr.truth(jr.call(this, "keepOnMapMinX_1", [l_x])) {
            True -> {
            jr.call(this, "move_2", [jr.JInt(10), jr.JInt(0)])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m17__left(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_x = jr.as_i(jr.sub(jr.neg(jr.call(jr.call(jr.get_field(this, "geographicMapInterface"), "getAllBinaryTiledLayer_0", []), "getYP_0", [])), jr.JInt(10)))
        case jr.truth(jr.call(this, "keepOnMapMaxX_1", [l_x])) {
            True -> {
            jr.call(this, "move_2", [jr.JInt(-10), jr.JInt(0)])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m18__initinputprocessors(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.aset(jr.get_field(this, "inputProcessorArray"), jr.get_static("MidpCanvas", "UP"), jr.new("ScrollMapUpGameInputProcessor", [this]))
        jr.aset(jr.get_field(this, "inputProcessorArray"), jr.get_static("MidpCanvas", "DOWN"), jr.new("ScrollMapDownGameInputProcessor", [this]))
        jr.aset(jr.get_field(this, "inputProcessorArray"), jr.get_static("MidpCanvas", "KEY_NUM9"), jr.new("ScrollMapRightGameInputProcessor", [this]))
        jr.aset(jr.get_field(this, "inputProcessorArray"), jr.get_static("MidpCanvas", "KEY_NUM7"), jr.new("ScrollMapLeftGameInputProcessor", [this]))
        jr.call_static("GameInputProcessorUtil", "init_1", [jr.get_field(this, "inputProcessorArray")])
    jr.JNull
}

fn c1_m19__processinputkey(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key] = jargs
    let l_key = jr.as_i(l_key)
        jr.call(jr.aget(jr.get_field(this, "inputProcessorArray"), l_key), "processEvent_2", [jr.call_static("AllBinaryGameLayerManager", "getNullInstance_0", []), jr.get_static("GameKeyEvent", "NONE")])
    jr.JNull
}

fn c1_m20__processinput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_manager] = jargs
        jr.try_catch(fn() {
            let l_size = jr.as_i(jr.call(jr.get_field(this, "inputList"), "size_0", []))
            let l_key = jr.cell(jr.as_i(jr.JInt(0)))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                let l_game_key_event = jr.call(jr.get_field(this, "inputList"), "get_1", [jr.get(l_index)])
                jr.set(l_key, jr.as_i(jr.call(l_game_key_event, "getKey_0", [])))
                jr.call(this, "processInputKey_1", [jr.get(l_key)])
                Nil
            })
                Nil
            }
            case jr.truth(jr.get_field(this, "isSingleKeyProcessing")) {
                True -> {
                jr.call_inherited(this, "ScrollMapPlayerGameInput", "clear_0", [])
                Nil
            }
                False -> {
                jr.call_inherited(this, "ScrollMapPlayerGameInput", "update_0", [])
                Nil
            }
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "ScrollMapPlayerGameInput", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "ScrollMapPlayerGameInput", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "ScrollMapPlayerGameInput", "gameInputStrings"), "PROCESS_INPUT"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m21__getspecialheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_terrain_tiled_layer = jr.call(jr.get_field(this, "geographicMapInterface"), "getAllBinaryTiledLayer_0", [])
            let l_display_info = jr.call_static("DisplayInfoSingleton", "getInstance_0", [])
            case jr.truth(jr.gt(jr.call(l_terrain_tiled_layer, "getHeight_0", []), jr.call(l_display_info, "getLastHeight_0", []))) {
            True -> {
            jr.ret(jr.as_i(jr.sub(jr.call(l_terrain_tiled_layer, "getHeight_0", []), jr.call(l_display_info, "getLastHeight_0", []))))
            Nil
        }
            False -> {
            jr.ret(jr.as_i(jr.add(jr.sub(jr.call(l_display_info, "getLastHeight_0", []), jr.call(l_terrain_tiled_layer, "getHeight_0", [])), jr.call(l_terrain_tiled_layer, "getCellHeight_0", []))))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m22__getspecialwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_terrain_tiled_layer = jr.call(jr.get_field(this, "geographicMapInterface"), "getAllBinaryTiledLayer_0", [])
            let l_display_info = jr.call_static("DisplayInfoSingleton", "getInstance_0", [])
            case jr.truth(jr.gt(jr.call(l_terrain_tiled_layer, "getWidth_0", []), jr.call(l_display_info, "getLastWidth_0", []))) {
            True -> {
            jr.ret(jr.as_i(jr.sub(jr.call(l_terrain_tiled_layer, "getWidth_0", []), jr.call(l_display_info, "getLastWidth_0", []))))
            Nil
        }
            False -> {
            jr.ret(jr.as_i(jr.add(jr.sub(jr.call(l_display_info, "getLastWidth_0", []), jr.call(l_terrain_tiled_layer, "getWidth_0", [])), jr.call(l_terrain_tiled_layer, "getCellWidth_0", []))))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m23__keeponmapmaxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_new_y] = jargs
    let l_new_y = jr.as_i(l_new_y)
    jr.method(fn() {
            let l_y = jr.as_i(jr.call(jr.call(jr.get_field(this, "geographicMapInterface"), "getAllBinaryTiledLayer_0", []), "getYP_0", []))
            case jr.truth(jr.gt(l_y, jr.add(jr.get_field(this, "maxBottom"), jr.get_field(this, "border")))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(True))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m24__keeponmapminy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_new_y] = jargs
    let l_new_y = jr.as_i(l_new_y)
    jr.method(fn() {
            let l_y = jr.as_i(jr.call(jr.call(jr.get_field(this, "geographicMapInterface"), "getAllBinaryTiledLayer_0", []), "getYP_0", []))
            case jr.truth(jr.lt(l_y, jr.neg(jr.get_field(this, "border")))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(True))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m25__keeponmapmaxx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_new_x] = jargs
    let l_new_x = jr.as_i(l_new_x)
    jr.method(fn() {
            let l_x = jr.as_i(jr.call(jr.call(jr.get_field(this, "geographicMapInterface"), "getAllBinaryTiledLayer_0", []), "getXP_0", []))
            case jr.truth(jr.lt(l_x, jr.sub(jr.neg(jr.get_field(this, "maxRight")), jr.get_field(this, "border")))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(True))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m26__keeponmapminx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_new_x] = jargs
    let l_new_x = jr.as_i(l_new_x)
    jr.method(fn() {
            let l_x = jr.as_i(jr.call(jr.call(jr.get_field(this, "geographicMapInterface"), "getAllBinaryTiledLayer_0", []), "getXP_0", []))
            case jr.truth(jr.gt(l_x, jr.get_field(this, "border"))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(True))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_list, l_player_input_id] = jargs
    let l_player_input_id = jr.as_i(l_player_input_id)
        jr.super_init("PlayerGameInput", this, [l_list, jr.new("BasicArrayListD", []), l_player_input_id])
        c1_jfields(this)
        jr.call(this, "initInputProcessors_0", [])
        jr.set_field(this, "geographicMapInterface", l_geographic_map_interface)
        jr.set_field(this, "inputList", l_list)
        jr.call(this, "init_0", [])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ScrollMapPlayerGameInput",
        "org.allbinary.game.input.ScrollMapPlayerGameInput",
        "PlayerGameInput",
        [],
        False,
        [#("inputProcessorArray", jr.JNull), #("border", jr.JInt(0)), #("inputList", jr.JNull), #("isSingleKeyProcessing", jr.JBool(False)), #("geographicMapInterface", jr.JNull), #("maxBottom", jr.JInt(0)), #("maxRight", jr.JInt(0)), #("scrollMapEvent", jr.JNull)],
        [],
        [
            jr.Method("move_2", ["int", "int"], False, c1_m10__move), 
            jr.Method("init_0", [], False, c1_m11__init), 
            jr.Method("scrollMiddleX_0", [], False, c1_m12__scrollmiddlex), 
            jr.Method("scrollY_1", ["int"], False, c1_m13__scrolly), 
            jr.Method("up_0", [], False, c1_m14__up), 
            jr.Method("down_0", [], False, c1_m15__down), 
            jr.Method("right_0", [], False, c1_m16__right), 
            jr.Method("left_0", [], False, c1_m17__left), 
            jr.Method("initInputProcessors_0", [], False, c1_m18__initinputprocessors), 
            jr.Method("processInputKey_1", ["int"], False, c1_m19__processinputkey), 
            jr.Method("processInput_1", ["AllBinaryLayerManager"], False, c1_m20__processinput), 
            jr.Method("getSpecialHeight_0", [], False, c1_m21__getspecialheight), 
            jr.Method("getSpecialWidth_0", [], False, c1_m22__getspecialwidth), 
            jr.Method("keepOnMapMaxY_1", ["int"], False, c1_m23__keeponmapmaxy), 
            jr.Method("keepOnMapMinY_1", ["int"], False, c1_m24__keeponmapminy), 
            jr.Method("keepOnMapMaxX_1", ["int"], False, c1_m25__keeponmapmaxx), 
            jr.Method("keepOnMapMinX_1", ["int"], False, c1_m26__keeponmapminx), 
            jr.Method("jinit_3", ["BasicGeographicMap", "BasicArrayList", "int"], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}

