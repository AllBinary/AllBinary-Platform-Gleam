// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class WaypointLogHelper

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("WaypointLogHelper", "instance", jr.new("WaypointLogHelper", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("WaypointLogHelper", "instance")
}

fn c1_m3__onwaypointevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m4__addwaypointfrombuilding(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m5__addwaypointfrombuildinglist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_advanced_r_t_s_game_layer, l_list] = jargs
    jr.JNull
}

fn c1_m6__insertwaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_index, l_rts_layer, l_waypoint_name] = jargs
    let l_index = jr.as_i(l_index)
    jr.JNull
}

fn c1_m7__insertwaypointlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_index, l_rts_layer, l_waypoint_name, l_list] = jargs
    let l_index = jr.as_i(l_index)
    jr.JNull
}

fn c1_m8__setrandomgeographicmapcellhistorylist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_paths_list] = jargs
    jr.JNull
}

fn c1_m9__moveawayfrombuilding(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m10__needtomove(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_unit_waypoint_behavior] = jargs
    jr.JNull
}

fn c1_m11__setrandomgeographicmapcellhistory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m12__setcurrentpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_existing_current_path_geographic_map_cell_position, l_current_path_geographic_map_cell_position] = jargs
    jr.JNull
}

fn c1_m13__setnextunvisitedpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_existing_next_unvisited_path_geographic_map_cell_position, l_next_unvisited_path_geographic_map_cell_position] = jargs
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "WaypointLogHelper",
        "org.allbinary.game.layer.waypoint.WaypointLogHelper",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("onWaypointEvent_2", ["PathFindingLayerInterface", "PathFindingLayerInterface"], False, c1_m3__onwaypointevent), 
            jr.Method("addWaypointFromBuilding_2", ["PathFindingLayerInterface", "PathFindingLayerInterface"], False, c1_m4__addwaypointfrombuilding), 
            jr.Method("addWaypointFromBuildingList_3", ["PathFindingLayerInterface", "PathFindingLayerInterface", "BasicArrayList"], False, c1_m5__addwaypointfrombuildinglist), 
            jr.Method("insertWaypoint_4", ["PathFindingLayerInterface", "int", "CollidableDestroyableDamageableLayer", "String"], False, c1_m6__insertwaypoint), 
            jr.Method("insertWaypointList_5", ["PathFindingLayerInterface", "int", "CollidableDestroyableDamageableLayer", "String", "BasicArrayList"], False, c1_m7__insertwaypointlist), 
            jr.Method("setRandomGeographicMapCellHistoryList_2", ["PathFindingLayerInterface", "BasicArrayList"], False, c1_m8__setrandomgeographicmapcellhistorylist), 
            jr.Method("moveAwayFromBuilding_1", ["PathFindingLayerInterface"], False, c1_m9__moveawayfrombuilding), 
            jr.Method("needToMove_2", ["PathFindingLayerInterface", "WaypointBehaviorBase"], False, c1_m10__needtomove), 
            jr.Method("setRandomGeographicMapCellHistory_1", ["PathFindingLayerInterface"], False, c1_m11__setrandomgeographicmapcellhistory), 
            jr.Method("setCurrentPathGeographicMapCellPosition_3", ["PathFindingLayerInterface", "GeographicMapCellPosition", "GeographicMapCellPosition"], False, c1_m12__setcurrentpathgeographicmapcellposition), 
            jr.Method("setNextUnvisitedPathGeographicMapCellPosition_3", ["PathFindingLayerInterface", "GeographicMapCellPosition", "GeographicMapCellPosition"], False, c1_m13__setnextunvisitedpathgeographicmapcellposition), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

