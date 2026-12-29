// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class UnitWaypointBehavior2

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "unitWaypointStrings_pUnitWaypointBehavior2", jr.call_static("UnitWaypointStrings", "getInstance_0", []))
    jr.set_field(this, "basicColorFactory", jr.call_static("BasicColorFactory", "getInstance_0", []))
    jr.set_field(this, "layerDistanceUtil", jr.call_static("LayerDistanceUtil", "getInstance_0", []))
    jr.set_field(this, "pathFindingThreadPool", jr.call_static("PathFindingThreadPool", "getInstance_0", []))
    jr.set_field(this, "sensorRange", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "closeRange", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "nextUnvisitedPathGeographicMapCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
    jr.set_field(this, "afterNextUnvisitedPathGeographicMapCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
    jr.set_field(this, "targetWithoutCachedPathLayerInterface", jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
    jr.set_field(this, "buildingSteeringVisitor", jr.new_with("UnitWaypointBehavior2$BuildingSteeringVisitor", this, [], []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("UnitWaypointBehavior2", "runningWaypointPathList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_m17__initrange(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_weapon_range] = jargs
    let l_weapon_range = jr.as_i(l_weapon_range)
        jr.call_super("UnitWaypointBehavior", this, "initRange_1", [l_weapon_range])
        jr.set_field(this, "closeRange", jr.as_i(l_weapon_range))
        jr.set_field(this, "sensorRange", jr.as_i(jr.mul(l_weapon_range, jr.JInt(4))))
        jr.call(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "waypoint2LogHelperP"), "initRange_3", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), jr.get_field(this, "closeRange"), jr.get_field(this, "sensorRange")])
    jr.JNull
}

fn c1_m18__getnextunvisitedpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "nextUnvisitedPathGeographicMapCellPosition")
}

fn c1_m19__isrunning(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "waypointPathRunnable"), "isRunning_0", [])) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(False))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m20__processtick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_layer_manager] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "waypointPathRunnable"), "isRunning_0", [])) {
            True -> {
            case jr.truth(jr.ne(jr.get_inherited(this, "UnitWaypointBehavior2", "waypointPathsListP"), jr.get_static("UnitWaypointBehavior2", "runningWaypointPathList"))) {
                True -> {
                jr.call(jr.get_field(this, "waypointPathRunnable"), "setRunning_1", [jr.JBool(False)])
                case jr.truth(jr.get_field(this, "waitingOnTargetPath")) {
                    True -> {
                    jr.call(this, "setTargetPath_0", [])
                    Nil
                }
                    False -> case jr.truth(jr.get_field(this, "waitingOnWaypointPath")) {
                    True -> {
                    jr.call(this, "setWaypointPath_1", [jr.call(jr.get_field(this, "waypointPathRunnable"), "getTargetLayer_0", [])])
                    Nil
                }
                    False -> {
                    jr.throw(jr.new("Exception", [jr.JStr("Should not happen")]))
                    Nil
                }
                }
                }
                Nil
            }
                False -> {
                jr.ret(jr.JNull)
                Nil
            }
            }
            Nil
        }
            False -> Nil
        }
            jr.call(this, "processTargetList_0", [])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "waypointPathRunnable"), "isRunning_0", []))) {
            True -> {
            jr.call(this, "processWaypoint_0", [])
            Nil
        }
            False -> {
            jr.ret(jr.JNull)
            Nil
        }
        }
            case jr.truth(jr.not(jr.call(jr.get_field(this, "waypointPathRunnable"), "isRunning_0", []))) {
            True -> {
            jr.call(this, "processTargeting_0", [])
            Nil
        }
            False -> {
            jr.ret(jr.JNull)
            Nil
        }
        }
            case jr.truth(jr.not(jr.call(jr.get_field(this, "waypointPathRunnable"), "isRunning_0", []))) {
            True -> {
            jr.call(this, "teleportIfNoProgress_0", [])
            Nil
        }
            False -> {
            jr.ret(jr.JNull)
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m21__onenemymovement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_interface] = jargs
        let l_another_target_distance = jr.as_i(jr.call(jr.get_field(this, "layerDistanceUtil"), "getDistance_2", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), l_layer_interface]))
        case jr.truth(jr.eq(l_layer_interface, jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"))) {
            True -> {
            jr.call_inherited(this, "UnitWaypointBehavior2", "setCurrentTargetDistance_1", [l_another_target_distance])
            Nil
        }
            False -> {
            jr.call(this, "processPossibleTarget_2", [l_layer_interface, l_another_target_distance])
            Nil
        }
        }
    jr.JNull
}

fn c1_m22__processpossibletarget(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_interface, l_another_target_distance] = jargs
    let l_another_target_distance = jr.as_i(l_another_target_distance)
        let l_is_shorter_than_current_target_distance = jr.gt(jr.call_inherited(this, "UnitWaypointBehavior2", "getCurrentTargetDistance_0", []), l_another_target_distance)
        let l_is_current_target_destroyed = case jr.truth(jr.ne(jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) { True -> jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"), "isDestroyed_0", []) False -> jr.JBool(False) }
        jr.call(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "waypoint2LogHelperP"), "processPossibleTarget_6", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), this, l_layer_interface, l_another_target_distance, l_is_shorter_than_current_target_distance, l_is_current_target_destroyed])
        case jr.truth(case jr.truth(case jr.truth(jr.call(this, "isWaypointListEmptyOrOnlyTargets_0", [])) { True -> jr.call(this, "isInSensorRange_2", [l_layer_interface, l_another_target_distance]) False -> jr.JBool(False) }) { True -> case jr.truth(l_is_shorter_than_current_target_distance) { True -> jr.JBool(True) False -> l_is_current_target_destroyed } False -> jr.JBool(False) }) {
            True -> {
            jr.call(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "waypoint2LogHelperP"), "processSetTarget_4", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), this, l_layer_interface, l_another_target_distance])
            jr.call(this, "setTarget_2", [l_layer_interface, l_another_target_distance])
            Nil
        }
            False -> case jr.truth(case jr.truth(jr.call(this, "isCloseRange_2", [l_layer_interface, l_another_target_distance])) { True -> case jr.truth(l_is_shorter_than_current_target_distance) { True -> jr.JBool(True) False -> l_is_current_target_destroyed } False -> jr.JBool(False) }) {
            True -> {
            jr.call(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "waypoint2LogHelperP"), "processPossibleTargetCloser_4", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), this, l_layer_interface, l_another_target_distance])
            jr.call(this, "setTarget_2", [l_layer_interface, l_another_target_distance])
            Nil
        }
            False -> Nil
        }
        }
    jr.JNull
}

fn c1_m23__teleportifnoprogress(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(case jr.truth(jr.call_inherited(this, "UnitWaypointBehavior2", "isTrackingWaypoint_0", [])) { True -> jr.JBool(True) False -> jr.call(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getParentLayer_0", []), "isDestroyed_0", []) }) {
            True -> {
            case jr.truth(case jr.truth(jr.call(jr.get_field(this, "progressTimeDelayHelper"), "isTimeTNT_0", [])) { True -> jr.ne(jr.get_field(this, "nextUnvisitedPathGeographicMapCellPosition"), jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "teleportTo_1", [jr.get_field(this, "nextUnvisitedPathGeographicMapCellPosition")])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.call(jr.call_inherited(this, "UnitWaypointBehavior2", "getCompleteTimeDelayHelper_0", []), "isTimeTNT_0", [])) {
                True -> {
                let l_geographic_map_cell_position = jr.call(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "currentGeographicMapCellHistoryP"), "getTracked_0", []), "get_1", [jr.sub(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "currentGeographicMapCellHistoryP"), "getSize_0", []), jr.JInt(1))])
                jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "teleportTo_1", [l_geographic_map_cell_position])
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

fn c1_m24__settarget(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_interface, l_another_target_distance] = jargs
    let l_another_target_distance = jr.as_i(l_another_target_distance)
        jr.call(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "waypoint2LogHelperP"), "setTarget_4", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), this, l_layer_interface, l_another_target_distance])
        jr.call(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getCaptionAnimationHelper_0", []), "update_2", [jr.get_field(jr.get_field(this, "unitWaypointStrings_pUnitWaypointBehavior2"), "TARGET"), jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "GREEN")])
        jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "setLoad_1", [jr.JInt(0)])
        jr.call_inherited(this, "UnitWaypointBehavior2", "setCurrentTargetDistance_1", [l_another_target_distance])
        jr.call_inherited(this, "UnitWaypointBehavior2", "setCurrentTargetLayerInterface_1", [l_layer_interface])
        jr.call_inherited(this, "UnitWaypointBehavior2", "setTrackingWaypoint_1", [jr.JBool(False)])
        jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "targetList"), "clear_0", [])
        case jr.truth(case jr.truth(jr.not(jr.call(this, "isCloseRange_2", [l_layer_interface, l_another_target_distance]))) { True -> jr.call_inherited(this, "UnitWaypointBehavior2", "canInsertWaypoint_2", [jr.JInt(0), jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP")]) False -> jr.JBool(False) }) {
            True -> {
            let l_geographic_map_cell_position = jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getCurrentGeographicMapCellPosition_0", [])
            let l_path_finding_layer_interface = jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP")
            let l_waypoint = jr.call(jr.call(l_path_finding_layer_interface, "getWaypointBehavior_0", []), "getWaypoint_0", [])
            let l_list = jr.call(l_waypoint, "getPathsListFromCacheOnly_1", [l_geographic_map_cell_position])
            jr.call_inherited(this, "UnitWaypointBehavior2", "setWaypointPathsList_1", [l_list])
            case jr.truth(jr.eq(jr.get_inherited(this, "UnitWaypointBehavior2", "waypointPathsListP"), jr.JNull)) {
                True -> {
                jr.set_field(this, "targetWithoutCachedPathLayerInterface", jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"))
                Nil
            }
                False -> case jr.truth(jr.ne(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "waypointPathsListP"), "size_0", []), jr.JInt(0))) {
                True -> {
                jr.call(this, "setTargetPath_0", [])
                Nil
            }
                False -> Nil
            }
            }
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m25__settargetpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.ne(jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) {
            True -> {
            case jr.truth(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"), "isDestroyed_0", [])) {
                True -> {
                jr.call(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "waypoint2LogHelperP"), "setTargetPath_1", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer")])
                jr.call(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getCaptionAnimationHelper_0", []), "update_2", [jr.get_field(jr.get_field(this, "unitWaypointStrings_pUnitWaypointBehavior2"), "KILL"), jr.get_field(jr.get_field(this, "basicColorFactory"), "ORANGE")])
                jr.call(this, "clearTarget_0", [])
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.eq(jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"), jr.call(jr.get_field(this, "waypointPathRunnable"), "getTargetLayer_0", []))) {
                True -> {
                jr.call(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "waypoint2LogHelperP"), "setTargetPathIgnoreNewPath_2", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), this])
                jr.call_inherited(this, "UnitWaypointBehavior2", "insertWaypoint_2", [jr.JInt(0), jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP")])
                jr.call_inherited(this, "UnitWaypointBehavior2", "setRandomGeographicMapCellHistory_1", [jr.get_inherited(this, "UnitWaypointBehavior2", "waypointPathsListP")])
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

fn c1_m26__setgeographicmapcellhistorypath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position_basic_array_list] = jargs
        jr.call_inherited(this, "UnitWaypointBehavior2", "setCurrentPathGeographicMapCellPosition_1", [jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION")])
        jr.set_field(this, "nextUnvisitedPathGeographicMapCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
        jr.call_super("UnitWaypointBehavior", this, "setGeographicMapCellHistoryPath_1", [l_geographic_map_cell_position_basic_array_list])
    jr.JNull
}

fn c1_m27__processwaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_size = jr.as_i(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "targetList"), "size_0", []))
            case jr.truth(jr.gt(l_size, jr.JInt(0))) {
            True -> {
            let l_target_layer = jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "targetList"), "get_1", [jr.JInt(0)])
            jr.call(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "waypoint2LogHelperP"), "processWaypoint_4", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), this, l_target_layer, l_size])
            case jr.truth(jr.call(l_target_layer, "isDestroyed_0", [])) {
                True -> {
                jr.call(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getCaptionAnimationHelper_0", []), "update_2", [jr.get_field(jr.get_field(this, "unitWaypointStrings_pUnitWaypointBehavior2"), "WAYPOINT_DESTROYED_SHORT"), jr.get_field(jr.get_field(this, "basicColorFactory"), "YELLOW")])
                jr.call(this, "removeWaypoint_2", [l_target_layer, jr.get_field(jr.get_field(this, "unitWaypointStrings_pUnitWaypointBehavior2"), "WAYPOINT_DESTROYED")])
                Nil
            }
                False -> {
                let l_geographic_map_cell_position = jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getCurrentGeographicMapCellPosition_0", [])
                case jr.truth(jr.call_inherited(this, "UnitWaypointBehavior2", "isTrackingWaypoint_0", [])) {
                    True -> {
                    jr.call(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "waypoint2LogHelperP"), "processWaypointTracked_2", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), this])
                    case jr.truth(jr.call(this, "visitIfAtMidPoint_1", [l_geographic_map_cell_position])) {
                        True -> {
                        jr.call(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "waypoint2LogHelperP"), "processWaypointTrackedVisit_2", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), l_geographic_map_cell_position])
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(case jr.truth(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "currentGeographicMapCellHistoryP"), "isAllVisited2_0", [])) { True -> jr.ne(jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", [])) False -> jr.JBool(False) }) {
                        True -> {
                        let l_old_waypoint_layer = jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP")
                        jr.call(jr.call(jr.call(l_old_waypoint_layer, "getWaypointBehavior_0", []), "getWaypoint_0", []), "visit_1", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer")])
                        jr.call(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getCaptionAnimationHelper_0", []), "update_2", [jr.get_field(jr.get_field(this, "unitWaypointStrings_pUnitWaypointBehavior2"), "ALL_VISITED_SHORT"), jr.get_field(jr.get_field(this, "basicColorFactory"), "GREEN")])
                        jr.call(this, "removeWaypoint_2", [jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"), jr.get_field(jr.get_field(this, "unitWaypointStrings_pUnitWaypointBehavior2"), "ALL_VISITED")])
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                    False -> case jr.truth(case jr.truth(jr.eq(jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"), jr.JNull)) { True -> jr.JBool(True) False -> jr.get_inherited(this, "UnitWaypointBehavior2", "waypointOverridesAttacking") }) {
                    True -> {
                    let l_list = jr.call(jr.call(jr.call(l_target_layer, "getWaypointBehavior_0", []), "getWaypoint_0", []), "getPathsListFromCacheOnly_1", [l_geographic_map_cell_position])
                    jr.call_inherited(this, "UnitWaypointBehavior2", "setWaypointPathsList_1", [l_list])
                    case jr.truth(jr.eq(jr.get_inherited(this, "UnitWaypointBehavior2", "waypointPathsListP"), jr.JNull)) {
                        True -> {
                        jr.set_field(this, "waitingOnWaypointPath", jr.JBool(True))
                        jr.call(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getCaptionAnimationHelper_0", []), "update_2", [jr.get_field(jr.get_field(this, "unitWaypointStrings_pUnitWaypointBehavior2"), "THINKING"), jr.get_field(jr.get_field(this, "basicColorFactory"), "GREEN")])
                        jr.call(this, "runWaypointPathTask_1", [l_target_layer])
                        jr.ret(jr.JNull)
                        Nil
                    }
                        False -> Nil
                    }
                    jr.call(this, "setWaypointPath_1", [l_target_layer])
                    Nil
                }
                    False -> Nil
                }
                }
                Nil
            }
            }
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m28__wander(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "currentGeographicMapCellHistoryP"), "isAllVisited2_0", [])) {
            True -> {
            jr.call(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "waypoint2LogHelperP"), "wander_1", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer")])
            jr.call(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getCaptionAnimationHelper_0", []), "update_2", [jr.get_field(jr.get_field(this, "unitWaypointStrings_pUnitWaypointBehavior2"), "WANDERING"), jr.get_field(jr.get_field(this, "basicColorFactory"), "RED")])
            jr.call(jr.get_field(this, "wanderPathsList"), "clear_0", [])
            jr.call(jr.get_field(this, "wanderPathsList"), "add_1", [jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getSurroundingGeographicMapCellPositionList_0", [])])
            jr.call_inherited(this, "UnitWaypointBehavior2", "setRandomGeographicMapCellHistory_1", [jr.get_field(this, "wanderPathsList")])
            Nil
        }
            False -> Nil
        }
        jr.call(this, "visitIfAtMidPoint_1", [jr.call_inherited(this, "UnitWaypointBehavior2", "getCurrentPathGeographicMapCellPosition_0", [])])
        jr.call(this, "updateCurrentPathGeographicMapCellPosition_0", [])
        jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "trackTo_1", [jr.get_field(jr.get_field(this, "unitWaypointStrings_pUnitWaypointBehavior2"), "NEXT_PATH_NODE")])
    jr.JNull
}

fn c1_m29__visitifatmidpoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
    jr.method(fn() {
            let l_unit_layer = jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer")
            case jr.truth(case jr.truth(jr.ne(l_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) { True -> jr.eq(jr.get_field(this, "nextUnvisitedPathGeographicMapCellPosition"), l_geographic_map_cell_position) False -> jr.JBool(False) }) {
            True -> {
            let l_point = jr.call(l_geographic_map_cell_position, "getMidPoint_0", [])
            let l_after_next_point = jr.call(jr.get_field(this, "afterNextUnvisitedPathGeographicMapCellPosition"), "getMidPoint_0", [])
            let l_beyond_mid_point = jr.cell(jr.JBool(True))
            case jr.truth(jr.eq(jr.call(l_geographic_map_cell_position, "getColumn_0", []), jr.call(jr.get_field(this, "afterNextUnvisitedPathGeographicMapCellPosition"), "getColumn_0", []))) {
                True -> {
                Nil
            }
                False -> case jr.truth(jr.lt(jr.call(l_point, "getX_0", []), jr.call(l_after_next_point, "getX_0", []))) {
                True -> {
                case jr.truth(jr.lt(jr.add(jr.call(l_unit_layer, "getXP_0", []), jr.call(l_unit_layer, "getHalfWidth_0", [])), jr.call(l_point, "getX_0", []))) {
                    True -> {
                    jr.set(l_beyond_mid_point, jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> {
                case jr.truth(jr.gt(jr.add(jr.call(l_unit_layer, "getXP_0", []), jr.call(l_unit_layer, "getHalfWidth_0", [])), jr.call(l_point, "getX_0", []))) {
                    True -> {
                    jr.set(l_beyond_mid_point, jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
            }
            }
            case jr.truth(jr.eq(jr.call(l_geographic_map_cell_position, "getRow_0", []), jr.call(jr.get_field(this, "afterNextUnvisitedPathGeographicMapCellPosition"), "getRow_0", []))) {
                True -> {
                Nil
            }
                False -> case jr.truth(jr.lt(jr.call(l_point, "getY_0", []), jr.call(l_after_next_point, "getY_0", []))) {
                True -> {
                case jr.truth(jr.lt(jr.add(jr.call(l_unit_layer, "getYP_0", []), jr.call(l_unit_layer, "getHalfHeight_0", [])), jr.call(l_point, "getY_0", []))) {
                    True -> {
                    jr.set(l_beyond_mid_point, jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> {
                case jr.truth(jr.gt(jr.add(jr.call(l_unit_layer, "getYP_0", []), jr.call(l_unit_layer, "getHalfHeight_0", [])), jr.call(l_point, "getY_0", []))) {
                    True -> {
                    jr.set(l_beyond_mid_point, jr.JBool(False))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
            }
            }
            case jr.truth(jr.get(l_beyond_mid_point)) {
                True -> {
                jr.ret(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "currentGeographicMapCellHistoryP"), "visit_1", [l_geographic_map_cell_position]))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m30__processtargetlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "targetWithoutCachedPathLayerInterface", jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(jr.call_inherited(this, "UnitWaypointBehavior2", "getPossibleTargetList_0", []), "size_0", []), jr.JInt(1))))
            jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_layer_interface = jr.call(jr.call_inherited(this, "UnitWaypointBehavior2", "getPossibleTargetList_0", []), "get_1", [jr.get(l_index)])
            case jr.truth(jr.call(l_layer_interface, "isDestroyed_0", [])) {
                True -> {
                jr.call(jr.call_inherited(this, "UnitWaypointBehavior2", "getPossibleTargetList_0", []), "remove_1", [l_layer_interface])
                Nil
            }
                False -> {
                jr.call(this, "onEnemyMovement_1", [l_layer_interface])
                Nil
            }
            }
            Nil
        })
            Nil
        }
        case jr.truth(jr.ne(jr.get_field(this, "targetWithoutCachedPathLayerInterface"), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) {
            True -> {
            jr.set_field(this, "waitingOnTargetPath", jr.JBool(True))
            jr.call(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getCaptionAnimationHelper_0", []), "update_2", [jr.get_field(jr.get_field(this, "unitWaypointStrings_pUnitWaypointBehavior2"), "THINKING_ABOUT_TARGET"), jr.get_field(jr.get_field(this, "basicColorFactory"), "GREEN")])
            jr.call(this, "runWaypointPathTask_1", [jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP")])
            Nil
        }
            False -> Nil
        }
        jr.call(jr.call_inherited(this, "UnitWaypointBehavior2", "getPossibleTargetList_0", []), "clear_0", [])
    jr.JNull
}

fn c1_m31__processtargeting(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.ne(jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) { True -> case jr.truth(jr.call(this, "isInSensorRange_2", [jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"), jr.call_inherited(this, "UnitWaypointBehavior2", "getCurrentTargetDistance_0", [])])) { True -> jr.JBool(True) False -> jr.call_inherited(this, "UnitWaypointBehavior2", "isTrackingWaypoint_0", []) } False -> jr.JBool(False) }) {
            True -> {
            case jr.truth(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"), "isDestroyed_0", [])) {
                True -> {
                jr.call(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "waypoint2LogHelperP"), "targetDestroyed_1", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer")])
                jr.call(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getCaptionAnimationHelper_0", []), "update_2", [jr.get_field(jr.get_field(this, "unitWaypointStrings_pUnitWaypointBehavior2"), "KILL"), jr.get_field(jr.get_field(this, "basicColorFactory"), "ORANGE")])
                jr.call(this, "clearTarget_0", [])
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            let l_dx = jr.cell(jr.as_i(jr.JInt(0)))
            let l_dy = jr.cell(jr.as_i(jr.JInt(0)))
            case jr.truth(jr.call_inherited(this, "UnitWaypointBehavior2", "isTrackingWaypoint_0", [])) {
                True -> {
                jr.call(this, "updateCurrentPathGeographicMapCellPosition_0", [])
                let l_point = jr.call(jr.get_field(this, "nextUnvisitedPathGeographicMapCellPosition"), "getMidPoint_0", [])
                jr.set(l_dx, jr.as_i(jr.sub(jr.add(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getXP_0", []), jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getHalfWidth_0", [])), jr.call(l_point, "getX_0", []))))
                jr.set(l_dy, jr.as_i(jr.sub(jr.add(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getYP_0", []), jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getHalfHeight_0", [])), jr.call(l_point, "getY_0", []))))
                jr.call(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "waypoint2LogHelperP"), "processTargeting_3", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), jr.get(l_dx), jr.get(l_dy)])
                Nil
            }
                False -> {
                jr.call(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "waypoint2LogHelperP"), "processTargetingNonWayPoint_3", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), jr.get(l_dx), jr.get(l_dy)])
                jr.set(l_dx, jr.as_i(jr.sub(jr.add(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getXP_0", []), jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getHalfWidth_0", [])), jr.add(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"), "getXP_0", []), jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"), "getHalfWidth_0", [])))))
                jr.set(l_dy, jr.as_i(jr.sub(jr.add(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getYP_0", []), jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getHalfHeight_0", [])), jr.add(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"), "getYP_0", []), jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"), "getHalfHeight_0", [])))))
                Nil
            }
            }
            jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "trackToDXY_2", [jr.get(l_dx), jr.get(l_dy)])
            Nil
        }
            False -> {
            case jr.truth(jr.call(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getParentLayer_0", []), "isDestroyed_0", [])) {
                True -> {
                jr.call(this, "wander_0", [])
                Nil
            }
                False -> {
                case jr.truth(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "showMoreCaptionStates")) {
                    True -> {
                    jr.call(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getCaptionAnimationHelper_0", []), "update_2", [jr.get_field(jr.get_field(this, "unitWaypointStrings_pUnitWaypointBehavior2"), "STOP"), jr.get_field(jr.get_field(this, "basicColorFactory"), "YELLOW")])
                    Nil
                }
                    False -> Nil
                }
                jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "allStop_0", [])
                Nil
            }
            }
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m32__updatecurrentpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_inherited(this, "UnitWaypointBehavior2", "setLastPathGeographicMapCellPosition_1", [jr.call_inherited(this, "UnitWaypointBehavior2", "getCurrentPathGeographicMapCellPosition_0", [])])
        jr.call_inherited(this, "UnitWaypointBehavior2", "setCurrentPathGeographicMapCellPosition_1", [jr.get_field(this, "nextUnvisitedPathGeographicMapCellPosition")])
        jr.set_field(this, "nextUnvisitedPathGeographicMapCellPosition", jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "currentGeographicMapCellHistoryP"), "getFirstUnvisited_0", []))
        jr.set_field(this, "afterNextUnvisitedPathGeographicMapCellPosition", jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "currentGeographicMapCellHistoryP"), "getAfterIfNotLast_1", [jr.get_field(this, "nextUnvisitedPathGeographicMapCellPosition")]))
        case jr.truth(jr.ne(jr.call_inherited(this, "UnitWaypointBehavior2", "getCurrentPathGeographicMapCellPosition_0", []), jr.get_field(this, "nextUnvisitedPathGeographicMapCellPosition"))) {
            True -> {
            jr.call(jr.get_field(this, "progressTimeDelayHelper"), "setStartTimeTNT_0", [])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m33__setwaypointpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_waypoint_layer] = jargs
        case jr.truth(jr.ne(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "waypointPathsListP"), "size_0", []), jr.JInt(0))) {
            True -> {
            jr.call_inherited(this, "UnitWaypointBehavior2", "setCurrentTargetLayerInterface_1", [l_waypoint_layer])
            let l__m_a_x = jr.as_i(jr.get_static("Integer", "MAX_VALUE"))
            jr.call_inherited(this, "UnitWaypointBehavior2", "setCurrentTargetDistance_1", [l__m_a_x])
            jr.call_inherited(this, "UnitWaypointBehavior2", "setRandomGeographicMapCellHistory_1", [jr.get_inherited(this, "UnitWaypointBehavior2", "waypointPathsListP")])
            Nil
        }
            False -> {
            jr.call(jr.call(jr.call(l_waypoint_layer, "getWaypointBehavior_0", []), "getWaypoint_0", []), "visit_1", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer")])
            jr.call(jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getCaptionAnimationHelper_0", []), "update_2", [jr.get_field(jr.get_field(this, "unitWaypointStrings_pUnitWaypointBehavior2"), "ALREADY_THERE_SHORT"), jr.get_field(jr.get_field(this, "basicColorFactory"), "YELLOW")])
            jr.call(this, "removeWaypoint_2", [l_waypoint_layer, jr.get_field(jr.get_field(this, "unitWaypointStrings_pUnitWaypointBehavior2"), "ALREADY_THERE")])
            Nil
        }
        }
    jr.JNull
}

fn c1_m35__runwaypointpathtask(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_waypoint_layer] = jargs
        jr.call_inherited(this, "UnitWaypointBehavior2", "setWaypointPathsList_1", [jr.get_static("UnitWaypointBehavior2", "runningWaypointPathList")])
        case jr.truth(jr.call(jr.get_field(this, "waypointPathRunnable"), "isRunning_0", [])) {
            True -> {
            jr.throw(jr.new("Exception", [jr.JStr("Should never be running here")]))
            Nil
        }
            False -> Nil
        }
        jr.call(jr.get_field(this, "waypointPathRunnable"), "setRunning_1", [jr.JBool(True)])
        jr.call(jr.get_field(this, "waypointPathRunnable"), "setUnitLayer_1", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer")])
        jr.call(jr.get_field(this, "waypointPathRunnable"), "setTargetLayer_1", [l_waypoint_layer])
        jr.call(jr.get_field(this, "pathFindingThreadPool"), "runTask_1", [jr.get_field(this, "waypointPathRunnable")])
    jr.JNull
}

fn c1_m36__removewaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_waypoint_layer, l_reason] = jargs
        jr.call(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "waypoint2LogHelperP"), "removeWaypoint_4", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), this, l_waypoint_layer, l_reason])
        jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "targetList"), "remove_1", [l_waypoint_layer])
        jr.call(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "waypoint2LogHelperP"), "removeWaypointList_3", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), this, jr.get_inherited(this, "UnitWaypointBehavior2", "targetList")])
        case jr.truth(jr.eq(jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"), l_waypoint_layer)) {
            True -> {
            jr.call(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "waypoint2LogHelperP"), "removeWaypointClear_1", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer")])
            jr.call(this, "clearTarget_0", [])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m37__cleartarget(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "waypoint2LogHelperP"), "clearTarget_1", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer")])
        jr.call_inherited(this, "UnitWaypointBehavior2", "setCurrentTargetLayerInterface_1", [jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", [])])
        jr.call_inherited(this, "UnitWaypointBehavior2", "setTrackingWaypoint_1", [jr.JBool(False)])
        let l__m_a_x = jr.as_i(jr.get_static("Integer", "MAX_VALUE"))
        jr.call_inherited(this, "UnitWaypointBehavior2", "setCurrentTargetDistance_1", [l__m_a_x])
        jr.call(jr.call_static("TrackingEventHandler", "getInstance_0", []), "fireEvent_1", [jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "getTrackingEvent_0", [])])
    jr.JNull
}

fn c1_m38__iswaypointlistemptyoronlytargets(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_list = jr.get_inherited(this, "UnitWaypointBehavior2", "targetList")
            case jr.truth(jr.eq(jr.call(l_list, "size_0", []), jr.JInt(0))) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_list, "size_0", []), jr.JInt(1))))
            jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_layer_interface = jr.call(l_list, "get_1", [jr.get(l_index)])
            case jr.truth(jr.call(l_layer_interface, "isWaypointListEmptyOrOnlyTargets_0", [])) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m39__iscloserange(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_interface, l_target_distance] = jargs
    let l_target_distance = jr.as_i(l_target_distance)
    jr.lt(l_target_distance, jr.add(jr.get_field(this, "closeRange"), jr.call(l_layer_interface, "getHalfHeight_0", [])))
}

fn c1_m40__isinsensorrange(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_interface, l_target_distance] = jargs
    let l_target_distance = jr.as_i(l_target_distance)
    jr.lt(l_target_distance, jr.add(jr.get_field(this, "sensorRange"), jr.call(l_layer_interface, "getHalfHeight_0", [])))
}

fn c1_m43__getcurrenttargetingstatestring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_string_buffer = jr.new("StringMaker", [])
        case jr.truth(jr.ne(jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) {
            True -> {
            jr.call(l_string_buffer, "append_1", [jr.get_static("UnitWaypointBehavior2", "TARGET_LAYER")])
            jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "commonSeps"), "SPACE")])
            jr.call(l_string_buffer, "append_1", [jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "currentTargetLayerInterfaceP"), "getName_0", [])])
            jr.call(l_string_buffer, "append_1", [jr.JStr(" with ")])
            jr.call(l_string_buffer, "append_1", [jr.get_static("UnitWaypointBehavior2", "TARGET_DISTANCE")])
            jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "commonSeps"), "SPACE")])
            jr.call(l_string_buffer, "appendint_1", [jr.to_i(jr.call_inherited(this, "UnitWaypointBehavior2", "getCurrentTargetDistance_0", []))])
            Nil
        }
            False -> Nil
        }
    jr.call(l_string_buffer, "toString_0", [])
}

fn c1_m44__addwaypointfromuser(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_advanced_r_t_s_game_layer] = jargs
        case jr.truth(jr.call(l_advanced_r_t_s_game_layer, "isDestroyed_0", [])) {
            True -> {
            jr.throw(jr.new("Exception", [jr.concat(jr.JStr("Trying to add a dead: "), l_advanced_r_t_s_game_layer)]))
            Nil
        }
            False -> Nil
        }
        jr.call(jr.get_field(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "waypoint2LogHelperP"), "addWaypointFromUser_2", [jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), l_advanced_r_t_s_game_layer])
        jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "targetList"), "clear_0", [])
        jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "targetList"), "add_1", [l_advanced_r_t_s_game_layer])
        jr.call(this, "clearTarget_0", [])
    jr.JNull
}

fn c1_m47__addbuildingchase(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_allbinary_layer, l_cell_position] = jargs
        case jr.truth(jr.not(jr.call(jr.call(jr.get_field(this, "buildingSteeringVisitor"), "getList_0", []), "contains_1", [l_allbinary_layer]))) {
            True -> {
            jr.call(jr.call(jr.get_field(this, "buildingSteeringVisitor"), "getList_0", []), "add_1", [l_allbinary_layer])
            jr.call(jr.call(jr.get_field(this, "buildingSteeringVisitor"), "getPositionList_0", []), "add_1", [l_cell_position])
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.not(jr.call(jr.call_inherited(this, "UnitWaypointBehavior2", "getSteeringVisitorList_0", []), "contains_1", [jr.get_field(this, "buildingSteeringVisitor")]))) {
            True -> {
            jr.call(jr.call_inherited(this, "UnitWaypointBehavior2", "getSteeringVisitorList_0", []), "add_1", [jr.get_field(this, "buildingSteeringVisitor")])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m48__buildingchase(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_allbinary_layer, l_cell_position] = jargs
    jr.call(jr.get_inherited(this, "UnitWaypointBehavior2", "associatedAdvancedRTSGameLayer"), "buildingChase_2", [l_allbinary_layer, l_cell_position])
}

fn c1_jinit16(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_advanced_r_t_s_game_layer, l_fake_waypoint] = jargs
        jr.super_init("UnitWaypointBehavior", this, [l_owner_advanced_r_t_s_game_layer, l_fake_waypoint])
        c1_jfields(this)
        jr.set_field(this, "progressTimeDelayHelper", jr.new("TimeDelayHelper", [jr.JInt(5000)]))
        jr.set_field(this, "wanderPathsList", jr.new("BasicArrayListD", []))
        let l_features = jr.call_static("Features", "getInstance_0", [])
        jr.set_field(this, "waypointPathRunnable", case jr.truth(jr.call_static("J2MEUtil", "isHTML_0", [])) { True -> jr.new("MultipassWaypointPathRunnable", []) False -> jr.new("WaypointPathRunnable", []) })
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "UnitWaypointBehavior2",
        "org.allbinary.game.layer.unit.UnitWaypointBehavior2",
        "UnitWaypointBehavior",
        [],
        False,
        [#("logUtil", jr.JNull), #("unitWaypointStrings_pUnitWaypointBehavior2", jr.JNull), #("basicColorFactory", jr.JNull), #("layerDistanceUtil", jr.JNull), #("pathFindingThreadPool", jr.JNull), #("progressTimeDelayHelper", jr.JNull), #("wanderPathsList", jr.JNull), #("waypointPathRunnable", jr.JNull), #("sensorRange", jr.JInt(0)), #("closeRange", jr.JInt(0)), #("nextUnvisitedPathGeographicMapCellPosition", jr.JNull), #("afterNextUnvisitedPathGeographicMapCellPosition", jr.JNull), #("waitingOnTargetPath", jr.JBool(False)), #("waitingOnWaypointPath", jr.JBool(False)), #("targetWithoutCachedPathLayerInterface", jr.JNull), #("buildingSteeringVisitor", jr.JNull)],
        [#("runningWaypointPathList", jr.JNull), #("TARGET_DISTANCE", jr.JStr("Target Distance")), #("TARGET_LAYER", jr.JStr("Target Layer"))],
        [
            jr.Method("initRange_1", ["int"], False, c1_m17__initrange), 
            jr.Method("getNextUnvisitedPathGeographicMapCellPosition_0", [], False, c1_m18__getnextunvisitedpathgeographicmapcellposition), 
            jr.Method("isRunning_0", [], False, c1_m19__isrunning), 
            jr.Method("processTick_1", ["AllBinaryLayerManager"], False, c1_m20__processtick), 
            jr.Method("onEnemyMovement_1", ["AdvancedRTSGameLayer"], False, c1_m21__onenemymovement), 
            jr.Method("processPossibleTarget_2", ["AdvancedRTSGameLayer", "int"], False, c1_m22__processpossibletarget), 
            jr.Method("teleportIfNoProgress_0", [], False, c1_m23__teleportifnoprogress), 
            jr.Method("setTarget_2", ["AdvancedRTSGameLayer", "int"], False, c1_m24__settarget), 
            jr.Method("setTargetPath_0", [], False, c1_m25__settargetpath), 
            jr.Method("setGeographicMapCellHistoryPath_1", ["BasicArrayList"], False, c1_m26__setgeographicmapcellhistorypath), 
            jr.Method("processWaypoint_0", [], False, c1_m27__processwaypoint), 
            jr.Method("wander_0", [], False, c1_m28__wander), 
            jr.Method("visitIfAtMidPoint_1", ["GeographicMapCellPosition"], False, c1_m29__visitifatmidpoint), 
            jr.Method("processTargetList_0", [], False, c1_m30__processtargetlist), 
            jr.Method("processTargeting_0", [], False, c1_m31__processtargeting), 
            jr.Method("updateCurrentPathGeographicMapCellPosition_0", [], False, c1_m32__updatecurrentpathgeographicmapcellposition), 
            jr.Method("setWaypointPath_1", ["AdvancedRTSGameLayer"], False, c1_m33__setwaypointpath), 
            jr.Method("runWaypointPathTask_1", ["AdvancedRTSGameLayer"], False, c1_m35__runwaypointpathtask), 
            jr.Method("removeWaypoint_2", ["RTSLayer", "String"], False, c1_m36__removewaypoint), 
            jr.Method("clearTarget_0", [], False, c1_m37__cleartarget), 
            jr.Method("isWaypointListEmptyOrOnlyTargets_0", [], False, c1_m38__iswaypointlistemptyoronlytargets), 
            jr.Method("isCloseRange_2", ["AdvancedRTSGameLayer", "int"], False, c1_m39__iscloserange), 
            jr.Method("isInSensorRange_2", ["CollidableDestroyableDamageableLayer", "int"], False, c1_m40__isinsensorrange), 
            jr.Method("getCurrentTargetingStateString_0", [], False, c1_m43__getcurrenttargetingstatestring), 
            jr.Method("addWaypointFromUser_1", ["AdvancedRTSGameLayer"], False, c1_m44__addwaypointfromuser), 
            jr.Method("addBuildingChase_2", ["AllBinaryLayer", "GeographicMapCellPosition"], False, c1_m47__addbuildingchase), 
            jr.Method("buildingChase_2", ["AllBinaryLayer", "GeographicMapCellPosition"], False, c1_m48__buildingchase), 
            jr.Method("jinit_2", ["UnitLayer", "AdvancedRTSGameLayer"], False, c1_jinit16)],
        c1_jfields,
        c1_jclinit,
    )
}

// class UnitWaypointBehavior2$BuildingSteeringVisitor

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "positionList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m2__visit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type] = jargs
    jr.method(fn() {
                let l_log_util = jr.call_static("LogUtil", "getInstance_0", [])
                jr.try_catch(fn() {
                case jr.truth(jr.gt(jr.call(jr.call_inherited(this, "UnitWaypointBehavior2$BuildingSteeringVisitor", "getList_0", []), "size_0", []), jr.JInt(0))) {
                    True -> {
                    let l_allbinary_layer = jr.call(jr.call_inherited(this, "UnitWaypointBehavior2$BuildingSteeringVisitor", "getList_0", []), "get_1", [jr.JInt(0)])
                    let l_cell_position = jr.call(jr.call(this, "getPositionList_0", []), "get_1", [jr.JInt(0)])
                    let l_clear = jr.call(jr.outer(this, 1), "buildingChase_2", [l_allbinary_layer, l_cell_position])
                    case jr.truth(l_clear) {
                        True -> {
                        jr.call(jr.call_inherited(this, "UnitWaypointBehavior2$BuildingSteeringVisitor", "getList_0", []), "clear_0", [])
                        jr.call(jr.get_field(this, "positionList"), "clear_0", [])
                        jr.ret(jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.ret(jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE"))
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
                jr.call(l_log_util, "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.JStr("visit"), l_e])
                jr.ret(jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
                Nil
            } })], fn() { Nil })
        jr.JNull
    })
}

fn c2_m3__getpositionlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "positionList")
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("SteeringVisitor", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "UnitWaypointBehavior2$BuildingSteeringVisitor",
        "org.allbinary.game.layer.unit.UnitWaypointBehavior2$BuildingSteeringVisitor",
        "SteeringVisitor",
        [],
        False,
        [#("jouter", jr.JNull), #("positionList", jr.JNull)],
        [],
        [
            jr.Method("visit_1", ["Object"], False, c2_m2__visit), 
            jr.Method("getPositionList_0", [], False, c2_m3__getpositionlist), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

