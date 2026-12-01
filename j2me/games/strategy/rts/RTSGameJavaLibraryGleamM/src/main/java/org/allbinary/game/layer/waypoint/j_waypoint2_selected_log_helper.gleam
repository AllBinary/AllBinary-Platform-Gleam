// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class Waypoint2SelectedLogHelper

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonSeps", jr.call_static("CommonSeps", "getInstance_0", []))
    jr.set_field(this, "positionStrings", jr.call_static("PositionStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "ENEMY_POSSIBLE_TARGET", jr.JStr(" Enemy Possible Target: "))
    jr.set_field(this, "CLOSE_RANGE", jr.JStr("closeRange: "))
    jr.set_field(this, "SENSOR_RANGE", jr.JStr(" sensorRange: "))
    jr.set_field(this, "ONLY_TARGETS", jr.JStr(" Only Targets: "))
    jr.set_field(this, "SHORTER_THAN_CURRENT_TARGET_DISTANCE", jr.JStr(" isShorterThanCurrentTargetDistance: "))
    jr.set_field(this, "CURRENT_TARGET_DESTROYED", jr.JStr(" isCurrentTargetDestroyed: "))
    jr.set_field(this, "CURRENT_TARGET_NOT_AVAILABLE", jr.JStr(" isCurrentTargetNotAvailable: "))
    jr.set_field(this, "PROCESS_POSSIBLE_TARGET", jr.JStr("selected: processPossibleTarget1"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("Waypoint2SelectedLogHelper", "instanceC", jr.new("Waypoint2SelectedLogHelper", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("Waypoint2SelectedLogHelper", "instanceC")
}

fn c1_m15__initrange(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_close_range, l_sensor_range] = jargs
    let l_close_range = jr.as_i(l_close_range)
    let l_sensor_range = jr.as_i(l_sensor_range)
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(this, "CLOSE_RANGE")])
        jr.call(l_string_buffer, "appendint_1", [l_close_range])
        jr.call(l_string_buffer, "append_1", [jr.get_field(this, "SENSOR_RANGE")])
        jr.call(l_string_buffer, "appendint_1", [l_sensor_range])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selected: initRange")])
    jr.JNull
}

fn c1_m16__processpossibletarget(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_waypoint_behavior_base, l_layer_interface, l_another_target_distance, l_is_shorter_than_current_target_distance, l_is_current_target_destroyed] = jargs
    let l_another_target_distance = jr.as_i(l_another_target_distance)
        case jr.truth(case jr.truth(jr.call(l_waypoint_behavior_base, "isWaypointListEmptyOrOnlyTargets_0", [])) { True -> jr.call(l_waypoint_behavior_base, "isInSensorRange_2", [l_layer_interface, l_another_target_distance]) False -> jr.JBool(False) }) {
            True -> {
            let l_string_buffer = jr.new("StringMaker", [])
            jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
            jr.call(l_string_buffer, "append_1", [jr.get_field(this, "ONLY_TARGETS")])
            jr.call(l_string_buffer, "appendboolean_1", [jr.call(l_waypoint_behavior_base, "isWaypointListEmptyOrOnlyTargets_0", [])])
            jr.call(l_string_buffer, "append_1", [jr.get_field(this, "SHORTER_THAN_CURRENT_TARGET_DISTANCE")])
            jr.call(l_string_buffer, "appendboolean_1", [l_is_shorter_than_current_target_distance])
            jr.call(l_string_buffer, "append_1", [jr.get_field(this, "CURRENT_TARGET_DESTROYED")])
            jr.call(l_string_buffer, "appendboolean_1", [l_is_current_target_destroyed])
            jr.call(l_string_buffer, "append_1", [jr.get_field(this, "CURRENT_TARGET_NOT_AVAILABLE")])
            jr.call(l_string_buffer, "appendboolean_1", [jr.eq(jr.call(l_waypoint_behavior_base, "getCurrentTargetLayerInterface_0", []), jr.JNull)])
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.get_field(this, "PROCESS_POSSIBLE_TARGET")])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m17__processsettarget(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_waypoint_behavior_base, l_layer_interface, l_another_target_distance] = jargs
    let l_another_target_distance = jr.as_i(l_another_target_distance)
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_waypoint_behavior_base, "getCurrentTargetingStateString_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(this, "ENEMY_POSSIBLE_TARGET")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_layer_interface, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" anotherTargetDistance: ")])
        jr.call(l_string_buffer, "appendint_1", [l_another_target_distance])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selected: processPossibleTarget2")])
    jr.JNull
}

fn c1_m18__processpossibletargetcloser(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_waypoint_behavior_base, l_layer_interface, l_another_target_distance] = jargs
    let l_another_target_distance = jr.as_i(l_another_target_distance)
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_waypoint_behavior_base, "getCurrentTargetingStateString_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(this, "ENEMY_POSSIBLE_TARGET")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_layer_interface, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" anotherTargetDistance: ")])
        jr.call(l_string_buffer, "appendint_1", [l_another_target_distance])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selected: processPossibleTarget3")])
    jr.JNull
}

fn c1_m19__settarget(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_waypoint_behavior_base, l_layer_interface, l_another_target_distance] = jargs
    let l_another_target_distance = jr.as_i(l_another_target_distance)
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_waypoint_behavior_base, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" targeting: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_layer_interface, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" at: ")])
        jr.call(l_string_buffer, "appendint_1", [l_another_target_distance])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" instead of: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_waypoint_behavior_base, "getCurrentTargetingStateString_0", [])])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selected: setTarget")])
    jr.JNull
}

fn c1_m20__settargetpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.JStr("Target Destroyed"), this, jr.JStr("selected: setTargetPath")])
    jr.JNull
}

fn c1_m21__settargetpathignorenewpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_waypoint_behavior_base] = jargs
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Set Path To Target: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.call(l_waypoint_behavior_base, "getCurrentTargetLayerInterface_0", []), "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.get_field(this, "stringUtil"), "toString_1", [jr.call(l_waypoint_behavior_base, "getCurrentTargetLayerInterface_0", [])])])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selected: setTargetPath")])
    jr.JNull
}

fn c1_m22__processwaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_waypoint_behavior_base, l_target_layer, l_size] = jargs
    let l_size = jr.as_i(l_size)
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Size: ")])
        jr.call(l_string_buffer, "appendint_1", [l_size])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Waypoint: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_target_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Target: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.get_field(this, "stringUtil"), "toString_1", [jr.call(l_waypoint_behavior_base, "getCurrentTargetLayerInterface_0", [])])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" isTrackingWaypoint: ")])
        jr.call(l_string_buffer, "appendboolean_1", [jr.call(l_waypoint_behavior_base, "isTrackingWaypoint_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" WaypointOverridesAttacking: ")])
        jr.call(l_string_buffer, "appendboolean_1", [jr.call(l_waypoint_behavior_base, "isWaypointOverridesAttacking_0", [])])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selected: processWaypoint")])
    jr.JNull
}

fn c1_m23__processwaypointtracked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_waypoint_behavior_base] = jargs
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" currentPathGeographicMapCellPosition: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.get_field(this, "stringUtil"), "toString_1", [jr.call(l_waypoint_behavior_base, "getCurrentPathGeographicMapCellPosition_0", [])])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" nextUnvisitedPathGeographicMapCellPosition: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.get_field(this, "stringUtil"), "toString_1", [jr.call(l_waypoint_behavior_base, "getNextUnvisitedPathGeographicMapCellPosition_0", [])])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Tracked: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.get_field(this, "stringUtil"), "toString_1", [jr.call(jr.call(l_waypoint_behavior_base, "getCurrentGeographicMapCellHistory_0", []), "getTracked_0", [])])])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selected: processWaypoint")])
    jr.JNull
}

fn c1_m24__processwaypointtrackedvisit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_geographic_map_cell_position] = jargs
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Visited: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.get_field(this, "stringUtil"), "toString_1", [l_geographic_map_cell_position])])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selected: processWaypoint")])
    jr.JNull
}

fn c1_m25__processwaypointtrackedwithoutprogress(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_reason] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [l_reason]), "toString_0", []), this, jr.JStr("turnTo")])
    jr.JNull
}

fn c1_m26__wander(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", []), this, jr.JStr("wander")])
    jr.JNull
}

fn c1_m27__targetdestroyed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" Target Destroyed")]), "toString_0", []), this, jr.JStr("selected: processTargeting")])
    jr.JNull
}

fn c1_m28__processtargeting(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_dx, l_dy] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "positionStrings"), "DX_LABEL")])
        jr.call(l_string_buffer, "appendint_1", [l_dx])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "positionStrings"), "DY_LABEL")])
        jr.call(l_string_buffer, "appendint_1", [l_dy])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selected: processTargeting")])
    jr.JNull
}

fn c1_m29__processtargetingnonwaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_dx, l_dy] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Targeting Non Waypoint ")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "positionStrings"), "DX_LABEL")])
        jr.call(l_string_buffer, "appendint_1", [l_dx])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "positionStrings"), "DY_LABEL")])
        jr.call(l_string_buffer, "appendint_1", [l_dy])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selected: processTargeting")])
    jr.JNull
}

fn c1_m30__removewaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_unit_waypoint_behavior2, l_waypoint_layer, l_reason] = jargs
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_unit_waypoint_behavior2, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" remove: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_waypoint_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" because: ")])
        jr.call(l_string_buffer, "append_1", [l_reason])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selected: removeWaypoint")])
    jr.JNull
}

fn c1_m31__removewaypointlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_unit_waypoint_behavior2, l_list] = jargs
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_unit_waypoint_behavior2, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Waypoints: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.get_field(this, "stringUtil"), "toString_1", [l_list])])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selected: removeWaypoint")])
    jr.JNull
}

fn c1_m32__removewaypointclear(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" Clearing removed waypoint")]), "toString_0", []), this, jr.JStr("selected: removeWaypoint")])
    jr.JNull
}

fn c1_m33__cleartarget(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" Cleared Target")]), "toString_0", []), this, jr.JStr("selected: clearTarget")])
    jr.JNull
}

fn c1_m34__addwaypointfromuser(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_advanced_r_t_s_game_layer] = jargs
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Adding Waypoint to Selected: ")])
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

fn c1_m35__targetmovedsoretarget(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" - target moved so retargeting")]), "toString_0", []), this, jr.JStr("turnTo")])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Waypoint2LogHelper", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "Waypoint2SelectedLogHelper",
        "org.allbinary.game.layer.waypoint.Waypoint2SelectedLogHelper",
        "Waypoint2LogHelper",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonSeps", jr.JNull), #("positionStrings", jr.JNull), #("stringUtil", jr.JNull), #("ENEMY_POSSIBLE_TARGET", jr.JNull), #("CLOSE_RANGE", jr.JNull), #("SENSOR_RANGE", jr.JNull), #("ONLY_TARGETS", jr.JNull), #("SHORTER_THAN_CURRENT_TARGET_DISTANCE", jr.JNull), #("CURRENT_TARGET_DESTROYED", jr.JNull), #("CURRENT_TARGET_NOT_AVAILABLE", jr.JNull), #("PROCESS_POSSIBLE_TARGET", jr.JNull)],
        [#("instanceC", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("initRange_3", ["PathFindingLayerInterface", "int", "int"], False, c1_m15__initrange), 
            jr.Method("processPossibleTarget_6", ["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int", "boolean", "boolean"], False, c1_m16__processpossibletarget), 
            jr.Method("processSetTarget_4", ["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int"], False, c1_m17__processsettarget), 
            jr.Method("processPossibleTargetCloser_4", ["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int"], False, c1_m18__processpossibletargetcloser), 
            jr.Method("setTarget_4", ["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int"], False, c1_m19__settarget), 
            jr.Method("setTargetPath_1", ["PathFindingLayerInterface"], False, c1_m20__settargetpath), 
            jr.Method("setTargetPathIgnoreNewPath_2", ["PathFindingLayerInterface", "WaypointBehaviorBase"], False, c1_m21__settargetpathignorenewpath), 
            jr.Method("processWaypoint_4", ["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int"], False, c1_m22__processwaypoint), 
            jr.Method("processWaypointTracked_2", ["PathFindingLayerInterface", "WaypointBehaviorBase"], False, c1_m23__processwaypointtracked), 
            jr.Method("processWaypointTrackedVisit_2", ["PathFindingLayerInterface", "GeographicMapCellPosition"], False, c1_m24__processwaypointtrackedvisit), 
            jr.Method("processWaypointTrackedWithoutProgress_2", ["PathFindingLayerInterface", "String"], False, c1_m25__processwaypointtrackedwithoutprogress), 
            jr.Method("wander_1", ["PathFindingLayerInterface"], False, c1_m26__wander), 
            jr.Method("targetDestroyed_1", ["PathFindingLayerInterface"], False, c1_m27__targetdestroyed), 
            jr.Method("processTargeting_3", ["PathFindingLayerInterface", "int", "int"], False, c1_m28__processtargeting), 
            jr.Method("processTargetingNonWayPoint_3", ["PathFindingLayerInterface", "int", "int"], False, c1_m29__processtargetingnonwaypoint), 
            jr.Method("removeWaypoint_4", ["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "String"], False, c1_m30__removewaypoint), 
            jr.Method("removeWaypointList_3", ["PathFindingLayerInterface", "WaypointBehaviorBase", "BasicArrayList"], False, c1_m31__removewaypointlist), 
            jr.Method("removeWaypointClear_1", ["PathFindingLayerInterface"], False, c1_m32__removewaypointclear), 
            jr.Method("clearTarget_1", ["PathFindingLayerInterface"], False, c1_m33__cleartarget), 
            jr.Method("addWaypointFromUser_2", ["PathFindingLayerInterface", "PathFindingLayerInterface"], False, c1_m34__addwaypointfromuser), 
            jr.Method("targetMovedSoRetarget_1", ["PathFindingLayerInterface"], False, c1_m35__targetmovedsoretarget), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

