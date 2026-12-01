// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PathAnimation

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "allBinaryGameLayerManagerP", jr.call_static("AllBinaryGameLayerManager", "getNullInstance_0", []))
    jr.set_field(this, "startColor", jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "RED"))
    jr.set_field(this, "middleColor", jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "BLUE"))
    jr.set_field(this, "endColor", jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "GREEN"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m6__setallbinarygamelayermanager(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager] = jargs
        jr.set_field(this, "allBinaryGameLayerManagerP", l_all_binary_game_layer_manager)
    jr.JNull
}

fn c1_m7__nextframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m11__paintxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.try_catch(fn() {
            let l_waypoint_behavior_base = jr.call(jr.get_field(this, "pathFindingLayer"), "getWaypointBehavior_0", [])
            case jr.truth(jr.ne(l_waypoint_behavior_base, jr.JNull)) {
                True -> {
                let l_geographic_map_cell_history = jr.call(l_waypoint_behavior_base, "getCurrentGeographicMapCellHistory_0", [])
                let l_list = jr.call(l_geographic_map_cell_history, "getTracked_0", [])
                let l_size = jr.as_i(jr.call(l_list, "size_0", []))
                case jr.truth(jr.gt(l_size, jr.JInt(0))) {
                    True -> {
                    let l_geographic_map_composite_interface = jr.get_field(this, "allBinaryGameLayerManagerP")
                    let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
                    let l_tiled_layer = jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", [])
                    let l_geographic_map_cell_position = jr.cell(jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
                    let l_next_point = jr.cell(jr.JNull)
                    let l_point = jr.cell(jr.JNull)
                    let l_start = jr.as_i(jr.sub(l_size, jr.JInt(2)))
                    {
                        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_loop("", fn() { jr.lt(jr.get(l_index), jr.sub(l_size, jr.JInt(1))) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                        case jr.truth(jr.eq(jr.get(l_index), l_start)) {
                            True -> {
                            jr.call_inherited(this, "PathAnimation", "setBasicColorP_1", [jr.get_field(this, "startColor")])
                            jr.call(jr.get_inherited(this, "PathAnimation", "basicSetColorUtil"), "setBasicColorP3_3", [l_graphics, jr.call_inherited(this, "PathAnimation", "getBasicColorP_0", []), jr.call_inherited(this, "PathAnimation", "getColor_0", [])])
                            Nil
                        }
                            False -> case jr.truth(jr.call(l_geographic_map_cell_history, "isVisited_1", [jr.get(l_geographic_map_cell_position)])) {
                            True -> {
                            jr.call_inherited(this, "PathAnimation", "setBasicColorP_1", [jr.get_field(this, "endColor")])
                            jr.call(jr.get_inherited(this, "PathAnimation", "basicSetColorUtil"), "setBasicColorP3_3", [l_graphics, jr.call_inherited(this, "PathAnimation", "getBasicColorP_0", []), jr.call_inherited(this, "PathAnimation", "getColor_0", [])])
                            Nil
                        }
                            False -> {
                            jr.call_inherited(this, "PathAnimation", "setBasicColorP_1", [jr.get_field(this, "middleColor")])
                            jr.call(jr.get_inherited(this, "PathAnimation", "basicSetColorUtil"), "setBasicColorP3_3", [l_graphics, jr.call_inherited(this, "PathAnimation", "getBasicColorP_0", []), jr.call_inherited(this, "PathAnimation", "getColor_0", [])])
                            Nil
                        }
                        }
                        }
                        jr.set(l_geographic_map_cell_position, jr.call(l_list, "get_1", [jr.get(l_index)]))
                        jr.set(l_point, jr.call(jr.get(l_geographic_map_cell_position), "getMidPoint_0", []))
                        jr.set(l_geographic_map_cell_position, jr.call(l_list, "get_1", [jr.add(jr.get(l_index), jr.JInt(1))]))
                        jr.set(l_next_point, jr.call(jr.get(l_geographic_map_cell_position), "getMidPoint_0", []))
                        jr.call(jr.get_field(this, "linePathAnimation"), "paint_4", [l_graphics, jr.get(l_point), jr.get(l_next_point), l_tiled_layer])
                        Nil
                    })
                        Nil
                    }
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.JStr("Cleared Target"), this, jr.get_field(jr.call_static("CanvasStrings", "getInstance_0", []), "PAINT")])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer, l_line_path_animation] = jargs
    jr.super_init("Animation", this, [])
    c1_jfields(this)
        jr.set_field(this, "pathFindingLayer", l_path_finding_layer)
        jr.set_field(this, "linePathAnimation", l_line_path_animation)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PathAnimation",
        "org.allbinary.game.layer.PathAnimation",
        "Animation",
        [],
        False,
        [#("logUtil", jr.JNull), #("linePathAnimation", jr.JNull), #("pathFindingLayer", jr.JNull), #("allBinaryGameLayerManagerP", jr.JNull), #("startColor", jr.JNull), #("middleColor", jr.JNull), #("endColor", jr.JNull)],
        [],
        [
            jr.Method("setAllBinaryGameLayerManager_1", ["AllBinaryGameLayerManager"], False, c1_m6__setallbinarygamelayermanager), 
            jr.Method("nextFrame_0", [], False, c1_m7__nextframe), 
            jr.Method("paintXY_3", ["Graphics", "int", "int"], False, c1_m11__paintxy), 
            jr.Method("jinit_2", ["PathFindingLayerInterface", "LinePathAnimation"], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

