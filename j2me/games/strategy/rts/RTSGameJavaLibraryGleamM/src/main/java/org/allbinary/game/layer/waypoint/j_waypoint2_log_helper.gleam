// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class Waypoint2LogHelper

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("Waypoint2LogHelper", "instance", jr.new("Waypoint2LogHelper", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("Waypoint2LogHelper", "instance")
}

fn c1_m3__initrange(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_close_range, l_sensor_range] = jargs
    let l_close_range = jr.as_i(l_close_range)
    let l_sensor_range = jr.as_i(l_sensor_range)
    jr.JNull
}

fn c1_m4__processpossibletarget(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_unit_waypoint_behavior2, l_layer_interface, l_another_target_distance, l_is_shorter_than_current_target_distance, l_is_current_target_destroyed] = jargs
    let l_another_target_distance = jr.as_i(l_another_target_distance)
    jr.JNull
}

fn c1_m5__processsettarget(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_unit_waypoint_behavior2, l_layer_interface, l_another_target_distance] = jargs
    let l_another_target_distance = jr.as_i(l_another_target_distance)
    jr.JNull
}

fn c1_m6__processpossibletargetcloser(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_unit_waypoint_behavior2, l_layer_interface, l_another_target_distance] = jargs
    let l_another_target_distance = jr.as_i(l_another_target_distance)
    jr.JNull
}

fn c1_m7__settarget(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_unit_waypoint_behavior2, l_layer_interface, l_another_target_distance] = jargs
    let l_another_target_distance = jr.as_i(l_another_target_distance)
    jr.JNull
}

fn c1_m8__settargetpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m9__settargetpathignorenewpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_unit_waypoint_behavior2] = jargs
    jr.JNull
}

fn c1_m10__processwaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_unit_waypoint_behavior2, l_target_layer, l_size] = jargs
    let l_size = jr.as_i(l_size)
    jr.JNull
}

fn c1_m11__processwaypointtracked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_unit_waypoint_behavior2] = jargs
    jr.JNull
}

fn c1_m12__processwaypointtrackedvisit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_geographic_map_cell_position] = jargs
    jr.JNull
}

fn c1_m13__processwaypointtrackedwithoutprogress(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_reason] = jargs
    jr.JNull
}

fn c1_m14__wander(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m15__targetdestroyed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m16__processtargeting(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_dx, l_dy] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
    jr.JNull
}

fn c1_m17__processtargetingnonwaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_dx, l_dy] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
    jr.JNull
}

fn c1_m18__removewaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_unit_waypoint_behavior2, l_waypoint_layer, l_reason] = jargs
    jr.JNull
}

fn c1_m19__removewaypointlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_unit_waypoint_behavior2, l_list] = jargs
    jr.JNull
}

fn c1_m20__removewaypointclear(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m21__cleartarget(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m22__addwaypointfromuser(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m23__targetmovedsoretarget(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "Waypoint2LogHelper",
        "org.allbinary.game.layer.waypoint.Waypoint2LogHelper",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("initRange_3", ["PathFindingLayerInterface", "int", "int"], False, c1_m3__initrange), 
            jr.Method("processPossibleTarget_6", ["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int", "boolean", "boolean"], False, c1_m4__processpossibletarget), 
            jr.Method("processSetTarget_4", ["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int"], False, c1_m5__processsettarget), 
            jr.Method("processPossibleTargetCloser_4", ["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int"], False, c1_m6__processpossibletargetcloser), 
            jr.Method("setTarget_4", ["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int"], False, c1_m7__settarget), 
            jr.Method("setTargetPath_1", ["PathFindingLayerInterface"], False, c1_m8__settargetpath), 
            jr.Method("setTargetPathIgnoreNewPath_2", ["PathFindingLayerInterface", "WaypointBehaviorBase"], False, c1_m9__settargetpathignorenewpath), 
            jr.Method("processWaypoint_4", ["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int"], False, c1_m10__processwaypoint), 
            jr.Method("processWaypointTracked_2", ["PathFindingLayerInterface", "WaypointBehaviorBase"], False, c1_m11__processwaypointtracked), 
            jr.Method("processWaypointTrackedVisit_2", ["PathFindingLayerInterface", "GeographicMapCellPosition"], False, c1_m12__processwaypointtrackedvisit), 
            jr.Method("processWaypointTrackedWithoutProgress_2", ["PathFindingLayerInterface", "String"], False, c1_m13__processwaypointtrackedwithoutprogress), 
            jr.Method("wander_1", ["PathFindingLayerInterface"], False, c1_m14__wander), 
            jr.Method("targetDestroyed_1", ["PathFindingLayerInterface"], False, c1_m15__targetdestroyed), 
            jr.Method("processTargeting_3", ["PathFindingLayerInterface", "int", "int"], False, c1_m16__processtargeting), 
            jr.Method("processTargetingNonWayPoint_3", ["PathFindingLayerInterface", "int", "int"], False, c1_m17__processtargetingnonwaypoint), 
            jr.Method("removeWaypoint_4", ["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "String"], False, c1_m18__removewaypoint), 
            jr.Method("removeWaypointList_3", ["PathFindingLayerInterface", "WaypointBehaviorBase", "BasicArrayList"], False, c1_m19__removewaypointlist), 
            jr.Method("removeWaypointClear_1", ["PathFindingLayerInterface"], False, c1_m20__removewaypointclear), 
            jr.Method("clearTarget_1", ["PathFindingLayerInterface"], False, c1_m21__cleartarget), 
            jr.Method("addWaypointFromUser_2", ["PathFindingLayerInterface", "PathFindingLayerInterface"], False, c1_m22__addwaypointfromuser), 
            jr.Method("targetMovedSoRetarget_1", ["PathFindingLayerInterface"], False, c1_m23__targetmovedsoretarget), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

