// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class AdvancedRTSGameLayer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "parentLayer", jr.get_static("NullPathFindingLayer", "NULL_PATH_FINDING_LAYER"))
    jr.set_field(this, "waypointBehaviorBase", jr.call_static("NullTickable", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__createsimulated(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_null_animation_interface_factory_interface = jr.call_static("NullAnimationFactory", "getFactoryInstance_0", [])
        let l_null_indexed_animation_interface_factory_interface = jr.call_static("NullIndexedAnimationFactory", "getFactoryInstance_0", [])
    jr.new("AdvancedRTSGameLayer", [jr.get_static("RemoteInfo", "REMOTE_INFO"), jr.get_static("NullPathFindingLayer", "NULL_PATH_FINDING_LAYER"), jr.call_static("AdvancedRTSProperties", "createPropertiesSimulated_0", []), jr.get_field(jr.call_static("GroupFactory", "getInstance_0", []), "NULL_GROUP_ARRAY"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), jr.get_static("Health", "NULL_HEALTH"), jr.call_static("NullRTSFormInputFactory", "getInstance_0", []), l_null_animation_interface_factory_interface, l_null_indexed_animation_interface_factory_interface, l_null_animation_interface_factory_interface, l_null_animation_interface_factory_interface, l_null_indexed_animation_interface_factory_interface, jr.call_static("NullIndexedAnimationFactory", "getFactoryInstance_0", []), jr.get_static("RectangleFactory", "SINGLETON"), jr.JInt(0), jr.JInt(0), jr.new("TileLayerPositionIntoViewPosition", [])])
}

fn c1_m8__updatewaypointbehavior(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface] = jargs
        jr.call_super("RTSLayer", this, "updateWaypointBehavior_1", [l_geographic_map_interface])
        jr.call(jr.call(jr.call(this, "getWaypointBehavior_0", []), "getWaypoint_0", []), "setAllBinaryGameLayerManager_1", [jr.get_inherited(this, "AdvancedRTSGameLayer", "allBinaryGameLayerManagerP")])
    jr.JNull
}

fn c1_m9__initvisibility(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_player_layer_interface] = jargs
        let l_advanced_r_t_s_player_layer_interface = l_rts_player_layer_interface
        case jr.truth(case jr.truth(jr.call(l_advanced_r_t_s_player_layer_interface, "isLocalPlayer_0", [])) { True -> jr.JBool(True) False -> jr.eq(jr.call(l_advanced_r_t_s_player_layer_interface, "getGameType_0", []), jr.get_field(jr.call_static("GameTypeFactory", "getInstance_0", []), "BOT")) }) {
            True -> {
            jr.call_inherited(this, "AdvancedRTSGameLayer", "setVisible_1", [jr.JBool(True)])
            Nil
        }
            False -> {
            jr.call_inherited(this, "AdvancedRTSGameLayer", "setVisible_1", [jr.JBool(False)])
            Nil
        }
        }
    jr.JNull
}

fn c1_m10__construct(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_player_layer_interface] = jargs
        jr.call_super("RTSLayer", this, "construct_1", [l_rts_player_layer_interface])
        jr.call(this, "initVisibility_1", [l_rts_player_layer_interface])
        jr.call(jr.call_static("BuildingEventHandler", "getInstance_0", []), "addListenerInterface_1", [jr.call(jr.call(this, "getWaypointBehavior_0", []), "getWaypoint_0", [])])
    jr.JNull
}

fn c1_m11__setdestroyed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_destroyed] = jargs
        jr.call_super("RTSLayer", this, "setDestroyed_1", [l_destroyed])
        case jr.truth(jr.call_inherited(this, "AdvancedRTSGameLayer", "isDestroyed_0", [])) {
            True -> {
            jr.call(jr.call_static("BuildingEventHandler", "getInstance_0", []), "removeListener_1", [jr.call(jr.call(this, "getWaypointBehavior_0", []), "getWaypoint_0", [])])
            jr.call(jr.call_static("BuildingEventHandler", "getInstance_0", []), "removeListener_1", [this])
            jr.call(jr.call_static("DestroyedEventHandler", "getInstance_0", []), "addListener_1", [this])
            jr.call(jr.call_static("RTSLayerUtil", "getInstance_0", []), "destroyAndClear_1", [jr.call(jr.call(this, "getWaypointBehavior_0", []), "getOwnedWaypointList_0", [])])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m12__getparentlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "parentLayer")
}

fn c1_m13__setparentlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_parent_layer] = jargs
        jr.set_field(this, "parentLayer", l_parent_layer)
    jr.JNull
}

fn c1_m14__getwaypointbehavior(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "waypointBehaviorBase")
}

fn c1_m15__setwaypointbehavior(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_unit_waypoint_helper] = jargs
        jr.set_field(this, "waypointBehaviorBase", l_unit_waypoint_helper)
    jr.JNull
}

fn c1_m16__getwaypointloghelper(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_inherited(this, "AdvancedRTSGameLayer", "waypointLogHelperP")
}

fn c1_m17__getwaypoint2loghelper(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_inherited(this, "AdvancedRTSGameLayer", "waypoint2LogHelperP")
}

fn c1_m18__getwaypointrunnableloghelper(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_inherited(this, "AdvancedRTSGameLayer", "waypointRunnableLogHelperP")
}

fn c1_m19__shouldaddwaypointfrombuilding(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.ne(jr.get_field(this, "parentLayer"), jr.get_static("NullPathFindingLayer", "NULL_PATH_FINDING_LAYER"))) {
            True -> {
            let l_parent_advanced_r_t_s_game_layer = jr.get_field(this, "parentLayer")
            case jr.truth(jr.ne(jr.call(l_parent_advanced_r_t_s_game_layer, "getType_0", []), jr.JInt(1))) {
                True -> {
                jr.ret(jr.JBool(True))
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

fn c1_m20__iswaypointlistemptyoronlytargets(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.ne(jr.call_inherited(this, "AdvancedRTSGameLayer", "getType_0", []), jr.JInt(1))) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m21__buildingchase(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_allbinary_layer, l_cell_position] = jargs
    jr.method(fn() {
            let l_geographic_map_cell_position = jr.call_inherited(this, "AdvancedRTSGameLayer", "getCurrentGeographicMapCellPosition_0", [])
            let l_building_direction = jr.call(jr.call_static("GeographicMapDirectionUtil", "getInstance_0", []), "getDirectionFromCellPositionToAdjacentCellPosition_2", [l_geographic_map_cell_position, l_cell_position])
            let l_angle_info = jr.call(jr.call_inherited(this, "AdvancedRTSGameLayer", "getRotationAnimationInterface_0", []), "getAngleInfoP_0", [])
            let l_angle = jr.as_i(jr.call(jr.call_static("FrameUtil", "getInstance_0", []), "adjustAngleToFrameAngle_1", [jr.add(jr.call(l_angle_info, "getAngle_0", []), jr.JInt(90))]))
            let l_game_key_event_factory = jr.call_static("GameKeyEventFactory", "getInstance_0", [])
            case jr.truth(jr.eq(l_building_direction, jr.get_field(jr.call_static("DirectionFactory", "getInstance_0", []), "UP"))) {
            True -> {
            jr.call(jr.get_inherited(this, "AdvancedRTSGameLayer", "rtsLayer2LogHelper"), "buildingAbove_1", [this])
            case jr.truth(case jr.truth(jr.gt(l_angle, jr.JInt(180))) { True -> jr.lt(l_angle, jr.JInt(360)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_inherited(this, "AdvancedRTSGameLayer", "rtsLayer2LogHelper"), "buildingChaseLeft_2", [this, l_angle])
                jr.call(jr.call_inherited(this, "AdvancedRTSGameLayer", "getGameKeyEventList_0", []), "add_1", [jr.call(l_game_key_event_factory, "getInstanceForKey_2", [this, jr.get_static("Canvas", "LEFT")])])
                case jr.truth(jr.le(l_angle, jr.JInt(190))) {
                    True -> {
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> {
                jr.call(jr.get_inherited(this, "AdvancedRTSGameLayer", "rtsLayer2LogHelper"), "buildingChaseRight_2", [this, l_angle])
                jr.call(jr.call_inherited(this, "AdvancedRTSGameLayer", "getGameKeyEventList_0", []), "add_1", [jr.call(l_game_key_event_factory, "getInstanceForKey_2", [this, jr.get_static("Canvas", "RIGHT")])])
                case jr.truth(jr.ge(l_angle, jr.JInt(170))) {
                    True -> {
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
            }
            Nil
        }
            False -> case jr.truth(jr.eq(l_building_direction, jr.get_field(jr.call_static("DirectionFactory", "getInstance_0", []), "DOWN"))) {
            True -> {
            jr.call(jr.get_inherited(this, "AdvancedRTSGameLayer", "rtsLayer2LogHelper"), "buildingDown_1", [this])
            case jr.truth(case jr.truth(jr.gt(l_angle, jr.JInt(180))) { True -> jr.lt(l_angle, jr.JInt(360)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_inherited(this, "AdvancedRTSGameLayer", "rtsLayer2LogHelper"), "buildingChaseLeft_2", [this, l_angle])
                jr.call(jr.call_inherited(this, "AdvancedRTSGameLayer", "getGameKeyEventList_0", []), "add_1", [jr.call(l_game_key_event_factory, "getInstanceForKey_2", [this, jr.get_static("Canvas", "RIGHT")])])
                case jr.truth(jr.gt(l_angle, jr.JInt(315))) {
                    True -> {
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> {
                jr.call(jr.get_inherited(this, "AdvancedRTSGameLayer", "rtsLayer2LogHelper"), "buildingChaseRight_2", [this, l_angle])
                jr.call(jr.call_inherited(this, "AdvancedRTSGameLayer", "getGameKeyEventList_0", []), "add_1", [jr.call(l_game_key_event_factory, "getInstanceForKey_2", [this, jr.get_static("Canvas", "LEFT")])])
                case jr.truth(jr.lt(l_angle, jr.JInt(45))) {
                    True -> {
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
            }
            Nil
        }
            False -> case jr.truth(jr.eq(l_building_direction, jr.get_field(jr.call_static("DirectionFactory", "getInstance_0", []), "LEFT"))) {
            True -> {
            jr.call(jr.get_inherited(this, "AdvancedRTSGameLayer", "rtsLayer2LogHelper"), "buildingLeft_0", [])
            case jr.truth(case jr.truth(jr.gt(l_angle, jr.JInt(90))) { True -> jr.lt(l_angle, jr.JInt(270)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_inherited(this, "AdvancedRTSGameLayer", "rtsLayer2LogHelper"), "buildingChaseDown_2", [this, l_angle])
                jr.call(jr.call_inherited(this, "AdvancedRTSGameLayer", "getGameKeyEventList_0", []), "add_1", [jr.call(l_game_key_event_factory, "getInstanceForKey_2", [this, jr.get_static("Canvas", "LEFT")])])
                case jr.truth(jr.lt(l_angle, jr.JInt(135))) {
                    True -> {
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> {
                jr.call(jr.get_inherited(this, "AdvancedRTSGameLayer", "rtsLayer2LogHelper"), "buildingChaseUp_2", [this, l_angle])
                jr.call(jr.call_inherited(this, "AdvancedRTSGameLayer", "getGameKeyEventList_0", []), "add_1", [jr.call(l_game_key_event_factory, "getInstanceForKey_2", [this, jr.get_static("Canvas", "RIGHT")])])
                case jr.truth(jr.gt(l_angle, jr.JInt(45))) {
                    True -> {
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
            }
            Nil
        }
            False -> case jr.truth(jr.eq(l_building_direction, jr.get_field(jr.call_static("DirectionFactory", "getInstance_0", []), "RIGHT"))) {
            True -> {
            jr.call(jr.get_inherited(this, "AdvancedRTSGameLayer", "rtsLayer2LogHelper"), "buildingRight_0", [])
            case jr.truth(case jr.truth(jr.gt(l_angle, jr.JInt(90))) { True -> jr.lt(l_angle, jr.JInt(270)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_inherited(this, "AdvancedRTSGameLayer", "rtsLayer2LogHelper"), "buildingChaseDown_2", [this, l_angle])
                jr.call(jr.call_inherited(this, "AdvancedRTSGameLayer", "getGameKeyEventList_0", []), "add_1", [jr.call(l_game_key_event_factory, "getInstanceForKey_2", [this, jr.get_static("Canvas", "RIGHT")])])
                case jr.truth(jr.gt(l_angle, jr.JInt(225))) {
                    True -> {
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> {
                jr.call(jr.get_inherited(this, "AdvancedRTSGameLayer", "rtsLayer2LogHelper"), "buildingChaseUp_2", [this, l_angle])
                jr.call(jr.call_inherited(this, "AdvancedRTSGameLayer", "getGameKeyEventList_0", []), "add_1", [jr.call(l_game_key_event_factory, "getInstanceForKey_2", [this, jr.get_static("Canvas", "LEFT")])])
                case jr.truth(case jr.truth(jr.lt(l_angle, jr.JInt(315))) { True -> jr.gt(l_angle, jr.JInt(180)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
            }
            Nil
        }
            False -> {
            jr.ret(jr.JBool(True))
            Nil
        }
        }
        }
        }
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m22__getsurroundinggeographicmapcellpositionlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_geographic_map_composite_interface = jr.get_inherited(this, "AdvancedRTSGameLayer", "allBinaryGameLayerManagerP")
        let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
        jr.call(jr.get_inherited(this, "AdvancedRTSGameLayer", "geographicMapCellPositionAreaBase"), "update_1", [l_geographic_map_interface])
    jr.call(jr.get_inherited(this, "AdvancedRTSGameLayer", "geographicMapCellPositionAreaBase"), "getSurroundingGeographicMapCellPositionList_0", [])
}

fn c1_m23__setselected(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_selected] = jargs
        jr.call_super("RTSLayer", this, "setSelected_1", [l_selected])
        case jr.truth(jr.get_inherited(this, "AdvancedRTSGameLayer", "debug")) {
            True -> {
            case jr.truth(l_selected) {
                True -> {
                jr.set_inherited(this, "AdvancedRTSGameLayer", "waypointLogHelperP", jr.call_static("WaypointSelectedLogHelper", "getInstance_0", []))
                jr.set_inherited(this, "AdvancedRTSGameLayer", "waypoint2LogHelperP", jr.call_static("Waypoint2SelectedLogHelper", "getInstance_0", []))
                jr.set_inherited(this, "AdvancedRTSGameLayer", "waypointRunnableLogHelperP", jr.call_static("WaypointRunnableSelectedLogHelper", "getInstance_0", []))
                Nil
            }
                False -> {
                jr.set_inherited(this, "AdvancedRTSGameLayer", "waypointLogHelperP", jr.call_static("WaypointLogHelper", "getInstance_0", []))
                jr.set_inherited(this, "AdvancedRTSGameLayer", "waypoint2LogHelperP", jr.call_static("Waypoint2LogHelper", "getInstance_0", []))
                jr.set_inherited(this, "AdvancedRTSGameLayer", "waypointRunnableLogHelperP", jr.call_static("WaypointRunnableLogHelper", "getInstance_0", []))
                Nil
            }
            }
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m24__ondestroyed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_destroyed_event] = jargs
        jr.try_catch(fn() {
            let l_layer_interface = jr.call(l_destroyed_event, "getLayerInterface_0", [])
            case jr.truth(jr.eq(l_layer_interface, this)) {
                True -> {
                jr.call(jr.call_static("DestroyedEventHandler", "getInstance_0", []), "removeListener_1", [this])
                let l_waypoint = jr.call(jr.call(this, "getWaypointBehavior_0", []), "getWaypoint_0", [])
                jr.call(l_waypoint, "reset_0", [])
                Nil
            }
                False -> Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "AdvancedRTSGameLayer", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "AdvancedRTSGameLayer", "commonStrings"), "EXCEPTION"), this, jr.JStr("onDestroyed"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_remote_info, l_parent_layer, l_advanced_r_t_s_properties, l_group_interface, l_root_name, l_name, l_health_interface, l_rts_form_input, l_animation_interface_factory_interface, l_empty_animation_interface_factory_interface, l_base_animation_interface_factory_interface, l_build_animation_interface_factory_interface, l_verticle_build_animation_interface_factory_interface, l_procedural_animation_interface_factory_interface, l_rectangle, l_x, l_y, l_view_position] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.super_init("RTSLayer", this, [l_remote_info, l_group_interface, l_root_name, l_name, l_health_interface, l_rts_form_input, l_animation_interface_factory_interface, l_empty_animation_interface_factory_interface, l_base_animation_interface_factory_interface, l_build_animation_interface_factory_interface, l_verticle_build_animation_interface_factory_interface, l_procedural_animation_interface_factory_interface, l_rectangle, l_x, l_y, l_view_position])
        c1_jfields(this)
        jr.call_inherited(this, "AdvancedRTSGameLayer", "setVisible_1", [jr.JBool(False)])
        jr.call(this, "setWaypointBehavior_1", [jr.new("WaypointBehaviorBase", [])])
        jr.set_field(this, "shakeListener", jr.get_field(l_advanced_r_t_s_properties, "shakeListener"))
        jr.set_field(this, "vibration", jr.get_field(l_advanced_r_t_s_properties, "vibration"))
        jr.set_field(this, "duration", jr.as_i(jr.get_field(l_advanced_r_t_s_properties, "duration")))
        jr.call(this, "setParentLayer_1", [l_parent_layer])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "AdvancedRTSGameLayer",
        "org.allbinary.game.layer.AdvancedRTSGameLayer",
        "RTSLayer",
        ["DestroyedEventListenerInterface"],
        False,
        [#("shakeListener", jr.JNull), #("vibration", jr.JNull), #("duration", jr.JInt(0)), #("parentLayer", jr.JNull), #("waypointBehaviorBase", jr.JNull)],
        [],
        [
            jr.Method("createSimulated_0", [], True, c1_m1__createsimulated), 
            jr.Method("updateWaypointBehavior_1", ["BasicGeographicMap"], False, c1_m8__updatewaypointbehavior), 
            jr.Method("initVisibility_1", ["RTSPlayerLayerInterface"], False, c1_m9__initvisibility), 
            jr.Method("construct_1", ["RTSPlayerLayerInterface"], False, c1_m10__construct), 
            jr.Method("setDestroyed_1", ["boolean"], False, c1_m11__setdestroyed), 
            jr.Method("getParentLayer_0", [], False, c1_m12__getparentlayer), 
            jr.Method("setParentLayer_1", ["PathFindingLayerInterface"], False, c1_m13__setparentlayer), 
            jr.Method("getWaypointBehavior_0", [], False, c1_m14__getwaypointbehavior), 
            jr.Method("setWaypointBehavior_1", ["WaypointBehaviorBase"], False, c1_m15__setwaypointbehavior), 
            jr.Method("getWaypointLogHelper_0", [], False, c1_m16__getwaypointloghelper), 
            jr.Method("getWaypoint2LogHelper_0", [], False, c1_m17__getwaypoint2loghelper), 
            jr.Method("getWaypointRunnableLogHelper_0", [], False, c1_m18__getwaypointrunnableloghelper), 
            jr.Method("shouldAddWaypointFromBuilding_0", [], False, c1_m19__shouldaddwaypointfrombuilding), 
            jr.Method("isWaypointListEmptyOrOnlyTargets_0", [], False, c1_m20__iswaypointlistemptyoronlytargets), 
            jr.Method("buildingChase_2", ["AllBinaryLayer", "GeographicMapCellPosition"], False, c1_m21__buildingchase), 
            jr.Method("getSurroundingGeographicMapCellPositionList_0", [], False, c1_m22__getsurroundinggeographicmapcellpositionlist), 
            jr.Method("setSelected_1", ["boolean"], False, c1_m23__setselected), 
            jr.Method("onDestroyed_1", ["DestroyedEvent"], False, c1_m24__ondestroyed), 
            jr.Method("jinit_18", ["RemoteInfo", "PathFindingLayerInterface", "AdvancedRTSProperties", "GroupArr", "String", "String", "Health", "RTSFormInput", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "ProceduralAnimationInterfaceFactoryInterface", "Rectangle", "int", "int", "ViewPositionBase"], False, c1_jinit7)],
        c1_jfields,
        c1_jclinit,
    )
}

