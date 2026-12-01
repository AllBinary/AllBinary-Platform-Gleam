// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class MultipassNoCacheWaypoint

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__setallbinarygamelayermanager(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager] = jargs
        jr.call_super("WaypointBase", this, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
    jr.JNull
}

fn c1_m5__releasecachedpaths(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m6__getpathfindinginfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
    jr.method(fn() {
            let l_start_geographic_map_cell_position = l_geographic_map_cell_position
            let l_end_geographic_map_cell_position = jr.call(this, "getEndGeographicMapCellPosition_1", [l_start_geographic_map_cell_position])
            case jr.truth(jr.eq(l_end_geographic_map_cell_position, jr.JNull)) {
            True -> {
            jr.ret(jr.get_static("PathFindingInfo", "NULL_PATH_FINDING_INFO"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.eq(l_start_geographic_map_cell_position, l_end_geographic_map_cell_position)) {
            True -> {
            case jr.truth(jr.call(jr.get_field(this, "ownerLayer"), "shouldHandleStartSameAsEnd_0", [])) {
                True -> {
                jr.ret(jr.get_static("PathFindingInfo", "NULL_PATH_FINDING_INFO"))
                Nil
            }
                False -> {
                jr.throw(jr.new("Exception", [jr.concat(jr.JStr("Start should not be End: "), l_end_geographic_map_cell_position)]))
                Nil
            }
            }
            Nil
        }
            False -> Nil
        }
            let l_geographic_map_composite_interface = jr.get_inherited(this, "MultipassNoCacheWaypoint", "allBinaryGameLayerManagerP")
            let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
            let l_race_track_geographic_map = l_geographic_map_interface
            let l_race_track_geographic_map_cell_type_factory = jr.call(l_race_track_geographic_map, "getGeographicMapCellTypeFactory_0", [])
            let l_custom_map_generator = jr.call(l_race_track_geographic_map, "getCustomMapGenerator_0", [])
            jr.call(l_custom_map_generator, "copyMapIntoCustomMap_0", [])
            let l_custom_map_array = jr.call(l_custom_map_generator, "getCustomMapArray_0", [])
            jr.aset(jr.aget(l_custom_map_array, jr.call(l_start_geographic_map_cell_position, "getRow_0", [])), jr.call(l_start_geographic_map_cell_position, "getColumn_0", []), jr.call(l_race_track_geographic_map_cell_type_factory, "getStartType_0", []))
            jr.aset(jr.aget(l_custom_map_array, jr.call(l_end_geographic_map_cell_position, "getRow_0", [])), jr.call(l_end_geographic_map_cell_position, "getColumn_0", []), jr.call(l_race_track_geographic_map_cell_type_factory, "getEndType_0", []))
            let l_path_finding_info = jr.call(jr.call_static("PathFindingInfoFactory", "getInstance_0", []), "getInstancePathFindingInfo_2", [l_race_track_geographic_map, l_custom_map_array])
            jr.ret(l_path_finding_info)
        jr.JNull
    })
}

fn c1_m7__getpathslist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position, l_path_finding_info, l_multipass_state] = jargs
    jr.method(fn() {
            jr.try_catch(fn() {
            case jr.truth(jr.eq(l_path_finding_info, jr.JNull)) {
                True -> {
                jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.concat(jr.JStr("pathFindingInfo: "), l_path_finding_info), this, jr.JStr("getPathsList")])
                jr.ret(jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getImmutableInstance_0", []))
                Nil
            }
                False -> Nil
            }
            let l_geographic_map_composite_interface = jr.get_inherited(this, "MultipassNoCacheWaypoint", "allBinaryGameLayerManagerP")
            let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
            let l_list = jr.call(jr.call_static("PathGenerator", "getInstance_0", []), "createN_4", [l_geographic_map_interface, l_path_finding_info, jr.JInt(2), l_multipass_state])
            case jr.truth(case jr.truth(jr.ne(l_list, jr.JNull)) { True -> jr.ne(l_list, jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getImmutableInstance_0", [])) False -> jr.JBool(False) }) {
                True -> {
                case jr.truth(jr.lt(jr.call(l_list, "size_0", []), jr.JInt(1))) {
                    True -> {
                    jr.throw(jr.new("Exception", [jr.JStr("Path may have been cleared by clearing caching")]))
                    Nil
                }
                    False -> Nil
                }
                jr.ret(l_list)
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getImmutableInstance_0", []))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.JStr("getPathsList"), l_e])
            jr.ret(jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getImmutableInstance_0", []))
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_m8__getendgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start_geographic_map_cell_position] = jargs
        let l_end_list = jr.call(jr.get_field(this, "ownerLayer"), "getEndGeographicMapCellPositionList_0", [])
        let l_end_geographic_map_cell_position = jr.cell(jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getRandom_1", [l_end_list]))
        case jr.truth(jr.eq(l_start_geographic_map_cell_position, jr.get(l_end_geographic_map_cell_position))) {
            True -> {
            {
                let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_end_list, "size_0", []), jr.JInt(1))))
                jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
                jr.set(l_end_geographic_map_cell_position, jr.call(l_end_list, "get_1", [jr.get(l_index)]))
                case jr.truth(jr.ne(l_start_geographic_map_cell_position, jr.get(l_end_geographic_map_cell_position))) {
                    True -> {
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
    jr.get(l_end_geographic_map_cell_position)
}

fn c1_m9__onevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object] = jargs
        jr.call_static("ForcedLogUtil", "log_2", [jr.get_field(jr.call_static("EventStrings", "getInstance_0", []), "PERFORMANCE_MESSAGE"), this])
    jr.JNull
}

fn c1_m10__onbuildingevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event] = jargs
    jr.JNull
}

fn c1_m11__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.call_inherited(this, "MultipassNoCacheWaypoint", "getConnectedWaypointList_0", []), "clear_0", [])
    jr.JNull
}

fn c1_m12__visit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_unit_layer] = jargs
    jr.method(fn() {
            case jr.truth(jr.ne(jr.aget(jr.call(l_unit_layer, "getGroupInterface_0", []), jr.JInt(0)), jr.aget(jr.call(jr.get_field(this, "ownerLayer"), "getGroupInterface_0", []), jr.JInt(0)))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_size = jr.as_i(jr.call(jr.call_inherited(this, "MultipassNoCacheWaypoint", "getConnectedWaypointList_0", []), "size_0", []))
            case jr.truth(jr.gt(l_size, jr.JInt(0))) {
            True -> {
            let l_unit_waypoint_behavior = jr.call(l_unit_layer, "getWaypointBehavior_0", [])
            jr.while_loop("", fn() { jr.gt(jr.call(jr.call_inherited(this, "MultipassNoCacheWaypoint", "getConnectedWaypointList_0", []), "size_0", []), jr.JInt(0)) }, fn() {
                let l_rts_layer = jr.call(jr.call_inherited(this, "MultipassNoCacheWaypoint", "getConnectedWaypointList_0", []), "get_1", [jr.JInt(0)])
                case jr.truth(jr.call(l_rts_layer, "isDestroyed_0", [])) {
                    True -> {
                    jr.call(jr.call_inherited(this, "MultipassNoCacheWaypoint", "getConnectedWaypointList_0", []), "remove_1", [l_rts_layer])
                    Nil
                }
                    False -> {
                    jr.call(l_unit_layer, "handleCost_1", [jr.get_field(this, "ownerLayer")])
                    jr.call(l_unit_waypoint_behavior, "insertWaypoint_2", [jr.JInt(0), l_rts_layer])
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
        jr.JNull
    })
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer, l_sound] = jargs
        jr.super_init("WaypointBase", this, [l_sound])
        c1_jfields(this)
        jr.set_field(this, "ownerLayer", l_owner_layer)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "MultipassNoCacheWaypoint",
        "org.allbinary.game.layer.waypoint.MultipassNoCacheWaypoint",
        "WaypointBase",
        ["BuildingEventListenerInterface"],
        False,
        [#("logUtil", jr.JNull), #("ownerLayer", jr.JNull)],
        [],
        [
            jr.Method("setAllBinaryGameLayerManager_1", ["AllBinaryGameLayerManager"], False, c1_m4__setallbinarygamelayermanager), 
            jr.Method("releaseCachedPaths_0", [], False, c1_m5__releasecachedpaths), 
            jr.Method("getPathFindingInfo_1", ["GeographicMapCellPosition"], False, c1_m6__getpathfindinginfo), 
            jr.Method("getPathsList_3", ["GeographicMapCellPosition", "PathFindingInfo", "MultipassState"], False, c1_m7__getpathslist), 
            jr.Method("getEndGeographicMapCellPosition_1", ["GeographicMapCellPosition"], False, c1_m8__getendgeographicmapcellposition), 
            jr.Method("onEvent_1", ["AllBinaryEventObject"], False, c1_m9__onevent), 
            jr.Method("onBuildingEvent_1", ["RTSLayerEvent"], False, c1_m10__onbuildingevent), 
            jr.Method("reset_0", [], False, c1_m11__reset), 
            jr.Method("visit_1", ["PathFindingLayerInterface"], False, c1_m12__visit), 
            jr.Method("jinit_2", ["PathFindingLayerInterface", "Sound"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

