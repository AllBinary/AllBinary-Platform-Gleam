// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class WaypointSelectedLogHelper

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonSeps", jr.call_static("CommonSeps", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("WaypointSelectedLogHelper", "instanceC", jr.new("WaypointSelectedLogHelper", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("WaypointSelectedLogHelper", "instanceC")
}

fn c1_m6__onwaypointevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_advanced_r_t_s_game_layer] = jargs
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" onWaypointEvent: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_advanced_r_t_s_game_layer, "getName_0", [])])
        case jr.truth(jr.ne(jr.call(l_advanced_r_t_s_game_layer, "getParentLayer_0", []), jr.JNull)) {
            True -> {
            jr.call(l_string_buffer, "append_1", [jr.JStr(" With Parent: ")])
            jr.call(l_string_buffer, "append_1", [jr.call(jr.call(l_advanced_r_t_s_game_layer, "getParentLayer_0", []), "getName_0", [])])
            Nil
        }
            False -> Nil
        }
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("onWaypointEvent")])
    jr.JNull
}

fn c1_m7__addwaypointfrombuilding(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_advanced_r_t_s_game_layer] = jargs
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Adding Waypoint: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_advanced_r_t_s_game_layer, "getName_0", [])])
        case jr.truth(jr.ne(jr.call(l_advanced_r_t_s_game_layer, "getParentLayer_0", []), jr.JNull)) {
            True -> {
            jr.call(l_string_buffer, "append_1", [jr.JStr(" With Parent: ")])
            jr.call(l_string_buffer, "append_1", [jr.call(jr.call(l_advanced_r_t_s_game_layer, "getParentLayer_0", []), "getName_0", [])])
            Nil
        }
            False -> Nil
        }
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selected: onWaypointEvent")])
    jr.JNull
}

fn c1_m8__addwaypointfrombuildinglist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_advanced_r_t_s_game_layer, l_list] = jargs
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Waypoints: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.get_field(this, "stringUtil"), "toString_1", [l_list])])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selected: onWaypointEvent")])
    jr.JNull
}

fn c1_m9__insertwaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_index, l_rts_layer, l_waypoint_name] = jargs
    let l_index = jr.as_i(l_index)
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
        jr.call(l_string_buffer, "append_1", [l_waypoint_name])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Insert: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_rts_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" for Waypoint: ")])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selected: insertWaypoint")])
    jr.JNull
}

fn c1_m10__insertwaypointlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_index, l_rts_layer, l_waypoint_name, l_list] = jargs
    let l_index = jr.as_i(l_index)
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
        jr.call(l_string_buffer, "append_1", [l_waypoint_name])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Insert: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_rts_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Waypoints: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.get_field(this, "stringUtil"), "toString_1", [l_list])])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selected: insertWaypoint")])
    jr.JNull
}

fn c1_m11__setrandomgeographicmapcellhistorylist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_paths_list] = jargs
        let l_size = jr.as_i(jr.call(l_paths_list, "size_0", []))
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.call_static("CommonLabels", "getInstance_0", []), "START")])
        jr.call(l_string_buffer, "appendint_1", [l_size])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" -> ")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.get_field(this, "stringUtil"), "toString_1", [l_paths_list])])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selected: setRandomGeographicMapCellHistory")])
    jr.JNull
}

fn c1_m12__moveawayfrombuilding(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" Trying to move away from building")]), "toString_0", []), this, jr.JStr("selected: moveAwayFromBuilding")])
    jr.JNull
}

fn c1_m13__needtomove(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_unit_waypoint_behavior] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.call(l_unit_waypoint_behavior, "getMovementLogicAsString_0", [])]), "toString_0", []), this, jr.JStr("needToMove")])
    jr.JNull
}

fn c1_m14__setrandomgeographicmapcellhistory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" pathsList is null")]), "toString_0", []), this, jr.JStr("setRandomGeographicMapCellHistory")])
    jr.JNull
}

fn c1_m15__setcurrentpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_existing_current_path_geographic_map_cell_position, l_current_path_geographic_map_cell_position] = jargs
        case jr.truth(jr.eq(l_existing_current_path_geographic_map_cell_position, jr.JNull)) {
            True -> {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" currentPathGeographicMapCellPosition: ")]), "append_1", [jr.call(jr.get_field(this, "stringUtil"), "toString_1", [l_current_path_geographic_map_cell_position])]), "toString_0", []), this, jr.JStr("setCurrentPathGeographicMapCellPosition")])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m16__setnextunvisitedpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_existing_next_unvisited_path_geographic_map_cell_position, l_next_unvisited_path_geographic_map_cell_position] = jargs
        case jr.truth(jr.ne(l_existing_next_unvisited_path_geographic_map_cell_position, l_next_unvisited_path_geographic_map_cell_position)) {
            True -> {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" nextUnvisitedPathGeographicMapCellPosition: ")]), "append_1", [jr.call(jr.get_field(this, "stringUtil"), "toString_1", [l_next_unvisited_path_geographic_map_cell_position])]), "toString_0", []), this, jr.JStr("setNextUnvisitedPathGeographicMapCellPosition")])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("WaypointLogHelper", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "WaypointSelectedLogHelper",
        "org.allbinary.game.layer.waypoint.WaypointSelectedLogHelper",
        "WaypointLogHelper",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonSeps", jr.JNull), #("stringUtil", jr.JNull)],
        [#("instanceC", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("onWaypointEvent_2", ["PathFindingLayerInterface", "PathFindingLayerInterface"], False, c1_m6__onwaypointevent), 
            jr.Method("addWaypointFromBuilding_2", ["PathFindingLayerInterface", "PathFindingLayerInterface"], False, c1_m7__addwaypointfrombuilding), 
            jr.Method("addWaypointFromBuildingList_3", ["PathFindingLayerInterface", "PathFindingLayerInterface", "BasicArrayList"], False, c1_m8__addwaypointfrombuildinglist), 
            jr.Method("insertWaypoint_4", ["PathFindingLayerInterface", "int", "CollidableDestroyableDamageableLayer", "String"], False, c1_m9__insertwaypoint), 
            jr.Method("insertWaypointList_5", ["PathFindingLayerInterface", "int", "CollidableDestroyableDamageableLayer", "String", "BasicArrayList"], False, c1_m10__insertwaypointlist), 
            jr.Method("setRandomGeographicMapCellHistoryList_2", ["PathFindingLayerInterface", "BasicArrayList"], False, c1_m11__setrandomgeographicmapcellhistorylist), 
            jr.Method("moveAwayFromBuilding_1", ["PathFindingLayerInterface"], False, c1_m12__moveawayfrombuilding), 
            jr.Method("needToMove_2", ["PathFindingLayerInterface", "WaypointBehaviorBase"], False, c1_m13__needtomove), 
            jr.Method("setRandomGeographicMapCellHistory_1", ["PathFindingLayerInterface"], False, c1_m14__setrandomgeographicmapcellhistory), 
            jr.Method("setCurrentPathGeographicMapCellPosition_3", ["PathFindingLayerInterface", "GeographicMapCellPosition", "GeographicMapCellPosition"], False, c1_m15__setcurrentpathgeographicmapcellposition), 
            jr.Method("setNextUnvisitedPathGeographicMapCellPosition_3", ["PathFindingLayerInterface", "GeographicMapCellPosition", "GeographicMapCellPosition"], False, c1_m16__setnextunvisitedpathgeographicmapcellposition), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

