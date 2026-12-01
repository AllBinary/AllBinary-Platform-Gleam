// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class UnitWaypointBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "commonSeps", jr.call_static("CommonSeps", "getInstance_0", []))
    jr.set_field(this, "unitWaypointStrings", jr.call_static("UnitWaypointStrings", "getInstance_0", []))
    jr.set_field(this, "longWeaponRange", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "sensorAction", jr.get_field(jr.call_static("SensorActionFactory", "getInstance_0", []), "ATTACK"))
    jr.set_field(this, "lastPathGeographicMapCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
    jr.set_field(this, "currentPathGeographicMapCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
    jr.set_field(this, "moving", jr.JBool(False))
    jr.set_field(this, "movingFromStopped", jr.JBool(False))
    jr.set_field(this, "waypointPathsListP", jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getImmutableInstance_0", []))
    jr.set_field(this, "currentTargetDistance", jr.as_i(jr.get_static("Integer", "MAX_VALUE")))
    jr.set_field(this, "currentTargetLayerInterfaceP", jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
    jr.set_field(this, "repeatedToLong", jr.new("TimeDelayHelper", [jr.JInt(22000)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m20__initrange(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_weapon_range] = jargs
    let l_weapon_range = jr.as_i(l_weapon_range)
        jr.set_field(this, "longWeaponRange", jr.as_i(jr.div(l_weapon_range, jr.JInt(2))))
    jr.JNull
}

fn c1_m21__onevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object] = jargs
        jr.call_static("ForcedLogUtil", "log_2", [jr.get_field(jr.call_static("EventStrings", "getInstance_0", []), "PERFORMANCE_MESSAGE"), this])
    jr.JNull
}

fn c1_m22__onwaypointevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event] = jargs
        let l_advanced_r_t_s_game_layer = jr.call(l_event, "getRtsLayer_0", [])
        jr.call(jr.get_field(jr.get_field(this, "associatedAdvancedRTSGameLayer"), "waypointLogHelperP"), "onWaypointEvent_2", [jr.get_field(this, "associatedAdvancedRTSGameLayer"), l_advanced_r_t_s_game_layer])
        case jr.truth(jr.call(jr.get_field(this, "associatedAdvancedRTSGameLayer"), "isSelected_0", [])) {
            True -> {
            jr.call(this, "addWaypointFromUser_1", [l_advanced_r_t_s_game_layer])
            Nil
        }
            False -> case jr.truth(jr.call(l_advanced_r_t_s_game_layer, "shouldAddWaypointFromBuilding_0", [])) {
            True -> {
            jr.call(this, "addWaypointFromBuilding_1", [l_advanced_r_t_s_game_layer])
            Nil
        }
            False -> Nil
        }
        }
    jr.JNull
}

fn c1_m23__addwaypointfromuser(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m24__addwaypointfrombuilding(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_advanced_r_t_s_game_layer] = jargs
        case jr.truth(case jr.truth(jr.eq(l_advanced_r_t_s_game_layer, jr.call(jr.call_static("PrimaryWaypointHelper", "getInstance_0", []), "getWaypointLayer_0", []))) { True -> jr.JBool(True) False -> jr.eq(jr.call(l_advanced_r_t_s_game_layer, "getParentLayer_0", []), jr.call(jr.get_field(this, "associatedAdvancedRTSGameLayer"), "getParentLayer_0", [])) }) {
            True -> {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "targetList"), "contains_1", [l_advanced_r_t_s_game_layer]))) {
                True -> {
                jr.call(jr.get_field(jr.get_field(this, "associatedAdvancedRTSGameLayer"), "waypointLogHelperP"), "addWaypointFromBuilding_2", [jr.get_field(this, "associatedAdvancedRTSGameLayer"), l_advanced_r_t_s_game_layer])
                case jr.truth(jr.call(l_advanced_r_t_s_game_layer, "isDestroyed_0", [])) {
                    True -> {
                    jr.throw(jr.new("Exception", [jr.concat(jr.JStr("Trying to add a dead: "), l_advanced_r_t_s_game_layer)]))
                    Nil
                }
                    False -> Nil
                }
                jr.call(jr.get_field(this, "targetList"), "add_1", [l_advanced_r_t_s_game_layer])
                jr.call(jr.get_field(jr.get_field(this, "associatedAdvancedRTSGameLayer"), "waypointLogHelperP"), "addWaypointFromBuildingList_3", [jr.get_field(this, "associatedAdvancedRTSGameLayer"), l_advanced_r_t_s_game_layer, jr.get_field(this, "targetList")])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m25__iswaypointlistemptyoronlytargets(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(False)
}

fn c1_m26__insertwaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_rts_layer] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            case jr.truth(jr.call(this, "canInsertWaypoint_2", [l_index, l_rts_layer])) {
            True -> {
            jr.call(jr.get_field(jr.get_field(this, "associatedAdvancedRTSGameLayer"), "waypointLogHelperP"), "insertWaypoint_4", [jr.get_field(this, "associatedAdvancedRTSGameLayer"), l_index, l_rts_layer, jr.call_inherited(this, "UnitWaypointBehavior", "getName_0", [])])
            case jr.truth(jr.call(l_rts_layer, "isDestroyed_0", [])) {
                True -> {
                jr.throw(jr.new("Exception", [jr.concat(jr.JStr("Trying to add a dead: "), l_rts_layer)]))
                Nil
            }
                False -> Nil
            }
            jr.call(jr.get_field(this, "targetList"), "addAt_2", [l_index, l_rts_layer])
            jr.call(jr.get_field(jr.get_field(this, "associatedAdvancedRTSGameLayer"), "waypointLogHelperP"), "insertWaypointList_5", [jr.get_field(this, "associatedAdvancedRTSGameLayer"), l_index, l_rts_layer, jr.call_inherited(this, "UnitWaypointBehavior", "getName_0", []), jr.get_field(this, "targetList")])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m27__move(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.call(this, "isMoving_0", [])) {
            True -> {
            jr.call(this, "setMovingFromStopped_1", [jr.JBool(False)])
            Nil
        }
            False -> {
            jr.call(this, "setMovingFromStopped_1", [jr.JBool(True)])
            Nil
        }
        }
        jr.call(this, "setMoving_1", [jr.JBool(False)])
    jr.JNull
}

fn c1_m28__setrandomgeographicmapcellhistory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_paths_list] = jargs
        let l_size = jr.as_i(jr.call(l_paths_list, "size_0", []))
        jr.call(jr.get_field(jr.get_field(this, "associatedAdvancedRTSGameLayer"), "waypointLogHelperP"), "setRandomGeographicMapCellHistoryList_2", [jr.get_field(this, "associatedAdvancedRTSGameLayer"), l_paths_list])
        case jr.truth(jr.gt(l_size, jr.JInt(0))) {
            True -> {
            let l_geographic_map_cell_position_basic_array_list = jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getRandom_1", [l_paths_list])
            jr.call(this, "setGeographicMapCellHistoryPath_1", [l_geographic_map_cell_position_basic_array_list])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m29__setgeographicmapcellhistorypath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position_basic_array_list] = jargs
        jr.set_field(this, "lastPathGeographicMapCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
        case jr.truth(jr.get_field(jr.get_field(this, "associatedAdvancedRTSGameLayer"), "showMoreCaptionStates")) {
            True -> {
            jr.call(jr.call(jr.get_field(this, "associatedAdvancedRTSGameLayer"), "getCaptionAnimationHelper_0", []), "update_2", [jr.get_field(jr.get_field(this, "unitWaypointStrings"), "PATHING"), jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "GREEN")])
            Nil
        }
            False -> Nil
        }
        jr.call(jr.get_field(this, "currentGeographicMapCellHistoryP"), "init_0", [])
        jr.call(jr.get_field(this, "associatedAdvancedRTSGameLayer"), "init_2", [jr.get_field(this, "currentGeographicMapCellHistoryP"), l_geographic_map_cell_position_basic_array_list])
        jr.call(this, "setTrackingWaypoint_1", [jr.JBool(True)])
        jr.call(jr.call(this, "getCompleteTimeDelayHelper_0", []), "setStartTimeTNT_0", [])
    jr.JNull
}

fn c1_m30__caninsertwaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_rts_layer] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            case jr.truth(jr.gt(jr.call(jr.get_field(this, "targetList"), "size_0", []), jr.JInt(4))) {
            True -> {
            Nil
        }
            False -> case jr.truth(jr.call(jr.get_field(this, "targetList"), "contains_1", [l_rts_layer])) {
            True -> {
            Nil
        }
            False -> {
            jr.ret(jr.JBool(True))
            Nil
        }
        }
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m31__addbuildingchase(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_allbinary_layer, l_cell_position] = jargs
    jr.JNull
}

fn c1_m32__moveawayfrombuilding(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_building_layer] = jargs
        let l_geographic_map_cell_position = jr.call(jr.get_field(this, "associatedAdvancedRTSGameLayer"), "getCurrentGeographicMapCellPosition_0", [])
        let l_list = jr.call(jr.get_field(l_building_layer, "geographicMapCellPositionAreaBase"), "getOccupyingGeographicMapCellPositionList_0", [])
        case jr.truth(jr.call(l_list, "contains_1", [l_geographic_map_cell_position])) {
            True -> {
            case jr.truth(jr.call(this, "insertWaypoint_2", [jr.JInt(0), jr.get_field(this, "FAKE_WAYPOINT_LAYER")])) {
                True -> {
                jr.call(jr.get_field(jr.get_field(this, "associatedAdvancedRTSGameLayer"), "waypointLogHelperP"), "moveAwayFromBuilding_1", [jr.get_field(this, "associatedAdvancedRTSGameLayer")])
                jr.call(this, "setCurrentTargetLayerInterface_1", [jr.get_field(this, "FAKE_WAYPOINT_LAYER")])
                let l_paths_list = jr.call(l_building_layer, "getMoveOutOfBuildAreaPath_1", [l_geographic_map_cell_position])
                jr.call(jr.get_field(this, "associatedAdvancedRTSGameLayer"), "setClosestGeographicMapCellHistory_1", [l_paths_list])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m34__needtomove(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.call(jr.get_field(jr.get_field(this, "associatedAdvancedRTSGameLayer"), "waypointLogHelperP"), "needToMove_2", [jr.get_field(this, "associatedAdvancedRTSGameLayer"), this])
            case jr.truth(case jr.truth(case jr.truth(jr.call(this, "isTrackingWaypoint_0", [])) { True -> jr.JBool(True) False -> jr.eq(jr.get_field(this, "sensorAction"), jr.get_field(jr.call_static("SensorActionFactory", "getInstance_0", []), "EVADE")) }) { True -> jr.JBool(True) False -> case jr.truth(jr.ne(jr.get_field(this, "currentTargetLayerInterfaceP"), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) { True -> jr.ge(jr.call(this, "getCurrentTargetDistance_0", []), jr.add(jr.get_field(this, "longWeaponRange"), jr.call(jr.get_field(this, "currentTargetLayerInterfaceP"), "getHalfHeight_0", []))) False -> jr.JBool(False) } }) {
            True -> {
            jr.call(jr.get_field(this, "repeatedToLong"), "setStartTimeTNT_0", [])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "repeatedToLong"), "isTimeTNT_0", [])) {
            True -> {
            let l_message = jr.concat(jr.JStr("Repeating too long: "), jr.call(this, "getMovementLogicAsString_0", []))
            jr.call_static("ForcedLogUtil", "log_2", [l_message, jr.get_field(this, "associatedAdvancedRTSGameLayer")])
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m35__getmovementlogicasstring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.JStr("isTrackingWaypoint: ")])
        jr.call(l_string_buffer, "appendboolean_1", [jr.call(this, "isTrackingWaypoint_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" sensorAction: ")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "sensorAction"), "name")])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" getCurrentTargetLayerInterface: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.call_static("StringUtil", "getInstance_0", []), "toString_1", [jr.get_field(this, "currentTargetLayerInterfaceP")])])
        case jr.truth(jr.ne(jr.get_field(this, "currentTargetLayerInterfaceP"), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) {
            True -> {
            jr.call(l_string_buffer, "append_1", [jr.JStr(" Target Range: ")])
            jr.call(l_string_buffer, "appendint_1", [jr.call(this, "getCurrentTargetDistance_0", [])])
            jr.call(l_string_buffer, "append_1", [jr.JStr(" >= ")])
            jr.call(l_string_buffer, "appendint_1", [jr.to_i(jr.add(jr.get_field(this, "longWeaponRange"), jr.call(jr.get_field(this, "currentTargetLayerInterfaceP"), "getHalfHeight_0", [])))])
            Nil
        }
            False -> Nil
        }
    jr.call(l_string_buffer, "toString_0", [])
}

fn c1_m36__ismovingfromstopped(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "movingFromStopped")
}

fn c1_m37__setmovingfromstopped(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_moving_from_stopped] = jargs
        jr.set_field(this, "movingFromStopped", l_moving_from_stopped)
    jr.JNull
}

fn c1_m38__setwaypointpathslist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_waypoint_paths_list] = jargs
        jr.set_field(this, "waypointPathsListP", l_waypoint_paths_list)
    jr.JNull
}

fn c1_m39__getwaypointpathslist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "waypointPathsListP")
}

fn c1_m40__ismoving(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "moving")
}

fn c1_m41__setmoving(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_moving] = jargs
        jr.set_field(this, "moving", l_moving)
    jr.JNull
}

fn c1_m42__istrackingwaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "trackingWaypoint")
}

fn c1_m43__getpossibletargetlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "possibleTargetList")
}

fn c1_m44__setlastpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_last_path_geographic_map_cell_position] = jargs
        jr.set_field(this, "lastPathGeographicMapCellPosition", l_last_path_geographic_map_cell_position)
    jr.JNull
}

fn c1_m45__getlastpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "lastPathGeographicMapCellPosition")
}

fn c1_m46__setcurrentpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_current_path_geographic_map_cell_position] = jargs
        jr.set_field(this, "currentPathGeographicMapCellPosition", l_current_path_geographic_map_cell_position)
    jr.JNull
}

fn c1_m47__getcurrentpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "currentPathGeographicMapCellPosition")
}

fn c1_m48__setsensoraction(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_sensor_action] = jargs
        jr.set_field(this, "sensorAction", l_sensor_action)
    jr.JNull
}

fn c1_m49__getsensoraction(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "sensorAction")
}

fn c1_m50__setcurrenttargetlayerinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_current_target_layer_interface] = jargs
        jr.set_field(this, "currentTargetLayerInterfaceP", l_current_target_layer_interface)
    jr.JNull
}

fn c1_m51__getcurrenttargetlayerinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "currentTargetLayerInterfaceP")
}

fn c1_m52__setcurrenttargetdistance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_current_target_distance] = jargs
    let l_current_target_distance = jr.as_i(l_current_target_distance)
        jr.set_field(this, "currentTargetDistance", jr.as_i(l_current_target_distance))
    jr.JNull
}

fn c1_m53__getcurrenttargetdistance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "currentTargetDistance"))
}

fn c1_m54__getcompletetimedelayhelper(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "completeTimeDelayHelper")
}

fn c1_m55__getcurrentgeographicmapcellhistory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "currentGeographicMapCellHistoryP")
}

fn c1_m56__settrackingwaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tracking_waypoint] = jargs
        jr.set_field(this, "trackingWaypoint", l_tracking_waypoint)
    jr.JNull
}

fn c1_jinit19(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_fake_waypoint] = jargs
    jr.super_init("WaypointBehaviorBase", this, [])
    c1_jfields(this)
        jr.set_field(this, "associatedAdvancedRTSGameLayer", l_associated_advanced_r_t_s_game_layer)
        jr.set_field(this, "completeTimeDelayHelper", jr.new("TimeDelayHelper", [jr.JInt(30000)]))
        jr.set_field(this, "targetList", jr.new("BasicArrayListD", []))
        jr.set_field(this, "possibleTargetList", jr.new("BasicArrayListD", []))
        jr.call(this, "setWaypointPathsList_1", [jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getImmutableInstance_0", [])])
        jr.set_field(this, "currentGeographicMapCellHistoryP", jr.new("GeographicMapCellHistory", []))
        jr.set_field(this, "FAKE_WAYPOINT_LAYER", l_fake_waypoint)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "UnitWaypointBehavior",
        "org.allbinary.game.layer.unit.UnitWaypointBehavior",
        "WaypointBehaviorBase",
        ["WaypointEventListenerInterface"],
        False,
        [#("commonSeps", jr.JNull), #("unitWaypointStrings", jr.JNull), #("longWeaponRange", jr.JInt(0)), #("sensorAction", jr.JNull), #("completeTimeDelayHelper", jr.JNull), #("currentGeographicMapCellHistoryP", jr.JNull), #("lastPathGeographicMapCellPosition", jr.JNull), #("currentPathGeographicMapCellPosition", jr.JNull), #("FAKE_WAYPOINT_LAYER", jr.JNull), #("targetList", jr.JNull), #("possibleTargetList", jr.JNull), #("associatedAdvancedRTSGameLayer", jr.JNull), #("moving", jr.JBool(False)), #("movingFromStopped", jr.JBool(False)), #("waypointPathsListP", jr.JNull), #("currentTargetDistance", jr.JInt(0)), #("currentTargetLayerInterfaceP", jr.JNull), #("trackingWaypoint", jr.JBool(False)), #("repeatedToLong", jr.JNull)],
        [],
        [
            jr.Method("initRange_1", ["int"], False, c1_m20__initrange), 
            jr.Method("onEvent_1", ["AllBinaryEventObject"], False, c1_m21__onevent), 
            jr.Method("onWaypointEvent_1", ["RTSLayerEvent"], False, c1_m22__onwaypointevent), 
            jr.Method("addWaypointFromUser_1", ["AdvancedRTSGameLayer"], False, c1_m23__addwaypointfromuser), 
            jr.Method("addWaypointFromBuilding_1", ["AdvancedRTSGameLayer"], False, c1_m24__addwaypointfrombuilding), 
            jr.Method("isWaypointListEmptyOrOnlyTargets_0", [], False, c1_m25__iswaypointlistemptyoronlytargets), 
            jr.Method("insertWaypoint_2", ["int", "CollidableDestroyableDamageableLayer"], False, c1_m26__insertwaypoint), 
            jr.Method("move_0", [], False, c1_m27__move), 
            jr.Method("setRandomGeographicMapCellHistory_1", ["BasicArrayList"], False, c1_m28__setrandomgeographicmapcellhistory), 
            jr.Method("setGeographicMapCellHistoryPath_1", ["BasicArrayList"], False, c1_m29__setgeographicmapcellhistorypath), 
            jr.Method("canInsertWaypoint_2", ["int", "CollidableDestroyableDamageableLayer"], False, c1_m30__caninsertwaypoint), 
            jr.Method("addBuildingChase_2", ["AllBinaryLayer", "GeographicMapCellPosition"], False, c1_m31__addbuildingchase), 
            jr.Method("moveAwayFromBuilding_1", ["BuildingLayer"], False, c1_m32__moveawayfrombuilding), 
            jr.Method("needToMove_0", [], False, c1_m34__needtomove), 
            jr.Method("getMovementLogicAsString_0", [], False, c1_m35__getmovementlogicasstring), 
            jr.Method("isMovingFromStopped_0", [], False, c1_m36__ismovingfromstopped), 
            jr.Method("setMovingFromStopped_1", ["boolean"], False, c1_m37__setmovingfromstopped), 
            jr.Method("setWaypointPathsList_1", ["BasicArrayList"], False, c1_m38__setwaypointpathslist), 
            jr.Method("getWaypointPathsList_0", [], False, c1_m39__getwaypointpathslist), 
            jr.Method("isMoving_0", [], False, c1_m40__ismoving), 
            jr.Method("setMoving_1", ["boolean"], False, c1_m41__setmoving), 
            jr.Method("isTrackingWaypoint_0", [], False, c1_m42__istrackingwaypoint), 
            jr.Method("getPossibleTargetList_0", [], False, c1_m43__getpossibletargetlist), 
            jr.Method("setLastPathGeographicMapCellPosition_1", ["GeographicMapCellPosition"], False, c1_m44__setlastpathgeographicmapcellposition), 
            jr.Method("getLastPathGeographicMapCellPosition_0", [], False, c1_m45__getlastpathgeographicmapcellposition), 
            jr.Method("setCurrentPathGeographicMapCellPosition_1", ["GeographicMapCellPosition"], False, c1_m46__setcurrentpathgeographicmapcellposition), 
            jr.Method("getCurrentPathGeographicMapCellPosition_0", [], False, c1_m47__getcurrentpathgeographicmapcellposition), 
            jr.Method("setSensorAction_1", ["SensorAction"], False, c1_m48__setsensoraction), 
            jr.Method("getSensorAction_0", [], False, c1_m49__getsensoraction), 
            jr.Method("setCurrentTargetLayerInterface_1", ["CollidableDestroyableDamageableLayer"], False, c1_m50__setcurrenttargetlayerinterface), 
            jr.Method("getCurrentTargetLayerInterface_0", [], False, c1_m51__getcurrenttargetlayerinterface), 
            jr.Method("setCurrentTargetDistance_1", ["int"], False, c1_m52__setcurrenttargetdistance), 
            jr.Method("getCurrentTargetDistance_0", [], False, c1_m53__getcurrenttargetdistance), 
            jr.Method("getCompleteTimeDelayHelper_0", [], False, c1_m54__getcompletetimedelayhelper), 
            jr.Method("getCurrentGeographicMapCellHistory_0", [], False, c1_m55__getcurrentgeographicmapcellhistory), 
            jr.Method("setTrackingWaypoint_1", ["boolean"], False, c1_m56__settrackingwaypoint), 
            jr.Method("jinit_2", ["UnitLayer", "CollidableDestroyableDamageableLayer"], False, c1_jinit19)],
        c1_jfields,
        c1_jclinit,
    )
}

