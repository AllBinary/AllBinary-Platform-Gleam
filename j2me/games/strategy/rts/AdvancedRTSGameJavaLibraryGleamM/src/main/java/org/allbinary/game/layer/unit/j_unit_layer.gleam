// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class UnitLayer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "basicColorFactory", jr.call_static("BasicColorFactory", "getInstance_0", []))
    jr.set_field(this, "groupCommonFactory", jr.call_static("GroupCommonFactory", "getInstance_0", []))
    jr.set_field(this, "layerPartialCellPositionsUtil", jr.call_static("LayerPartialCellPositionsUtil", "getInstance_0", []))
    jr.set_field(this, "layerDistanceUtil_UnitLayer", jr.call_static("LayerDistanceUtil", "getInstance_0", []))
    jr.set_field(this, "angleFactory", jr.call_static("AngleFactory", "getInstance_0", []))
    jr.set_field(this, "cellPositionFactory", jr.call_static("CellPositionFactory", "getInstance_0", []))
    jr.set_field(this, "accelerationBasicDecimal", jr.new("BasicDecimal", [jr.JInt(1600)]))
    jr.set_field(this, "decelerationBasicDecimal", jr.new("BasicDecimal", [jr.JInt(-1000)]))
    jr.set_field(this, "resourceAnimation", jr.call(jr.call_static("NullIndexedAnimationFactory", "getFactoryInstance_0", []), "getInstance_1", [jr.JInt(0)]))
    jr.set_field(this, "pathAnimation", jr.call(jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), "getInstance_1", [jr.JInt(0)]))
    jr.set_field(this, "captionAnimationHelper", jr.new("CaptionAnimationHelper", [jr.call(jr.call(jr.call_static("FeaturedAnimationInterfaceFactoryInterfaceFactory", "getInstance_0", []), "get_1", [jr.get_field(jr.call_static("LayerCaptionResources", "getInstance_0", []), "RESOURCE")]), "getInstance_1", [jr.JInt(0)]), jr.JInt(-23), jr.JInt(-25), jr.JInt(6), jr.JInt(0)]))
    jr.set_field(this, "resourceLoad", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "rtsLogHelper", jr.call_static("RTSLayerLogHelper", "getInstance_0", []))
    jr.set_field(this, "movementAngle", jr.get_field(jr.get_field(this, "angleFactory"), "NOT_ANGLE"))
    jr.set_field(this, "steeringInsideGeographicMapCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
    jr.set_field(this, "sensorGeographicMapCellPositionList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "CAPITAL_EVENT", jr.new("CapitalEvent", [this]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("UnitLayer", "partialPositionList", jr.new("BasicArrayListS", [jr.JInt(4)]))
    jr.JNull
}

fn c1_m31__setallbinarygamelayermanager(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager] = jargs
        jr.call_super("AdvancedRTSGameLayer", this, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
        jr.call(jr.get_field(this, "initPathAnimation"), "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
    jr.JNull
}

fn c1_m32__updatewaypointbehavior(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface] = jargs
        let l_hashtable = jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", [])
        jr.call(l_hashtable, "put_2", [jr.get_field(jr.get_field(this, "groupCommonFactory"), "ID"), jr.call_inherited(this, "UnitLayer", "getGroupInterface_0", [])])
        jr.call(l_hashtable, "put_2", [jr.get_static("Layer", "ID"), this])
        jr.call(l_hashtable, "put_2", [jr.get_static("AllBinaryGameLayerManager", "ID"), jr.get_inherited(this, "UnitLayer", "allBinaryGameLayerManagerP")])
        jr.call_inherited(this, "UnitLayer", "setWaypointBehavior_1", [jr.new("UnitWaypointBehavior2", [this, jr.call(jr.get_field(this, "waypointLayerInterfaceFactoryInterface"), "getNextInstance_4", [l_hashtable, jr.get_inherited(this, "UnitLayer", "x"), jr.get_inherited(this, "UnitLayer", "y"), jr.get_inherited(this, "UnitLayer", "z")])])])
        let l_features = jr.call_static("Features", "getInstance_0", [])
        let l_waypoint = case jr.truth(jr.call_static("J2MEUtil", "isHTML_0", [])) { True -> jr.new("MultipassNoCacheWaypoint", [this, jr.call_static("AttackSound", "getInstance_0", [])]) False -> jr.new("NoCacheWaypoint", [this, jr.call_static("AttackSound", "getInstance_0", [])]) }
        jr.call(jr.call_inherited(this, "UnitLayer", "getWaypointBehavior_0", []), "setWaypoint_1", [l_waypoint])
        jr.call_super("AdvancedRTSGameLayer", this, "updateWaypointBehavior_1", [l_geographic_map_interface])
        jr.call(this, "initRangeHack_0", [])
    jr.JNull
}

fn c1_m33__construct(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_player_layer_interface] = jargs
        jr.call_super("AdvancedRTSGameLayer", this, "construct_1", [l_rts_player_layer_interface])
        jr.call(jr.call_static("TrackingEventHandler", "getInstance_0", []), "addListenerInterface_1", [this])
        jr.call(jr.call_static("WaypointEventHandlerFactory", "getInstance_1", [jr.aget(jr.call_inherited(this, "UnitLayer", "getGroupInterface_0", []), jr.JInt(0))]), "addListenerInterface_1", [jr.call(this, "getUnitWaypointBehavior_0", [])])
        jr.call(jr.call_static("BuildingEventHandler", "getInstance_0", []), "addListenerInterface_1", [this])
        jr.call(jr.call(this, "getUnitWaypointBehavior_0", []), "setCurrentPathGeographicMapCellPosition_1", [jr.call(this, "getCurrentGeographicMapCellPosition_0", [])])
        jr.call(this, "updateSensorGeographicMapCellPositionList_0", [])
        jr.call(jr.call(this, "getUnitWaypointBehavior_0", []), "setLastPathGeographicMapCellPosition_1", [jr.call(jr.call(this, "getUnitWaypointBehavior_0", []), "getCurrentPathGeographicMapCellPosition_0", [])])
    jr.JNull
}

fn c1_m35__updatesensorgeographicmapcellpositionlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.call(jr.call_static("VisibleCellPositionsSingleton", "getInstance_0", []), "shouldProcess_0", [])) {
            True -> {
            let l_current_geographic_map_cell_position = jr.call(this, "getCurrentGeographicMapCellPosition_0", [])
            jr.call(jr.get_field(this, "sensorGeographicMapCellPositionList"), "clear_0", [])
            jr.call(jr.get_field(this, "sensorGeographicMapCellPositionList"), "add_1", [l_current_geographic_map_cell_position])
            let l_sensor_range = jr.as_i(jr.mul(jr.get_field(this, "weaponRange"), jr.get_static("UnitLayer", "SENSOR_RANGE_MULTIPLIER")))
            let l_geographic_map_composite_interface = jr.get_inherited(this, "UnitLayer", "allBinaryGameLayerManagerP")
            let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
            let l_tiled_layer = jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", [])
            let l_total_cells = jr.as_i(jr.div(jr.div(l_sensor_range, jr.call(l_tiled_layer, "getCellHeight_0", [])), jr.JInt(2)))
            let l_geographic_map_cell_position_factory = jr.call(l_geographic_map_interface, "getGeographicMapCellPositionFactory_0", [])
            let l_column = jr.as_i(jr.call(l_current_geographic_map_cell_position, "getColumn_0", []))
            let l_row = jr.as_i(jr.call(l_current_geographic_map_cell_position, "getRow_0", []))
            let l_last_column = jr.cell(jr.as_i(jr.add(l_column, l_total_cells)))
            let l_last_row = jr.cell(jr.as_i(jr.add(l_row, l_total_cells)))
            case jr.truth(jr.gt(jr.get(l_last_column), jr.call(l_tiled_layer, "getColumns_0", []))) {
                True -> {
                jr.set(l_last_column, jr.as_i(jr.call(l_tiled_layer, "getColumns_0", [])))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.gt(jr.get(l_last_row), jr.call(l_tiled_layer, "getRows_0", []))) {
                True -> {
                jr.set(l_last_row, jr.as_i(jr.call(l_tiled_layer, "getRows_0", [])))
                Nil
            }
                False -> Nil
            }
            let l_first_column = jr.cell(jr.as_i(jr.sub(l_column, l_total_cells)))
            let l_first_row = jr.cell(jr.as_i(jr.sub(l_row, l_total_cells)))
            case jr.truth(jr.lt(jr.get(l_first_column), jr.JInt(0))) {
                True -> {
                jr.set(l_first_column, jr.as_i(jr.JInt(0)))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.lt(jr.get(l_first_row), jr.JInt(0))) {
                True -> {
                jr.set(l_first_row, jr.as_i(jr.JInt(0)))
                Nil
            }
                False -> Nil
            }
            {
                let l_index = jr.cell(jr.as_i(jr.sub(jr.get(l_last_column), jr.JInt(1))))
                jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.get(l_first_column)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
                {
                    let l_index2 = jr.cell(jr.as_i(jr.sub(jr.get(l_last_row), jr.JInt(1))))
                    jr.for_simple(fn() { jr.ge(jr.get(l_index2), jr.get(l_first_row)) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, -1, True) Nil }, fn() {
                    let l_geographic_map_cell_position = jr.call(l_geographic_map_cell_position_factory, "getAt_2", [jr.get(l_index), jr.get(l_index2)])
                    case jr.truth(jr.not(jr.call(jr.get_field(this, "sensorGeographicMapCellPositionList"), "contains_1", [l_geographic_map_cell_position]))) {
                        True -> {
                        jr.call(jr.get_field(this, "sensorGeographicMapCellPositionList"), "add_1", [l_geographic_map_cell_position])
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m36__getsensorgeographicmapcellpositionlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "sensorGeographicMapCellPositionList")
}

fn c1_m37__select(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "pathAnimation", jr.get_field(this, "initPathAnimation"))
        jr.call_super("AdvancedRTSGameLayer", this, "select_0", [])
    jr.JNull
}

fn c1_m38__deselect(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "pathAnimation", jr.call(jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), "getInstance_1", [jr.JInt(0)]))
        jr.call_super("AdvancedRTSGameLayer", this, "deselect_0", [])
    jr.JNull
}

fn c1_m39__setselected(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_selected] = jargs
        jr.call_super("AdvancedRTSGameLayer", this, "setSelected_1", [l_selected])
        case jr.truth(l_selected) {
            True -> {
            case jr.truth(jr.get_inherited(this, "UnitLayer", "debug")) {
                True -> {
                jr.set_field(this, "rtsLogHelper", jr.call_static("RTSLayerSelectedLogHelper", "getInstance_0", []))
                Nil
            }
                False -> Nil
            }
            jr.set_inherited(this, "UnitLayer", "rtsLayer2LogHelper", jr.call_static("RTSLayer2SelectedLogHelper", "getInstance_0", []))
            Nil
        }
            False -> {
            case jr.truth(jr.get_inherited(this, "UnitLayer", "debug")) {
                True -> {
                jr.set_field(this, "rtsLogHelper", jr.call_static("RTSLayerLogHelper", "getInstance_0", []))
                Nil
            }
                False -> Nil
            }
            jr.set_inherited(this, "UnitLayer", "rtsLayer2LogHelper", jr.call_static("RTSLayer2LogHelper", "getInstance_0", []))
            Nil
        }
        }
    jr.JNull
}

fn c1_m40__setclosestgeographicmapcellhistory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_paths_list] = jargs
        jr.call(jr.get_field(this, "rtsLogHelper"), "setClosestGeographicMapCellHistory_2", [this, l_paths_list])
        let l_closest_index = jr.cell(jr.as_i(jr.JInt(-1)))
        let l_shortest_distance = jr.cell(jr.as_i(jr.get_static("Integer", "MAX_VALUE")))
        let l_current_distance = jr.cell(jr.as_i(jr.get_static("Integer", "MAX_VALUE")))
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_paths_list, "size_0", []), jr.JInt(1))))
            jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_geographic_map_cell_position_basic_array_list = jr.call(l_paths_list, "get_1", [jr.get(l_index)])
            let l_geographic_map_cell_position = jr.call(l_geographic_map_cell_position_basic_array_list, "get_1", [jr.sub(jr.call(l_geographic_map_cell_position_basic_array_list, "size_0", []), jr.JInt(1))])
            jr.set(l_current_distance, jr.as_i(jr.call(jr.get_field(this, "layerDistanceUtil_UnitLayer"), "getDistanceAt_2", [this, jr.call(l_geographic_map_cell_position, "getMidPoint_0", [])])))
            case jr.truth(jr.lt(jr.get(l_current_distance), jr.get(l_shortest_distance))) {
                True -> {
                jr.set(l_shortest_distance, jr.as_i(jr.get(l_current_distance)))
                jr.set(l_closest_index, jr.as_i(jr.get(l_index)))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
        case jr.truth(jr.ge(jr.get(l_closest_index), jr.JInt(0))) {
            True -> {
            let l_geographic_map_cell_position_basic_array_list = jr.call(l_paths_list, "get_1", [jr.get(l_closest_index)])
            let l_geographic_map_cell_position = jr.call(l_geographic_map_cell_position_basic_array_list, "get_1", [jr.JInt(0)])
            jr.call(this, "teleportTo_1", [l_geographic_map_cell_position])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m41__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_history, l_geographic_map_cell_position_basic_array_list] = jargs
        jr.call(l_geographic_map_cell_history, "trackAll_1", [l_geographic_map_cell_position_basic_array_list])
    jr.JNull
}

fn c1_m42__onmovement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tracking_event] = jargs
        jr.try_catch(fn() {
            let l_layer_interface = jr.call(l_tracking_event, "getLayerInterface_0", [])
            case jr.truth(jr.ne(jr.aget(jr.call(l_layer_interface, "getGroupInterface_0", []), jr.JInt(0)), jr.aget(jr.call_inherited(this, "UnitLayer", "getGroupInterface_0", []), jr.JInt(0)))) {
                True -> {
                jr.call(jr.call(jr.call(this, "getUnitWaypointBehavior_0", []), "getPossibleTargetList_0", []), "add_1", [l_layer_interface])
                jr.call(l_layer_interface, "onMovementFound_1", [jr.call(this, "getTrackingEvent_0", [])])
                Nil
            }
                False -> Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "UnitLayer", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "UnitLayer", "commonStrings"), "EXCEPTION"), this, jr.JStr("onMovement"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m43__onmovementfound(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tracking_event] = jargs
        let l_layer_interface = jr.call(l_tracking_event, "getLayerInterface_0", [])
        case jr.truth(jr.ne(jr.aget(jr.call(l_layer_interface, "getGroupInterface_0", []), jr.JInt(0)), jr.aget(jr.call_inherited(this, "UnitLayer", "getGroupInterface_0", []), jr.JInt(0)))) {
            True -> {
            jr.call(jr.call(jr.call(this, "getUnitWaypointBehavior_0", []), "getPossibleTargetList_0", []), "add_1", [l_layer_interface])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m45__initrangehack(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_basic_weapon_part = jr.aget(jr.call_inherited(this, "UnitLayer", "getPartInterfaceArray_0", []), jr.JInt(0))
        let l_weapon_properties = jr.call(l_basic_weapon_part, "getWeaponProperties_0", [])
        jr.set_field(this, "weaponRange", jr.as_i(jr.call(l_weapon_properties, "getRange_0", [])))
        jr.set_inherited(this, "UnitLayer", "initRangeAnimation", jr.call_static("AdjustedCircleAnimation", "createW_4", [jr.get_field(this, "weaponRange"), jr.get_field(this, "weaponRange"), jr.call_inherited(this, "UnitLayer", "getWidth_0", []), jr.get_field(jr.get_field(this, "basicColorFactory"), "GREEN")]))
        let l_sensor_range = jr.as_i(jr.mul(jr.get_field(this, "weaponRange"), jr.get_static("UnitLayer", "SENSOR_RANGE_MULTIPLIER")))
        jr.set_inherited(this, "UnitLayer", "initSensorRangeAnimation", jr.call_static("AdjustedCircleAnimation", "createW_4", [l_sensor_range, l_sensor_range, jr.call_inherited(this, "UnitLayer", "getWidth_0", []), jr.get_field(jr.get_field(this, "basicColorFactory"), "RED")]))
        jr.call(jr.call(this, "getUnitWaypointBehavior_0", []), "initRange_1", [jr.get_field(this, "weaponRange")])
        jr.set_field(jr.get_inherited(this, "UnitLayer", "fireTimeHelper"), "delay", jr.as_i(jr.to_i(jr.call(l_weapon_properties, "getReloadTime_0", []))))
    jr.JNull
}

fn c1_m46__processbuilttick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_layer_manager] = jargs
        case jr.truth(jr.not(jr.call(jr.call_inherited(this, "UnitLayer", "getHealthInterface_0", []), "isAlive_0", []))) {
            True -> {
            case jr.truth(jr.call_inherited(this, "UnitLayer", "isReadyForExplosion_0", [])) {
                True -> {
                let l_current_frame = jr.as_i(jr.call(jr.get_inherited(this, "UnitLayer", "destroyAnimationInterface"), "getFrame_0", []))
                let l_size = jr.as_i(jr.sub(jr.call(jr.get_inherited(this, "UnitLayer", "destroyAnimationInterface"), "getSize_0", []), jr.JInt(1)))
                case jr.truth(jr.eq(l_current_frame, l_size)) {
                    True -> {
                    case jr.truth(jr.not(jr.call(jr.call_inherited(this, "UnitLayer", "getHealthInterface_0", []), "isAlive_0", []))) {
                        True -> {
                        jr.call(this, "setDestroyed_1", [jr.JBool(True)])
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                    False -> {
                    jr.call(jr.get_inherited(this, "UnitLayer", "destroyAnimationInterface"), "nextFrame_0", [])
                    Nil
                }
                }
                Nil
            }
                False -> {
                jr.call_inherited(this, "UnitLayer", "setAnimationInterface_1", [jr.get_inherited(this, "UnitLayer", "destroyAnimationInterface")])
                jr.call(jr.call_static("SecondaryPlayerQueueFactory", "getInstance_0", []), "add_1", [jr.call_static("ExplosionBasicSound", "getInstance_0", [])])
                jr.call(jr.get_inherited(this, "UnitLayer", "shakeListener"), "onSmallShakeEvent_0", [])
                jr.call(jr.get_inherited(this, "UnitLayer", "vibration"), "vibrate_3", [jr.get_inherited(this, "UnitLayer", "duration"), jr.JInt(0), jr.JInt(0)])
                jr.call_inherited(this, "UnitLayer", "setReadyForExplosion_1", [jr.JBool(True)])
                Nil
            }
            }
            Nil
        }
            False -> {
            jr.call_super("AdvancedRTSGameLayer", this, "processBuiltTick_1", [l_all_binary_layer_manager])
            Nil
        }
        }
        jr.call(jr.get_field(this, "captionAnimationHelper"), "tick_0", [])
        jr.call(jr.call(this, "getUnitWaypointBehavior_0", []), "processTick_1", [l_all_binary_layer_manager])
    jr.JNull
}

fn c1_m47__teleportto(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
        let l_point = jr.call(l_geographic_map_cell_position, "getMidPoint_0", [])
        jr.call_inherited(this, "UnitLayer", "setPosition_3", [jr.sub(jr.call(l_point, "getX_0", []), jr.call_inherited(this, "UnitLayer", "getHalfWidth_0", [])), jr.sub(jr.call(l_point, "getY_0", []), jr.call_inherited(this, "UnitLayer", "getHalfHeight_0", [])), jr.get_inherited(this, "UnitLayer", "z")])
    jr.JNull
}

fn c1_m48__getcurrentgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_geographic_map_composite_interface = jr.get_inherited(this, "UnitLayer", "allBinaryGameLayerManagerP")
        let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
        let l_geographic_map_cell_position = jr.call(l_geographic_map_interface, "getCellPositionAtXY_2", [jr.add(jr.get_inherited(this, "UnitLayer", "x"), jr.call_inherited(this, "UnitLayer", "getHalfWidth_0", [])), jr.add(jr.get_inherited(this, "UnitLayer", "y"), jr.call_inherited(this, "UnitLayer", "getHalfHeight_0", []))])
        let l_race_track_geographic_map = l_geographic_map_interface
        case jr.truth(jr.not(jr.call(l_race_track_geographic_map, "isValid_1", [l_geographic_map_cell_position]))) {
            True -> {
            jr.throw(jr.new("Exception", [jr.concat(jr.JStr("Position is not really on the map: "), l_geographic_map_cell_position)]))
            Nil
        }
            False -> Nil
        }
    l_geographic_map_cell_position
}

fn c1_m49__fire(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_manager, l_game_key_event] = jargs
        case jr.truth(jr.call(jr.get_inherited(this, "UnitLayer", "fireTimeHelper"), "isTimeTNT_0", [])) {
            True -> {
            jr.call(this, "fireAll_1", [l_layer_manager])
            Nil
        }
            False -> {
            jr.call_inherited(this, "UnitLayer", "reload_0", [])
            Nil
        }
        }
    jr.JNull
}

fn c1_m50__left(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "initResourceAnimation"), "previousRotation_0", [])
        jr.call(jr.get_field(this, "decalAnimation"), "previousRotation_0", [])
        jr.call(jr.get_field(this, "rotationAnimationInterfaceP"), "previousRotation_0", [])
    jr.JNull
}

fn c1_m51__right(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "initResourceAnimation"), "nextRotation_0", [])
        jr.call(jr.get_field(this, "decalAnimation"), "nextRotation_0", [])
        jr.call(jr.get_field(this, "rotationAnimationInterfaceP"), "nextRotation_0", [])
    jr.JNull
}

fn c1_m52__down(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_velocity_properties = jr.call(jr.call(this, "getVehicleProperties_0", []), "getVelocityProperties_0", [])
        case jr.truth(jr.not(jr.call(l_velocity_properties, "isOverXYMaxForwardVelocity_0", []))) {
            True -> {
            jr.call(this, "accelerate_1", [jr.get_field(this, "decelerationBasicDecimal")])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m53__up(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_velocity_properties = jr.call(jr.call(this, "getVehicleProperties_0", []), "getVelocityProperties_0", [])
        case jr.truth(jr.not(jr.call(l_velocity_properties, "isOverXYMaxForwardVelocity_0", []))) {
            True -> {
            jr.call(this, "accelerate_1", [jr.get_field(this, "accelerationBasicDecimal")])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m54__initinputprocessors(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.aset(jr.get_inherited(this, "UnitLayer", "inputProcessorArray"), jr.get_static("MidpCanvas", "RIGHT"), jr.new("SpecialRightGameInputProcessor", [this]))
        jr.aset(jr.get_inherited(this, "UnitLayer", "inputProcessorArray"), jr.get_static("MidpCanvas", "LEFT"), jr.new("SpecialLeftGameInputProcessor", [this]))
        jr.aset(jr.get_inherited(this, "UnitLayer", "inputProcessorArray"), jr.get_static("MidpCanvas", "KEY_NUM0"), jr.new("SpecialFireGameInputProcessor", [this]))
        jr.aset(jr.get_inherited(this, "UnitLayer", "inputProcessorArray"), jr.get_static("MidpCanvas", "KEY_POUND"), jr.aget(jr.get_inherited(this, "UnitLayer", "inputProcessorArray"), jr.get_static("MidpCanvas", "KEY_NUM0")))
        jr.aset(jr.get_inherited(this, "UnitLayer", "inputProcessorArray"), jr.get_static("MidpCanvas", "DOWN"), jr.new("SpecialDownGameInputProcessor", [this]))
        jr.aset(jr.get_inherited(this, "UnitLayer", "inputProcessorArray"), jr.get_static("MidpCanvas", "UP"), jr.new("SpecialUpGameInputProcessor", [this]))
        jr.call_super("AdvancedRTSGameLayer", this, "initInputProcessors_0", [])
    jr.JNull
}

fn c1_m55__processinput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_manager] = jargs
        let l_list = jr.call_inherited(this, "UnitLayer", "getGameKeyEventList_0", [])
        let l_size = jr.as_i(jr.call(l_list, "size_0", []))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_any_type = jr.call(l_list, "get_1", [jr.get(l_index)])
            let l_key = jr.as_i(jr.call_static("GameKeyEventUtil", "getKey_1", [l_any_type]))
            jr.call(jr.aget(jr.get_inherited(this, "UnitLayer", "inputProcessorArray"), l_key), "processEvent_2", [l_layer_manager, jr.get_static("GameKeyEvent", "NONE")])
            Nil
        })
            Nil
        }
        jr.call(l_list, "clear_0", [])
        jr.call(this, "groundFriction_0", [])
        jr.call(this, "move_0", [])
    jr.JNull
}

fn c1_m56__accelerate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_accelerate] = jargs
        jr.call(jr.call(jr.call(this, "getVehicleProperties_0", []), "getVelocityProperties_0", []), "addVelocityi_3", [jr.call(l_accelerate, "getUnscaled_0", []), jr.to_i(jr.call(jr.call(jr.get_field(this, "rotationAnimationInterfaceP"), "getAngleInfoP_0", []), "getAngle_0", [])), jr.JInt(90)])
    jr.JNull
}

fn c1_m57__fireall(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_manager] = jargs
        let l_angle_info = jr.call(jr.get_field(this, "rotationAnimationInterfaceP"), "getAngleInfoP_0", [])
        let l_angle = jr.as_i(jr.to_i(jr.add(jr.call(l_angle_info, "getAngle_0", []), jr.get_inherited(this, "UnitLayer", "slightAngle"))))
        jr.call(jr.get_inherited(this, "UnitLayer", "hashtable"), "put_2", [jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.JInt(1)]), jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.to_i(jr.call(jr.call(jr.call_static("AngleFactory", "getInstance_0", []), "getAt_1", [l_angle]), "getValue_0", []))])])
        let l_salvo_interface = jr.aget(jr.call_inherited(this, "UnitLayer", "getPartInterfaceArray_0", []), jr.JInt(0))
        jr.call(l_salvo_interface, "process_3", [l_layer_manager, jr.to_s(l_angle), jr.to_s(jr.JInt(90))])
    jr.JNull
}

fn c1_m58__downgrade(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.gt(jr.call_inherited(this, "UnitLayer", "getLevel_0", []), jr.JInt(1))) {
            True -> {
            jr.call_super("AdvancedRTSGameLayer", this, "downgrade_0", [])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m59__upgrade(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_super("AdvancedRTSGameLayer", this, "upgrade_0", [])
        jr.call(this, "initRangeHack_0", [])
    jr.JNull
}

fn c1_m60__groundfriction(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_vehicle_friction_properties = jr.call(jr.call(this, "getVehicleProperties_0", []), "getVehicleFrictionProperties_0", [])
        jr.call(jr.call(jr.call(this, "getVehicleProperties_0", []), "getVehicleFrictionProperties_0", []), "friction_2", [jr.call(jr.call(this, "getVehicleProperties_0", []), "getVelocityProperties_0", []), jr.call(l_vehicle_friction_properties, "getTireFrictionNominator_0", [])])
    jr.JNull
}

fn c1_m61__trackto(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_reason] = jargs
        let l_waypoint_behavior_base = jr.get_inherited(this, "UnitLayer", "waypointBehaviorBase")
        let l_next_unvisited_path_geographic_map_cell_position = jr.call(l_waypoint_behavior_base, "getNextUnvisitedPathGeographicMapCellPosition_0", [])
        let l_point = jr.call(l_next_unvisited_path_geographic_map_cell_position, "getMidPoint_0", [])
        let l_dx = jr.as_i(jr.sub(jr.add(jr.call_inherited(this, "UnitLayer", "getXP_0", []), jr.call_inherited(this, "UnitLayer", "getHalfWidth_0", [])), jr.call(l_point, "getX_0", [])))
        let l_dy = jr.as_i(jr.sub(jr.add(jr.call_inherited(this, "UnitLayer", "getYP_0", []), jr.call_inherited(this, "UnitLayer", "getHalfHeight_0", [])), jr.call(l_point, "getY_0", [])))
        jr.call(jr.get_field(this, "rtsLogHelper"), "trackTo_5", [this, l_next_unvisited_path_geographic_map_cell_position, l_dx, l_dy, l_reason])
        jr.call(this, "trackToDXY_2", [l_dx, l_dy])
    jr.JNull
}

fn c1_m62__tracktodxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_dx, l_dy] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
        let l_angle_of_target = jr.as_i(jr.JInt(0))
        jr.call(this, "trackToDXYTargetAngle_3", [l_dx, l_dy, l_angle_of_target])
    jr.JNull
}

fn c1_m63__turnto(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_dx, l_dy, l_target_angle] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
    let l_target_angle = jr.cell(jr.as_i(l_target_angle))
    jr.method(fn() {
            let l_waypoint_behavior_base = jr.get_inherited(this, "UnitLayer", "waypointBehaviorBase")
            let l_next_unvisited_path_geographic_map_cell_position = jr.call(l_waypoint_behavior_base, "getNextUnvisitedPathGeographicMapCellPosition_0", [])
            let l_evading = jr.cell(jr.JBool(False))
            case jr.truth(jr.eq(jr.call(jr.call(this, "getUnitWaypointBehavior_0", []), "getSensorAction_0", []), jr.get_field(jr.call_static("SensorActionFactory", "getInstance_0", []), "EVADE"))) {
            True -> {
            jr.call(jr.get_field(this, "rtsLogHelper"), "evade_1", [this])
            jr.set(l_evading, jr.JBool(True))
            jr.compound(fn() { jr.get(l_target_angle) }, fn(jv) { jr.add(jv, jr.JInt(180)) }, fn(jv) { jr.set(l_target_angle, jv) })
            Nil
        }
            False -> Nil
        }
            let l_angle_info = jr.call(jr.get_field(this, "rotationAnimationInterfaceP"), "getAngleInfoP_0", [])
            let l_angle = jr.as_i(jr.call(jr.call_static("FrameUtil", "getInstance_0", []), "adjustAngleToFrameAngle_1", [jr.sub(jr.to_i(jr.call(l_angle_info, "getAngle_0", [])), jr.JInt(270))]))
            jr.call(jr.get_field(this, "rtsLogHelper"), "turnTo_8", [this, l_dx, l_dy, l_angle_info, l_angle, jr.get_field(this, "movementAngle"), jr.get(l_evading), jr.get(l_target_angle)])
            let l_game_key_event_factory = jr.call_static("GameKeyEventFactory", "getInstance_0", [])
            case jr.truth(case jr.truth(jr.eq(l_dx, jr.JInt(0))) { True -> jr.eq(l_dy, jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.call(jr.get_field(this, "rtsLogHelper"), "doneMoving_1", [this])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.to_i(jr.call(jr.get_field(this, "movementAngle"), "getValue_0", [])), l_angle)) {
            True -> {
            case jr.truth(case jr.truth(jr.gt(l_dx, jr.JInt(0))) { True -> jr.eq(jr.get_field(this, "movementAngle"), jr.get_field(jr.get_field(this, "angleFactory"), "LEFT")) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_field(this, "rtsLogHelper"), "movingLeft_1", [this])
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.lt(l_dx, jr.JInt(0))) { True -> jr.eq(jr.get_field(this, "movementAngle"), jr.get_field(jr.get_field(this, "angleFactory"), "RIGHT")) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_field(this, "rtsLogHelper"), "movingRight_1", [this])
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.gt(l_dy, jr.JInt(0))) { True -> jr.eq(jr.get_field(this, "movementAngle"), jr.get_field(jr.get_field(this, "angleFactory"), "UP")) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_field(this, "rtsLogHelper"), "movingUp_1", [this])
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.lt(l_dy, jr.JInt(0))) { True -> jr.eq(jr.get_field(this, "movementAngle"), jr.get_field(jr.get_field(this, "angleFactory"), "DOWN")) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_field(this, "rtsLogHelper"), "movingDown_1", [this])
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            jr.call(jr.get_field(this, "rtsLogHelper"), "currentMoveEnded_1", [this])
            case jr.truth(case jr.truth(jr.eq(jr.get_field(this, "movementAngle"), jr.get_field(jr.get_field(this, "angleFactory"), "LEFT"))) { True -> jr.JBool(True) False -> jr.eq(jr.get_field(this, "movementAngle"), jr.get_field(jr.get_field(this, "angleFactory"), "RIGHT")) }) {
                True -> {
                jr.call(this, "handleDeltalY_2", [l_dx, l_dy])
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.eq(jr.get_field(this, "movementAngle"), jr.get_field(jr.get_field(this, "angleFactory"), "UP"))) { True -> jr.JBool(True) False -> jr.eq(jr.get_field(this, "movementAngle"), jr.get_field(jr.get_field(this, "angleFactory"), "DOWN")) }) {
                True -> {
                jr.call(this, "handleDeltalX_2", [l_dx, l_dy])
                Nil
            }
                False -> Nil
            }
            }
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            case jr.truth(jr.ne(l_next_unvisited_path_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) {
                True -> {
                case jr.truth(jr.ne(jr.get_field(this, "steeringInsideGeographicMapCellPosition"), l_next_unvisited_path_geographic_map_cell_position)) {
                    True -> {
                    case jr.truth(case jr.truth(jr.gt(jr.call_static("Math", "abs_1", [l_dx]), jr.call_static("Math", "abs_1", [l_dy]))) { True -> jr.ne(l_dy, jr.JInt(0)) False -> jr.JBool(False) }) {
                        True -> {
                        jr.call(this, "handleDeltalY_2", [l_dx, l_dy])
                        Nil
                    }
                        False -> case jr.truth(jr.ne(l_dx, jr.JInt(0))) {
                        True -> {
                        jr.call(this, "handleDeltalX_2", [l_dx, l_dy])
                        Nil
                    }
                        False -> {
                        jr.call(this, "handleDeltalY_2", [l_dx, l_dy])
                        Nil
                    }
                    }
                    }
                    Nil
                }
                    False -> Nil
                }
                let l_delta_angle2 = jr.as_i(jr.sub(jr.call(jr.get_field(this, "movementAngle"), "getValue_0", []), l_angle))
                case jr.truth(jr.gt(l_delta_angle2, jr.JInt(0))) {
                    True -> {
                    jr.call(jr.get_field(this, "rtsLogHelper"), "rotateRight_1", [this])
                    jr.call(jr.call_inherited(this, "UnitLayer", "getGameKeyEventList_0", []), "add_1", [jr.call(l_game_key_event_factory, "getInstanceForKey_2", [this, jr.get_static("MidpCanvas", "RIGHT")])])
                    Nil
                }
                    False -> {
                    jr.call(jr.get_field(this, "rtsLogHelper"), "rotateLeft_1", [this])
                    jr.call(jr.call_inherited(this, "UnitLayer", "getGameKeyEventList_0", []), "add_1", [jr.call(l_game_key_event_factory, "getInstanceForKey_2", [this, jr.get_static("MidpCanvas", "LEFT")])])
                    Nil
                }
                }
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> {
                jr.call(jr.get_field(this, "rtsLogHelper"), "noRotation_1", [this])
                Nil
            }
            }
            jr.ret(jr.JBool(False))
            Nil
        }
        }
        }
        jr.JNull
    })
}

fn c1_m64__handledeltalx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_dx, l_dy] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
        let l_waypoint_behavior_base = jr.get_inherited(this, "UnitLayer", "waypointBehaviorBase")
        let l_next_unvisited_path_geographic_map_cell_position = jr.call(l_waypoint_behavior_base, "getNextUnvisitedPathGeographicMapCellPosition_0", [])
        case jr.truth(jr.gt(l_dx, jr.JInt(0))) {
            True -> {
            jr.set_field(this, "movementAngle", jr.get_field(jr.get_field(this, "angleFactory"), "LEFT"))
            jr.set_field(this, "steeringInsideGeographicMapCellPosition", l_next_unvisited_path_geographic_map_cell_position)
            Nil
        }
            False -> {
            jr.set_field(this, "movementAngle", jr.get_field(jr.get_field(this, "angleFactory"), "RIGHT"))
            jr.set_field(this, "steeringInsideGeographicMapCellPosition", l_next_unvisited_path_geographic_map_cell_position)
            Nil
        }
        }
        jr.call(jr.get_field(this, "rtsLogHelper"), "handle_2", [this, jr.get_field(this, "movementAngle")])
    jr.JNull
}

fn c1_m65__handledeltaly(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_dx, l_dy] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
        let l_waypoint_behavior_base = jr.get_inherited(this, "UnitLayer", "waypointBehaviorBase")
        let l_next_unvisited_path_geographic_map_cell_position = jr.call(l_waypoint_behavior_base, "getNextUnvisitedPathGeographicMapCellPosition_0", [])
        case jr.truth(jr.gt(l_dy, jr.JInt(0))) {
            True -> {
            jr.set_field(this, "movementAngle", jr.get_field(jr.get_field(this, "angleFactory"), "UP"))
            jr.set_field(this, "steeringInsideGeographicMapCellPosition", l_next_unvisited_path_geographic_map_cell_position)
            Nil
        }
            False -> {
            jr.set_field(this, "movementAngle", jr.get_field(jr.get_field(this, "angleFactory"), "DOWN"))
            jr.set_field(this, "steeringInsideGeographicMapCellPosition", l_next_unvisited_path_geographic_map_cell_position)
            Nil
        }
        }
        jr.call(jr.get_field(this, "rtsLogHelper"), "handle_2", [this, jr.get_field(this, "movementAngle")])
    jr.JNull
}

fn c1_m66__tracktodxytargetangle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_dx, l_dy, l_target_angle] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
    let l_target_angle = jr.as_i(l_target_angle)
        let l_list = jr.call(jr.call(this, "getUnitWaypointBehavior_0", []), "getSteeringVisitorList_0", [])
        case jr.truth(jr.gt(jr.call(l_list, "size_0", []), jr.JInt(0))) {
            True -> {
            {
                let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_list, "size_0", []), jr.JInt(1))))
                jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
                let l_steering_visitor = jr.call(l_list, "get_1", [jr.get(l_index)])
                let l_any_type = jr.call(l_steering_visitor, "visit_1", [this])
                case jr.truth(jr.eq(l_any_type, jr.JNull)) {
                    True -> {
                    jr.call(l_list, "removeAt_1", [jr.get(l_index)])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            jr.call(this, "fireOrMove_0", [])
            Nil
        }
            False -> case jr.truth(jr.not(jr.call(this, "turnTo_3", [l_dx, l_dy, l_target_angle]))) {
            True -> {
            jr.call(this, "fireOrMove_0", [])
            Nil
        }
            False -> Nil
        }
        }
    jr.JNull
}

fn c1_m68__fireormove(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_game_key_event_factory = jr.call_static("GameKeyEventFactory", "getInstance_0", [])
        case jr.truth(jr.call(jr.call(this, "getUnitWaypointBehavior_0", []), "needToMove_0", [])) {
            True -> {
            jr.call(jr.get_inherited(this, "UnitLayer", "rtsLayer2LogHelper"), "steeringUp_1", [this])
            case jr.truth(case jr.truth(jr.get_inherited(this, "UnitLayer", "showMoreCaptionStates")) { True -> jr.not(jr.call(jr.get_field(this, "captionAnimationHelper"), "isShowing_0", [])) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_field(this, "captionAnimationHelper"), "update_2", [jr.get_static("UnitLayer", "MOVE"), jr.get_field(jr.get_field(this, "basicColorFactory"), "GREEN")])
                Nil
            }
                False -> Nil
            }
            jr.call(jr.call_inherited(this, "UnitLayer", "getGameKeyEventList_0", []), "add_1", [jr.call(l_game_key_event_factory, "getInstanceForKey_2", [this, jr.get_static("MidpCanvas", "UP")])])
            Nil
        }
            False -> {
            jr.call(jr.get_field(this, "captionAnimationHelper"), "update_2", [jr.get_field(jr.call_static("CommonPhoneStrings", "getInstance_0", []), "FIRE"), jr.get_field(jr.get_field(this, "basicColorFactory"), "RED")])
            jr.call(jr.get_inherited(this, "UnitLayer", "rtsLayer2LogHelper"), "steeringFireOrStop_1", [this])
            jr.call(this, "allStop_0", [])
            jr.call(jr.call_inherited(this, "UnitLayer", "getGameKeyEventList_0", []), "add_1", [jr.call(l_game_key_event_factory, "getInstanceForKey_2", [this, jr.get_static("MidpCanvas", "KEY_NUM0")])])
            jr.call(jr.call_static("TrackingEventHandler", "getInstance_0", []), "fireEvent_1", [jr.call(this, "getTrackingEvent_0", [])])
            Nil
        }
        }
    jr.JNull
}

fn c1_m69__move(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.try_catch(fn() {
            let l_velocity_properties = jr.call(jr.call(this, "getVehicleProperties_0", []), "getVelocityProperties_0", [])
            let l_velocity_x_scaled = jr.as_j(jr.to_j(jr.call(jr.call(l_velocity_properties, "getVelocityXBasicDecimalP_0", []), "getScaled_0", [])))
            let l_velocity_y_scaled = jr.as_j(jr.to_j(jr.call(jr.call(l_velocity_properties, "getVelocityYBasicDecimalP_0", []), "getScaled_0", [])))
            jr.call(jr.call(this, "getUnitWaypointBehavior_0", []), "move_0", [])
            case jr.truth(case jr.truth(jr.ne(l_velocity_x_scaled, jr.JLong(0))) { True -> jr.JBool(True) False -> jr.ne(l_velocity_y_scaled, jr.JLong(0)) }) {
                True -> {
                jr.call(jr.call(this, "getUnitWaypointBehavior_0", []), "setMoving_1", [jr.JBool(True)])
                let l_geographic_map_composite_interface = jr.get_inherited(this, "UnitLayer", "allBinaryGameLayerManagerP")
                let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
                jr.call(jr.get_field(this, "layerPartialCellPositionsUtil"), "getAllDXY_5", [l_geographic_map_interface, this, jr.to_i(l_velocity_x_scaled), jr.to_i(l_velocity_y_scaled), jr.call_static("UnitLayer", "getPartialpositionlist_0", [])])
                let l_cell_position = jr.call(jr.call_static("DropCellPositionHistory", "getInstance_0", []), "getCellPositionWithDrop_1", [jr.call_static("UnitLayer", "getPartialpositionlist_0", [])])
                case jr.truth(jr.eq(l_cell_position, jr.get_field(jr.get_field(this, "cellPositionFactory"), "NONE"))) {
                    True -> {
                    let l_tiled_layer = jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", [])
                    let l_tiled_layer_util = jr.call_static("TiledLayerUtil", "getInstance_0", [])
                    let l_x = jr.cell(jr.as_i(jr.add(jr.get_inherited(this, "UnitLayer", "x"), jr.to_i(l_velocity_x_scaled))))
                    let l_y = jr.cell(jr.as_i(jr.add(jr.get_inherited(this, "UnitLayer", "y"), jr.to_i(l_velocity_y_scaled))))
                    jr.set(l_x, jr.as_i(jr.call(l_tiled_layer_util, "keepOnMapX_3", [l_tiled_layer, jr.get(l_x), jr.call_inherited(this, "UnitLayer", "getWidth_0", [])])))
                    jr.set(l_y, jr.as_i(jr.call(l_tiled_layer_util, "keepOnMapY_3", [l_tiled_layer, jr.get(l_y), jr.call_inherited(this, "UnitLayer", "getHeight_0", [])])))
                    jr.call_inherited(this, "UnitLayer", "setPosition_3", [jr.get(l_x), jr.get(l_y), jr.get_inherited(this, "UnitLayer", "z")])
                    Nil
                }
                    False -> {
                    let l_allbinary_layer = jr.call(jr.call_static("DropCellPositionHistory", "getInstance_0", []), "getLayerInterface_1", [l_cell_position])
                    jr.call(jr.call(this, "getUnitWaypointBehavior_0", []), "setMovingFromStopped_1", [jr.JBool(False)])
                    jr.call(jr.call(this, "getUnitWaypointBehavior_0", []), "addBuildingChase_2", [l_allbinary_layer, l_cell_position])
                    Nil
                }
                }
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.call(jr.call(this, "getUnitWaypointBehavior_0", []), "isMoving_0", [])) {
                True -> {
                jr.call(jr.call_static("TrackingEventHandler", "getInstance_0", []), "fireEvent_1", [jr.call(this, "getTrackingEvent_0", [])])
                Nil
            }
                False -> {
                jr.call(jr.call(this, "getUnitWaypointBehavior_0", []), "setMovingFromStopped_1", [jr.JBool(False)])
                Nil
            }
            }
            case jr.truth(case jr.truth(jr.call(jr.call(this, "getUnitWaypointBehavior_0", []), "isMovingFromStopped_0", [])) { True -> jr.call_inherited(this, "UnitLayer", "isVisible_0", []) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.call_static("SecondaryPlayerQueueFactory", "getInstance_0", []), "add_1", [jr.get_field(this, "moveSoundInterface")])
                Nil
            }
                False -> Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "UnitLayer", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "UnitLayer", "commonStrings"), "EXCEPTION"), this, jr.JStr("move"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m70__allstop(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_velocity_properties = jr.call(jr.call(this, "getVehicleProperties_0", []), "getVelocityProperties_0", [])
        jr.call(jr.call(l_velocity_properties, "getVelocityXBasicDecimalP_0", []), "setint_1", [jr.JInt(0)])
        jr.call(jr.call(l_velocity_properties, "getVelocityYBasicDecimalP_0", []), "setint_1", [jr.JInt(0)])
    jr.JNull
}

fn c1_m71__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        case jr.truth(jr.call_inherited(this, "UnitLayer", "isVisible_0", [])) {
            True -> {
            jr.call_super("AdvancedRTSGameLayer", this, "paint_1", [l_graphics])
            let l_view_position = jr.call_inherited(this, "UnitLayer", "getViewPosition_0", [])
            let l_view_x = jr.as_i(jr.call(l_view_position, "getX_0", []))
            let l_view_y = jr.as_i(jr.call(l_view_position, "getY_0", []))
            jr.call(jr.get_field(this, "decalAnimation"), "paintXY_3", [l_graphics, l_view_x, l_view_y])
            jr.call(jr.get_inherited(this, "UnitLayer", "rangeAnimation"), "paintXY_3", [l_graphics, l_view_x, l_view_y])
            jr.call(jr.get_inherited(this, "UnitLayer", "sensorRangeAnimation"), "paintXY_3", [l_graphics, l_view_x, l_view_y])
            jr.call(jr.get_field(this, "damageFloatersPaintableInterface"), "paint_1", [l_graphics])
            jr.call(jr.get_field(this, "healthBar"), "paint_1", [l_graphics])
            jr.call(jr.get_field(this, "captionAnimationHelper"), "paintXY_3", [l_graphics, l_view_x, l_view_y])
            jr.call(jr.get_field(this, "pathAnimation"), "paintXY_3", [l_graphics, l_view_x, l_view_y])
            jr.call(jr.get_field(this, "resourceAnimation"), "paintXY_3", [l_graphics, l_view_x, l_view_y])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m72__onbuildingevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event] = jargs
        let l_building_layer = jr.call(l_event, "getRtsLayer_0", [])
        jr.call(jr.call(this, "getUnitWaypointBehavior_0", []), "moveAwayFromBuilding_1", [l_building_layer])
    jr.JNull
}

fn c1_m73__getvehicleproperties(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "vehicleProperties")
}

fn c1_m74__damage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_damage, l_damage_type] = jargs
    let l_damage = jr.as_i(l_damage)
    let l_damage_type = jr.as_i(l_damage_type)
        jr.call_super("AdvancedRTSGameLayer", this, "damage_2", [l_damage, l_damage_type])
        jr.call(jr.get_field(this, "damageFloaters"), "add_1", [l_damage])
        case jr.truth(jr.gt(l_damage, jr.JInt(0))) {
            True -> {
            jr.call(jr.call_inherited(this, "UnitLayer", "getHealthInterface_0", []), "damage_1", [l_damage])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m75__getdamage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_damage_type] = jargs
    let l_damage_type = jr.as_i(l_damage_type)
    jr.as_i(jr.JInt(0))
}

fn c1_m76__setdestroyed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_destroyed] = jargs
        jr.call(jr.get_inherited(this, "UnitLayer", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "UnitLayer", "commonStrings"), "START"), this, jr.JStr("setDestroyed")])
        jr.call_super("AdvancedRTSGameLayer", this, "setDestroyed_1", [l_destroyed])
        case jr.truth(jr.call_inherited(this, "UnitLayer", "isDestroyed_0", [])) {
            True -> {
            jr.call(jr.call_static("WaypointEventHandlerFactory", "getInstance_1", [jr.aget(jr.call_inherited(this, "UnitLayer", "getGroupInterface_0", []), jr.JInt(0))]), "removeListener_1", [jr.call(this, "getUnitWaypointBehavior_0", [])])
            jr.call(jr.call_static("TrackingEventHandler", "getInstance_0", []), "removeListener_1", [this])
            jr.call(jr.call_static("BuildingEventHandler", "getInstance_0", []), "removeListener_1", [this])
            case jr.truth(jr.not(jr.call(jr.call_inherited(this, "UnitLayer", "getHealthInterface_0", []), "isAlive_0", []))) {
                True -> {
                let l_damage = jr.as_i(jr.call(jr.call_inherited(this, "UnitLayer", "getHealthInterface_0", []), "getMaxHealth_0", []))
                case jr.truth(jr.gt(l_damage, jr.JInt(10))) {
                    True -> {
                    jr.call(jr.call_static("SecondaryPlayerQueueFactory", "getInstance_0", []), "add_1", [jr.call_static("ExplosionBasicSound", "getInstance_0", [])])
                    case jr.truth(jr.lt(l_damage, jr.JInt(100))) {
                        True -> {
                        jr.call(jr.get_inherited(this, "UnitLayer", "shakeListener"), "onSmallShakeEvent_0", [])
                        jr.call(jr.get_inherited(this, "UnitLayer", "vibration"), "vibrate_3", [jr.get_inherited(this, "UnitLayer", "duration"), jr.JInt(0), jr.JInt(0)])
                        Nil
                    }
                        False -> case jr.truth(jr.lt(l_damage, jr.JInt(1000))) {
                        True -> {
                        jr.call(jr.get_inherited(this, "UnitLayer", "shakeListener"), "onMediumShakeEvent_0", [])
                        jr.call(jr.get_inherited(this, "UnitLayer", "vibration"), "vibrate_3", [jr.mul(jr.get_inherited(this, "UnitLayer", "duration"), jr.JInt(2)), jr.JInt(0), jr.JInt(0)])
                        Nil
                    }
                        False -> case jr.truth(jr.lt(l_damage, jr.JInt(3000))) {
                        True -> {
                        jr.call(jr.get_inherited(this, "UnitLayer", "shakeListener"), "onLargeShakeEvent_0", [])
                        jr.call(jr.get_inherited(this, "UnitLayer", "vibration"), "vibrate_3", [jr.mul(jr.get_inherited(this, "UnitLayer", "duration"), jr.JInt(4)), jr.JInt(0), jr.JInt(0)])
                        Nil
                    }
                        False -> Nil
                    }
                    }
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
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m77__getload(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "resourceLoad"))
}

fn c1_m78__clearresourceanimation(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "resourceAnimation", jr.call(jr.call_static("NullIndexedAnimationFactory", "getFactoryInstance_0", []), "getInstance_1", [jr.JInt(0)]))
    jr.JNull
}

fn c1_m79__setload(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_resource] = jargs
    let l_resource = jr.as_i(l_resource)
        case jr.truth(jr.gt(l_resource, jr.JInt(0))) {
            True -> {
            jr.set_field(this, "resourceAnimation", jr.get_field(this, "initResourceAnimation"))
            Nil
        }
            False -> {
            jr.call(this, "clearResourceAnimation_0", [])
            Nil
        }
        }
        jr.set_field(this, "resourceLoad", jr.as_i(l_resource))
    jr.JNull
}

fn c1_m80__addload(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_resource] = jargs
    let l_resource = jr.as_i(l_resource)
        jr.compound(fn() { jr.get_field(this, "resourceLoad") }, fn(jv) { jr.add(jv, l_resource) }, fn(jv) { jr.set_field(this, "resourceLoad", jv) })
    jr.JNull
}

fn c1_m82__handlecost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer] = jargs
        case jr.truth(jr.gt(jr.call(this, "getLoad_0", []), jr.JInt(0))) {
            True -> {
            jr.call(jr.get_field(this, "CAPITAL_EVENT"), "setValue_1", [jr.call(this, "getLoad_0", [])])
            jr.call(jr.call_static("CapitalEventHandlerFactory", "getInstance_1", [jr.aget(jr.call(l_owner_layer, "getGroupInterface_0", []), jr.JInt(0))]), "fireEvent_1", [jr.get_field(this, "CAPITAL_EVENT")])
            jr.call(this, "setLoad_1", [jr.JInt(0)])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m83__createhudpaintable(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_rts_layer_hud_paintable = jr.call_static("RTSLayerHudPaintable", "getInstance_0", [])
        jr.call(l_rts_layer_hud_paintable, "setBasicColorP_1", [jr.call(jr.get_inherited(this, "UnitLayer", "allBinaryGameLayerManagerP"), "getForegroundBasicColor_0", [])])
        jr.call(l_rts_layer_hud_paintable, "setRtsLayer_1", [this])
    l_rts_layer_hud_paintable
}

fn c1_m84__gethudpaintable(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_rts_layer_hud_paintable = jr.call_static("RTSLayerHudPaintable", "getInstance_0", [])
    l_rts_layer_hud_paintable
}

fn c1_m85__gettype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(1))
}

fn c1_m86__getstatictype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(1))
}

fn c1_m87__getunitwaypointbehavior(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call_inherited(this, "UnitLayer", "getWaypointBehavior_0", [])
}

fn c1_m88__gettrackingevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "trackingEvent")
}

fn c1_m89__getcaptionanimationhelper(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "captionAnimationHelper")
}

fn c1_m90__isselfupgradeable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(False)
}

fn c1_m91__getmaxresourceload(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_s(jr.get_field(this, "maxResourceLoad"))
}

fn c1_m92__getpartialpositionlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("UnitLayer", "partialPositionList")
}

fn c1_jinit30(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_remote_info, l_parent_layer, l_advanced_r_t_s_properties, l_group_interface, l_root_name, l_name, l_vehicle_properties, l_health_interface, l_max_resource_load, l_move_sound_interface, l_waypoint_layer_interface_factory_interface, l_animation_interface_factory_interface, l_empty_animation_interface_factory_interface, l_base_animation_interface_factory_interface, l_build_animation_interface_factory_interface, l_verticle_build_animation_interface_factory_interface, l_decal_animation_interface_factory_interface, l_resource_animation_interface_factory_interface, l_procedural_animation_interface_factory_interface, l_rectangle, l_direction, l_x, l_y, l_z, l_view_position] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_z = jr.as_i(l_z)
        jr.super_init("AdvancedRTSGameLayer", this, [l_remote_info, l_parent_layer, l_advanced_r_t_s_properties, l_group_interface, l_root_name, l_name, l_health_interface, jr.new("WaypointRTSFormInput", [l_group_interface, jr.JBool(True)]), l_animation_interface_factory_interface, l_empty_animation_interface_factory_interface, l_base_animation_interface_factory_interface, l_build_animation_interface_factory_interface, l_verticle_build_animation_interface_factory_interface, l_procedural_animation_interface_factory_interface, l_rectangle, l_x, l_y, l_view_position])
        c1_jfields(this)
        jr.call_inherited(this, "UnitLayer", "setCollidableInferface_1", [jr.new("CollidableUnitBehavior", [jr.JBool(True)])])
        jr.set_field(this, "waypointLayerInterfaceFactoryInterface", l_waypoint_layer_interface_factory_interface)
        jr.set_field(this, "maxResourceLoad", jr.as_s(jr.call(l_max_resource_load, "shortValue_0", [])))
        jr.set_field(this, "moveSoundInterface", l_move_sound_interface)
        case jr.truth(jr.call(jr.call_static("Features", "getInstance_0", []), "isFeature_1", [jr.get_field(jr.call_static("GameFeatureFactory", "getInstance_0", []), "DAMAGE_FLOATERS")])) {
            True -> {
            jr.set_field(this, "damageFloaters", jr.new("PtsDamageFloaters", [this]))
            jr.set_field(this, "damageFloatersPaintableInterface", jr.get_field(this, "damageFloaters"))
            Nil
        }
            False -> {
            jr.set_field(this, "damageFloatersPaintableInterface", jr.call_static("NullPaintable", "getInstance_0", []))
            jr.set_field(this, "damageFloaters", jr.new("DamageFloaters", []))
            Nil
        }
        }
        case jr.truth(jr.call(jr.call_static("Features", "getInstance_0", []), "isFeature_1", [jr.get_field(jr.call_static("GameFeatureFactory", "getInstance_0", []), "HEALTH_BARS")])) {
            True -> {
            jr.set_field(this, "healthBar", jr.new("HealthBar", [this, jr.call_inherited(this, "UnitLayer", "getHealthInterface_0", []), jr.new("HealthBarTwodAnimation", [this, jr.get_field(jr.call_static("BasicHudFactory", "getInstance_0", []), "BOTTOMLEFT")]), jr.JInt(-1)]))
            Nil
        }
            False -> {
            jr.set_field(this, "healthBar", jr.call_static("NullPaintable", "getInstance_0", []))
            Nil
        }
        }
        jr.set_field(this, "decalAnimation", jr.call(l_decal_animation_interface_factory_interface, "getInstance_1", [jr.JInt(0)]))
        jr.set_field(this, "initResourceAnimation", jr.call(l_resource_animation_interface_factory_interface, "getInstance_1", [jr.JInt(0)]))
        jr.call(jr.get_field(this, "initResourceAnimation"), "setFrameByDirection_1", [l_direction])
        jr.call(jr.get_field(this, "decalAnimation"), "setFrameByDirection_1", [l_direction])
        jr.set_field(this, "rotationAnimationInterfaceP", jr.get_inherited(this, "UnitLayer", "indexedButShouldBeRotationAnimationInterface"))
        jr.call(jr.get_field(this, "rotationAnimationInterfaceP"), "setFrameByDirection_1", [l_direction])
        jr.call_inherited(this, "UnitLayer", "setMaxLevel_1", [jr.JInt(12)])
        jr.set_field(this, "vehicleProperties", l_vehicle_properties)
        jr.set_field(this, "trackingEvent", jr.new("TrackingEvent", [this]))
        jr.set_field(this, "initPathAnimation", jr.new("PathAnimation", [this, jr.call_static("LinePathRelativeAnimation", "getInstance_0", [])]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "UnitLayer",
        "org.allbinary.game.layer.unit.UnitLayer",
        "AdvancedRTSGameLayer",
        ["BuildingEventListenerInterface", "TrackingEventListenerInterface"],
        False,
        [#("basicColorFactory", jr.JNull), #("groupCommonFactory", jr.JNull), #("layerPartialCellPositionsUtil", jr.JNull), #("layerDistanceUtil_UnitLayer", jr.JNull), #("angleFactory", jr.JNull), #("cellPositionFactory", jr.JNull), #("maxResourceLoad", jr.JShort(0)), #("vehicleProperties", jr.JNull), #("accelerationBasicDecimal", jr.JNull), #("decelerationBasicDecimal", jr.JNull), #("trackingEvent", jr.JNull), #("damageFloaters", jr.JNull), #("damageFloatersPaintableInterface", jr.JNull), #("healthBar", jr.JNull), #("moveSoundInterface", jr.JNull), #("initResourceAnimation", jr.JNull), #("resourceAnimation", jr.JNull), #("initPathAnimation", jr.JNull), #("pathAnimation", jr.JNull), #("captionAnimationHelper", jr.JNull), #("decalAnimation", jr.JNull), #("waypointLayerInterfaceFactoryInterface", jr.JNull), #("resourceLoad", jr.JInt(0)), #("weaponRange", jr.JInt(0)), #("rtsLogHelper", jr.JNull), #("rotationAnimationInterfaceP", jr.JNull), #("movementAngle", jr.JNull), #("steeringInsideGeographicMapCellPosition", jr.JNull), #("sensorGeographicMapCellPositionList", jr.JNull), #("CAPITAL_EVENT", jr.JNull)],
        [#("partialPositionList", jr.JNull), #("SENSOR_RANGE_MULTIPLIER", jr.as_i(jr.JInt(6))), #("MOVE", jr.JStr("Moving"))],
        [
            jr.Method("setAllBinaryGameLayerManager_1", ["AllBinaryGameLayerManager"], False, c1_m31__setallbinarygamelayermanager), 
            jr.Method("updateWaypointBehavior_1", ["BasicGeographicMap"], False, c1_m32__updatewaypointbehavior), 
            jr.Method("construct_1", ["RTSPlayerLayerInterface"], False, c1_m33__construct), 
            jr.Method("updateSensorGeographicMapCellPositionList_0", [], False, c1_m35__updatesensorgeographicmapcellpositionlist), 
            jr.Method("getSensorGeographicMapCellPositionList_0", [], False, c1_m36__getsensorgeographicmapcellpositionlist), 
            jr.Method("select_0", [], False, c1_m37__select), 
            jr.Method("deselect_0", [], False, c1_m38__deselect), 
            jr.Method("setSelected_1", ["boolean"], False, c1_m39__setselected), 
            jr.Method("setClosestGeographicMapCellHistory_1", ["BasicArrayList"], False, c1_m40__setclosestgeographicmapcellhistory), 
            jr.Method("init_2", ["GeographicMapCellHistory", "BasicArrayList"], False, c1_m41__init), 
            jr.Method("onMovement_1", ["TrackingEvent"], False, c1_m42__onmovement), 
            jr.Method("onMovementFound_1", ["TrackingEvent"], False, c1_m43__onmovementfound), 
            jr.Method("initRangeHack_0", [], False, c1_m45__initrangehack), 
            jr.Method("processBuiltTick_1", ["AllBinaryLayerManager"], False, c1_m46__processbuilttick), 
            jr.Method("teleportTo_1", ["GeographicMapCellPosition"], False, c1_m47__teleportto), 
            jr.Method("getCurrentGeographicMapCellPosition_0", [], False, c1_m48__getcurrentgeographicmapcellposition), 
            jr.Method("fire_2", ["AllBinaryLayerManager", "GameKeyEvent"], False, c1_m49__fire), 
            jr.Method("left_0", [], False, c1_m50__left), 
            jr.Method("right_0", [], False, c1_m51__right), 
            jr.Method("down_0", [], False, c1_m52__down), 
            jr.Method("up_0", [], False, c1_m53__up), 
            jr.Method("initInputProcessors_0", [], False, c1_m54__initinputprocessors), 
            jr.Method("processInput_1", ["AllBinaryLayerManager"], False, c1_m55__processinput), 
            jr.Method("accelerate_1", ["BasicDecimal"], False, c1_m56__accelerate), 
            jr.Method("fireAll_1", ["AllBinaryLayerManager"], False, c1_m57__fireall), 
            jr.Method("downgrade_0", [], False, c1_m58__downgrade), 
            jr.Method("upgrade_0", [], False, c1_m59__upgrade), 
            jr.Method("groundFriction_0", [], False, c1_m60__groundfriction), 
            jr.Method("trackTo_1", ["String"], False, c1_m61__trackto), 
            jr.Method("trackToDXY_2", ["int", "int"], False, c1_m62__tracktodxy), 
            jr.Method("turnTo_3", ["int", "int", "int"], False, c1_m63__turnto), 
            jr.Method("handleDeltalX_2", ["int", "int"], False, c1_m64__handledeltalx), 
            jr.Method("handleDeltalY_2", ["int", "int"], False, c1_m65__handledeltaly), 
            jr.Method("trackToDXYTargetAngle_3", ["int", "int", "int"], False, c1_m66__tracktodxytargetangle), 
            jr.Method("fireOrMove_0", [], False, c1_m68__fireormove), 
            jr.Method("move_0", [], False, c1_m69__move), 
            jr.Method("allStop_0", [], False, c1_m70__allstop), 
            jr.Method("paint_1", ["Graphics"], False, c1_m71__paint), 
            jr.Method("onBuildingEvent_1", ["RTSLayerEvent"], False, c1_m72__onbuildingevent), 
            jr.Method("getVehicleProperties_0", [], False, c1_m73__getvehicleproperties), 
            jr.Method("damage_2", ["int", "int"], False, c1_m74__damage), 
            jr.Method("getDamage_1", ["int"], False, c1_m75__getdamage), 
            jr.Method("setDestroyed_1", ["boolean"], False, c1_m76__setdestroyed), 
            jr.Method("getLoad_0", [], False, c1_m77__getload), 
            jr.Method("clearResourceAnimation_0", [], False, c1_m78__clearresourceanimation), 
            jr.Method("setLoad_1", ["int"], False, c1_m79__setload), 
            jr.Method("addLoad_1", ["int"], False, c1_m80__addload), 
            jr.Method("handleCost_1", ["PathFindingLayerInterface"], False, c1_m82__handlecost), 
            jr.Method("createHudPaintable_0", [], False, c1_m83__createhudpaintable), 
            jr.Method("getHudPaintable_0", [], False, c1_m84__gethudpaintable), 
            jr.Method("getType_0", [], False, c1_m85__gettype), 
            jr.Method("getStaticType_0", [], True, c1_m86__getstatictype), 
            jr.Method("getUnitWaypointBehavior_0", [], False, c1_m87__getunitwaypointbehavior), 
            jr.Method("getTrackingEvent_0", [], False, c1_m88__gettrackingevent), 
            jr.Method("getCaptionAnimationHelper_0", [], False, c1_m89__getcaptionanimationhelper), 
            jr.Method("isSelfUpgradeable_0", [], False, c1_m90__isselfupgradeable), 
            jr.Method("getMaxResourceLoad_0", [], False, c1_m91__getmaxresourceload), 
            jr.Method("getPartialpositionlist_0", [], True, c1_m92__getpartialpositionlist), 
            jr.Method("jinit_25", ["RemoteInfo", "PathFindingLayerInterface", "AdvancedRTSProperties", "GameGroupArr", "String", "String", "VehicleProperties", "Health", "Integer", "Sound", "LayerInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "ProceduralAnimationInterfaceFactoryInterface", "GameRectangle", "Direction", "int", "int", "int", "ViewPositionBase"], False, c1_jinit30)],
        c1_jfields,
        c1_jclinit,
    )
}

