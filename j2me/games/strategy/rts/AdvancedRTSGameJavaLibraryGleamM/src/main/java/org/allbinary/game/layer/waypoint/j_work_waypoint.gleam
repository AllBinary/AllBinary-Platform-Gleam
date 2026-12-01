// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class WorkWaypoint

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("WorkWaypoint", "ID", jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.JInt(25)]))
    jr.JNull
}

fn c1_m3__visit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_unit_layer] = jargs
    jr.method(fn() {
            case jr.truth(jr.ne(jr.aget(jr.call(l_unit_layer, "getGroupInterface_0", []), jr.JInt(0)), jr.aget(jr.call(jr.get_inherited(this, "WorkWaypoint", "ownerLayer"), "getGroupInterface_0", []), jr.JInt(0)))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_size = jr.as_i(jr.call(jr.call_inherited(this, "WorkWaypoint", "getConnectedWaypointList_0", []), "size_0", []))
            case jr.truth(jr.gt(l_size, jr.JInt(0))) {
            True -> {
            let l_occupy_list = jr.call(jr.call(jr.get_inherited(this, "WorkWaypoint", "ownerLayer"), "getGeographicMapCellPositionArea_0", []), "getOccupyingGeographicMapCellPositionList_0", [])
            let l_out_of_resources = jr.cell(jr.JBool(True))
            let l_geological_geographic_map_cell_position = jr.cell(jr.JNull)
            let l_geological_resource = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.call(l_occupy_list, "size_0", [])))
                jr.for_loop("", fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
                jr.set(l_geological_geographic_map_cell_position, jr.call(l_occupy_list, "get_1", [jr.get(l_index)]))
                jr.set(l_geological_resource, jr.call(jr.get(l_geological_geographic_map_cell_position), "getGeologicalResource_0", []))
                case jr.truth(jr.ge(jr.call(jr.get(l_geological_resource), "getTotal_0", []), jr.JInt(1))) {
                    True -> {
                    jr.set(l_out_of_resources, jr.JBool(False))
                    let l_max_resource_load = jr.as_i(jr.to_i(jr.call(l_unit_layer, "getMaxResourceLoad_0", [])))
                    jr.call(jr.get(l_geological_resource), "remove_1", [l_max_resource_load])
                    jr.call(l_unit_layer, "setLoad_1", [l_max_resource_load])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            let l_waypoint_info_hud_paintable = jr.call(jr.get_inherited(this, "WorkWaypoint", "ownerLayer"), "getHudPaintable_0", [])
            case jr.truth(jr.eq(jr.get_inherited(this, "WorkWaypoint", "ownerLayer"), jr.call(l_waypoint_info_hud_paintable, "getRtsLayer_0", []))) {
                True -> {
                jr.call(l_waypoint_info_hud_paintable, "updateSelectionInfo_0", [])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.not(jr.get(l_out_of_resources))) {
                True -> {
                let l_unit_waypoint_behavior = jr.call(l_unit_layer, "getWaypointBehavior_0", [])
                let l_rts_layer = jr.cell(jr.JNull)
                jr.while_loop("", fn() { jr.gt(jr.call(jr.call_inherited(this, "WorkWaypoint", "getConnectedWaypointList_0", []), "size_0", []), jr.JInt(0)) }, fn() {
                    jr.set(l_rts_layer, jr.call(jr.call_inherited(this, "WorkWaypoint", "getConnectedWaypointList_0", []), "get_1", [jr.JInt(0)]))
                    case jr.truth(jr.call(jr.get(l_rts_layer), "isDestroyed_0", [])) {
                        True -> {
                        jr.call(jr.call_inherited(this, "WorkWaypoint", "getConnectedWaypointList_0", []), "remove_1", [jr.get(l_rts_layer)])
                        Nil
                    }
                        False -> {
                        jr.call(l_unit_waypoint_behavior, "insertWaypoint_2", [jr.JInt(0), jr.get(l_rts_layer)])
                        jr.brk("")
                        Nil
                    }
                    }
                    Nil
                })
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m4__gettype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(2))
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer] = jargs
        jr.super_init("Waypoint", this, [l_owner_layer, jr.call_static("WorkSound", "getInstance_0", [])])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "WorkWaypoint",
        "org.allbinary.game.layer.waypoint.WorkWaypoint",
        "Waypoint",
        [],
        False,
        [],
        [#("ID", jr.JNull)],
        [
            jr.Method("visit_1", ["UnitLayer"], False, c1_m3__visit), 
            jr.Method("getType_0", [], False, c1_m4__gettype), 
            jr.Method("jinit_1", ["PathFindingLayerInterface"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

