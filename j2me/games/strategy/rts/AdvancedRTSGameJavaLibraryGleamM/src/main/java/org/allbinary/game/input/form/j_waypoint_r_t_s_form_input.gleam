// Generated Code Do Not Modify
// package org.allbinary.game.input.form
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class WaypointRTSFormInput

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "WAYPOINT_EVENT", jr.new("RTSLayerEvent", [jr.get_static("NullRTSLayer", "NULL_RTS_LAYER")]))
    jr.set_field(this, "stickyAssociatedRtsLayer", jr.get_static("NullPathFindingLayer", "NULL_PATH_FINDING_LAYER"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m11__setallbinarygamelayermanager(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager] = jargs
        jr.call_super("RTSFormInput", this, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
        let l_geographic_map_composite_interface = l_all_binary_game_layer_manager
        let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
        jr.call(jr.get_field(this, "dragToSpotGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
        jr.call(jr.get_field(this, "spotTakenGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
        jr.call(jr.get_field(this, "buildingCollisionGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
        jr.call(jr.get_field(this, "roadCollisionGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
        jr.call(jr.get_field(this, "newWaypointGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
        jr.call(jr.get_field(this, "noMoneyGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
    jr.JNull
}

fn c1_m12__processatpoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_point] = jargs
        jr.call_super("RTSFormInput", this, "process_1", [l_layer_manager])
        case jr.truth(case jr.truth(jr.call_inherited(this, "WaypointRTSFormInput", "isStickyItemSelected_0", [])) { True -> jr.JBool(True) False -> jr.eq(l_associated_rts_layer, jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", [])) }) {
            True -> {
            case jr.truth(case jr.truth(jr.call_inherited(this, "WaypointRTSFormInput", "isStickyItemSelected_0", [])) { True -> jr.eq(l_associated_rts_layer, jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", [])) False -> jr.JBool(False) }) {
                True -> {
                let l_geographic_map_composite_interface = l_layer_manager
                let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
                let l_all_binary_tiled_layer = jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", [])
                let l_x = jr.as_i(jr.add(jr.call(l_point, "getX_0", []), jr.call(l_all_binary_tiled_layer, "getXP_0", [])))
                let l_y = jr.as_i(jr.add(jr.call(l_point, "getY_0", []), jr.call(l_all_binary_tiled_layer, "getYP_0", [])))
                let l_geographic_map_cell_position = jr.call(l_geographic_map_interface, "getCellPositionAtXY_2", [l_x, l_y])
                jr.call(this, "processCellPosition_3", [l_rts_player_layer_interface, l_layer_manager, l_geographic_map_cell_position])
                Nil
            }
                False -> {
                case jr.truth(jr.not(jr.call(l_rts_player_layer_interface, "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
                    True -> {
                    jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "dragToSpotGameNotificationEvent")])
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
            case jr.truth(jr.not(jr.call(l_rts_player_layer_interface, "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
                True -> {
                jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "spotTakenGameNotificationEvent")])
                Nil
            }
                False -> Nil
            }
            Nil
        }
        }
    jr.JNull
}

fn c1_m13__processcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_player_layer_interface, l_layer_manager, l_geographic_map_cell_position] = jargs
        let l_item_index = jr.as_i(jr.call_inherited(this, "WaypointRTSFormInput", "getSelectedStickyItemIndex_0", []))
        case jr.truth(jr.eq(jr.aget(jr.get_inherited(this, "WaypointRTSFormInput", "newUnconstructedRTSLayerInterfaceArray"), l_item_index), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) {
            True -> {
            jr.aset(jr.get_inherited(this, "WaypointRTSFormInput", "newUnconstructedRTSLayerInterfaceArray"), l_item_index, jr.call_inherited(this, "WaypointRTSFormInput", "getInstance_3", [l_layer_manager, jr.call_inherited(this, "WaypointRTSFormInput", "getSelectedStickyItem_0", []), l_geographic_map_cell_position]))
            Nil
        }
            False -> {
            let l_cell_point = jr.call(l_geographic_map_cell_position, "getPoint_0", [])
            let l_rts_layer = jr.aget(jr.get_inherited(this, "WaypointRTSFormInput", "newUnconstructedRTSLayerInterfaceArray"), l_item_index)
            jr.call(l_rts_layer, "setPosition_3", [jr.call(l_cell_point, "getX_0", []), jr.call(l_cell_point, "getY_0", []), jr.call(l_rts_layer, "getZP_0", [])])
            let l_geographic_map_composite_interface = jr.get_field(l_rts_layer, "allBinaryGameLayerManagerP")
            let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
            jr.call(jr.get_field(l_rts_layer, "geographicMapCellPositionAreaBase"), "update_1", [l_geographic_map_interface])
            Nil
        }
        }
        jr.call(this, "attemptBuild_4", [l_rts_player_layer_interface, l_layer_manager, jr.aget(jr.get_inherited(this, "WaypointRTSFormInput", "newUnconstructedRTSLayerInterfaceArray"), l_item_index), l_item_index])
    jr.JNull
}

fn c1_m14__processstickygamespecific(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_item, l_index] = jargs
    let l_index = jr.as_i(l_index)
        jr.call(jr.get_inherited(this, "WaypointRTSFormInput", "logUtil"), "putF_3", [jr.concat(jr.JStr("Set Sticking Item: "), l_item), this, jr.JStr("processSticky")])
        jr.call_inherited(this, "WaypointRTSFormInput", "setSelectedStickyItem_1", [l_item])
        jr.call_inherited(this, "WaypointRTSFormInput", "setSelectedStickyItemIndex_1", [l_index])
        jr.call_inherited(this, "WaypointRTSFormInput", "setStickyItemSelected_1", [jr.JBool(True)])
        jr.set_field(this, "stickyAssociatedRtsLayer", l_associated_rts_layer)
        jr.call(jr.call_inherited(this, "WaypointRTSFormInput", "getHashtable_0", []), "put_2", [jr.get_static("Layer", "ID"), l_associated_rts_layer])
    jr.JNull
}

fn c1_m15__attemptbuild(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_player_layer_interface, l_layer_manager, l_layer_interface, l_item_index] = jargs
    let l_item_index = jr.as_i(l_item_index)
    jr.method(fn() {
            jr.call(jr.get_inherited(this, "WaypointRTSFormInput", "logUtil"), "putF_3", [jr.concat(jr.JStr("Layer: "), l_layer_interface), this, jr.JStr("attemptBuild")])
            case jr.truth(jr.eq(l_layer_interface, jr.JNull)) {
            True -> {
            jr.call(jr.get_inherited(this, "WaypointRTSFormInput", "logUtil"), "put_4", [jr.JStr("Layer was null"), this, jr.JStr("attemptBuild"), jr.new("Exception", [])])
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_geographic_map_cell_position_area = jr.get_field(l_layer_interface, "geographicMapCellPositionAreaBase")
            let l_list = jr.call(l_geographic_map_cell_position_area, "getOccupyingGeographicMapCellPositionList_0", [])
            case jr.truth(case jr.truth(jr.call(jr.call_static("DropCellPositionHistory", "getInstance_0", []), "anyCellPositionWithDrop_1", [l_list])) { True -> jr.JBool(True) False -> jr.call(jr.call_static("WaypointCellPositionHistory", "getInstance_0", []), "anyCellPositionWithDrop_1", [l_list]) }) {
            True -> {
            jr.call(l_rts_player_layer_interface, "add_1", [jr.call_static("ErrorSound", "getInstance_0", [])])
            case jr.truth(jr.not(jr.call(l_rts_player_layer_interface, "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
                True -> {
                jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "buildingCollisionGameNotificationEvent")])
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_geographic_map_composite_interface = l_layer_manager
            let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
            let l_race_track_geographic_map_cell_type_factory = jr.call(l_geographic_map_interface, "getGeographicMapCellTypeFactory_0", [])
            let l_geographic_map_cell_type = jr.cell(jr.JNull)
            {
            let l_index = jr.cell(jr.as_i(jr.call(l_list, "size_0", [])))
            jr.for_simple(fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.set(l_geographic_map_cell_type, jr.call(l_geographic_map_interface, "getCellTypeAt_1", [jr.call(l_list, "get_1", [jr.get(l_index)])]))
            case jr.truth(jr.call(l_race_track_geographic_map_cell_type_factory, "isPath_1", [jr.get(l_geographic_map_cell_type)])) {
                True -> {
                jr.call(l_rts_player_layer_interface, "add_1", [jr.call_static("ErrorSound", "getInstance_0", [])])
                case jr.truth(jr.not(jr.call(l_rts_player_layer_interface, "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
                    True -> {
                    jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "roadCollisionGameNotificationEvent")])
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            let l_cost = jr.as_i(jr.call(l_layer_interface, "getCost_0", []))
            let l_capital = jr.call(l_rts_player_layer_interface, "getCapital_0", [])
            let l_string_buffer = jr.new("StringMaker", [])
            jr.call(l_string_buffer, "append_1", [jr.JStr("Trying to Build: ")])
            jr.call(l_string_buffer, "append_1", [jr.call(l_layer_interface, "getName_0", [])])
            jr.call(l_string_buffer, "append_1", [jr.JStr(" for: $")])
            jr.call(l_string_buffer, "appendint_1", [l_cost])
            jr.call(l_string_buffer, "append_1", [jr.JStr(" with ")])
            jr.call(l_string_buffer, "appendint_1", [jr.call(l_capital, "getTotalMoney_0", [])])
            jr.call(jr.get_inherited(this, "WaypointRTSFormInput", "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("attemptBuild")])
            case jr.truth(jr.le(l_cost, jr.call(l_capital, "getTotalMoney_0", []))) {
            True -> {
            jr.call(l_layer_interface, "construct_1", [l_rts_player_layer_interface])
            jr.aset(jr.get_inherited(this, "WaypointRTSFormInput", "newUnconstructedRTSLayerInterfaceArray"), l_item_index, jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
            jr.call(l_capital, "removeMoney_1", [l_cost])
            jr.call(jr.call_static("WaypointCellPositionHistory", "getInstance_0", []), "addList_2", [l_list, l_layer_interface])
            let l_geographic_map_cell_position = jr.call(l_geographic_map_interface, "getCellPositionAtXY_2", [jr.call(l_layer_interface, "getXP_0", []), jr.call(l_layer_interface, "getYP_0", [])])
            let l_waypoint_layer = l_layer_interface
            jr.call(this, "addWayPoint_1", [l_waypoint_layer])
            let l_rts_player_game_input = jr.call(l_rts_player_layer_interface, "getPlayerGameInput_0", [])
            jr.call(l_rts_player_game_input, "setSelectedRTSLayer_2", [l_layer_interface, l_geographic_map_cell_position])
            let l_advanced_r_t_s_player_layer_interface = l_rts_player_layer_interface
            jr.call(jr.call(l_advanced_r_t_s_player_layer_interface, "getAdvancedPlayerOwnedRTSLayers_0", []), "addWaypoint_1", [l_layer_interface])
            jr.call(l_layer_manager, "append_1", [l_layer_interface])
            let l_waypoint_avanced_r_t_s_game_layer = l_waypoint_layer
            jr.call(l_rts_player_layer_interface, "add_1", [jr.call(jr.call(jr.call(l_waypoint_avanced_r_t_s_game_layer, "getWaypointBehavior_0", []), "getWaypoint_0", []), "getSound_0", [])])
            case jr.truth(jr.not(jr.call(l_rts_player_layer_interface, "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
                True -> {
                jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "newWaypointGameNotificationEvent")])
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            jr.call(l_rts_player_layer_interface, "add_1", [jr.call_static("ErrorSound", "getInstance_0", [])])
            case jr.truth(jr.not(jr.call(l_rts_player_layer_interface, "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
                True -> {
                jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "noMoneyGameNotificationEvent")])
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.JBool(False))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m16__addwaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_interface] = jargs
        let l_sticky_associated_advanded_rts_layer = jr.get_field(this, "stickyAssociatedRtsLayer")
        let l_list = jr.call(jr.call(l_sticky_associated_advanded_rts_layer, "getWaypointBehavior_0", []), "getOwnedWaypointList_0", [])
        jr.call(jr.call_static("RTSLayerUtil", "getInstance_0", []), "destroyAndClear_1", [l_list])
        jr.call(l_list, "add_1", [l_layer_interface])
        case jr.truth(jr.get_field(this, "isPrimaryWaypointCreator")) {
            True -> {
            jr.call(jr.call_static("PrimaryWaypointHelper", "getInstance_0", []), "setWaypointLayer_1", [l_layer_interface])
            Nil
        }
            False -> Nil
        }
        jr.call(jr.get_field(this, "WAYPOINT_EVENT"), "setRtsLayer_1", [l_layer_interface])
        jr.call(jr.call_static("WaypointEventHandlerFactory", "getInstance_1", [jr.aget(jr.call(l_layer_interface, "getGroupInterface_0", []), jr.JInt(0))]), "fireEvent_1", [jr.get_field(this, "WAYPOINT_EVENT")])
    jr.JNull
}

fn c1_jinit10(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_group_interface, l_is_primary_waypoint_creator] = jargs
        jr.super_init("RTSFormInput", this, [l_group_interface])
        c1_jfields(this)
        jr.set_field(this, "isPrimaryWaypointCreator", l_is_primary_waypoint_creator)
        let l_small_integer_singleton_factory = jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", [])
        let l_basic_color_factory = jr.call_static("BasicColorFactory", "getInstance_0", [])
        jr.set_field(this, "dragToSpotGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "DRAG_TO_SPOT"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "WHITE"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
        jr.set_field(this, "spotTakenGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "SPOT_TAKEN"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "WHITE"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
        jr.set_field(this, "buildingCollisionGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "BUILDING_COLLISION"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "WHITE"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
        jr.set_field(this, "roadCollisionGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "ROAD_COLLISION"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "WHITE"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
        jr.set_field(this, "newWaypointGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "NEW_WAYPOINT"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "WHITE"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
        jr.set_field(this, "noMoneyGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "NO_MONEY"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "WHITE"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "WaypointRTSFormInput",
        "org.allbinary.game.input.form.WaypointRTSFormInput",
        "RTSFormInput",
        [],
        False,
        [#("WAYPOINT_EVENT", jr.JNull), #("dragToSpotGameNotificationEvent", jr.JNull), #("spotTakenGameNotificationEvent", jr.JNull), #("buildingCollisionGameNotificationEvent", jr.JNull), #("roadCollisionGameNotificationEvent", jr.JNull), #("newWaypointGameNotificationEvent", jr.JNull), #("noMoneyGameNotificationEvent", jr.JNull), #("isPrimaryWaypointCreator", jr.JBool(False)), #("stickyAssociatedRtsLayer", jr.JNull)],
        [],
        [
            jr.Method("setAllBinaryGameLayerManager_1", ["AllBinaryGameLayerManager"], False, c1_m11__setallbinarygamelayermanager), 
            jr.Method("processAtPoint_4", ["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "GPoint"], False, c1_m12__processatpoint), 
            jr.Method("processCellPosition_3", ["RTSPlayerLayerInterface", "AllBinaryLayerManager", "GeographicMapCellPosition"], False, c1_m13__processcellposition), 
            jr.Method("processStickyGameSpecific_5", ["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "ABCustomItem", "int"], False, c1_m14__processstickygamespecific), 
            jr.Method("attemptBuild_4", ["RTSPlayerLayerInterface", "AllBinaryLayerManager", "RTSLayer", "int"], False, c1_m15__attemptbuild), 
            jr.Method("addWayPoint_1", ["WaypointLayer"], False, c1_m16__addwaypoint), 
            jr.Method("jinit_2", ["GameGroupArr", "boolean"], False, c1_jinit10)],
        c1_jfields,
        c1_jclinit,
    )
}

