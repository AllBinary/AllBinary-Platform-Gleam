// Generated Code Do Not Modify
// package org.allbinary.game.input.form
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class UnitRTSFormInput

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("UnitRTSFormInput", "DECAL_ID", jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.JInt(23)]))
    jr.JNull
}

fn c1_m5__setallbinarygamelayermanager(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager] = jargs
        jr.call_super("RTSFormInput", this, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
        let l_geographic_map_composite_interface = l_all_binary_game_layer_manager
        let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
        jr.call(jr.get_field(this, "noMoneyGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
        jr.call(jr.get_field(this, "newUnitGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
    jr.JNull
}

fn c1_m6__processgamespecific(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_item, l_item_index] = jargs
    let l_item_index = jr.as_i(l_item_index)
        jr.call_super("RTSFormInput", this, "process_1", [l_layer_manager])
        let l_associated_rts_layer2 = l_associated_rts_layer
        let l_geographic_map_cell_position_area = jr.get_field(l_associated_rts_layer2, "geographicMapCellPositionAreaBase")
        let l_geographic_map_cell_position = jr.call(l_geographic_map_cell_position_area, "getNextSurroundingGeographicMapCellPosition_0", [])
        jr.call(jr.call_inherited(this, "UnitRTSFormInput", "getHashtable_0", []), "put_2", [jr.get_static("Layer", "ID"), l_associated_rts_layer])
        jr.call(jr.call_inherited(this, "UnitRTSFormInput", "getHashtable_0", []), "put_2", [jr.get_static("UnitRTSFormInput", "DECAL_ID"), jr.call(l_rts_player_layer_interface, "getDecalBasicColor_0", [])])
        case jr.truth(jr.eq(jr.aget(jr.get_inherited(this, "UnitRTSFormInput", "newUnconstructedRTSLayerInterfaceArray"), l_item_index), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) {
            True -> {
            jr.aset(jr.get_inherited(this, "UnitRTSFormInput", "newUnconstructedRTSLayerInterfaceArray"), l_item_index, jr.call_inherited(this, "UnitRTSFormInput", "getInstance_3", [l_layer_manager, l_item, l_geographic_map_cell_position]))
            Nil
        }
            False -> {
            let l_selected_cell_point = jr.call(l_geographic_map_cell_position, "getPoint_0", [])
            let l_positioned_layer = jr.aget(jr.get_inherited(this, "UnitRTSFormInput", "newUnconstructedRTSLayerInterfaceArray"), l_item_index)
            jr.call(l_positioned_layer, "setPosition_3", [jr.call(l_selected_cell_point, "getX_0", []), jr.call(l_selected_cell_point, "getY_0", []), jr.call(l_positioned_layer, "getZP_0", [])])
            let l_geographic_map_composite_interface = jr.get_field(l_positioned_layer, "allBinaryGameLayerManagerP")
            let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
            jr.call(jr.get_field(l_positioned_layer, "geographicMapCellPositionAreaBase"), "update_1", [l_geographic_map_interface])
            Nil
        }
        }
        let l_cell_point = jr.call(l_geographic_map_cell_position, "getMidPoint_0", [])
        let l_rts_layer = jr.aget(jr.get_inherited(this, "UnitRTSFormInput", "newUnconstructedRTSLayerInterfaceArray"), l_item_index)
        jr.call(l_rts_layer, "setPosition_3", [jr.sub(jr.call(l_cell_point, "getX_0", []), jr.call(l_rts_layer, "getHalfWidth_0", [])), jr.sub(jr.call(l_cell_point, "getY_0", []), jr.call(l_rts_layer, "getHalfHeight_0", [])), jr.call(l_rts_layer, "getZP_0", [])])
        jr.call(this, "attemptBuild_5", [l_associated_rts_layer2, l_rts_player_layer_interface, l_layer_manager, l_rts_layer, l_item_index])
    jr.JNull
}

fn c1_m7__attemptbuild(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_layer_interface, l_item_index] = jargs
    let l_item_index = jr.as_i(l_item_index)
        let l_cost = jr.as_i(jr.call(l_layer_interface, "getCost_0", []))
        let l_capital = jr.call(l_rts_player_layer_interface, "getCapital_0", [])
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.JStr("Trying to Build: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_layer_interface, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" for: $")])
        jr.call(l_string_buffer, "appendint_1", [l_cost])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" with ")])
        jr.call(l_string_buffer, "appendint_1", [jr.call(l_capital, "getTotalMoney_0", [])])
        jr.call(jr.get_inherited(this, "UnitRTSFormInput", "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("attemptBuild")])
        case jr.truth(jr.le(l_cost, jr.call(l_capital, "getTotalMoney_0", []))) {
            True -> {
            jr.call(l_layer_interface, "construct_1", [l_rts_player_layer_interface])
            jr.aset(jr.get_inherited(this, "UnitRTSFormInput", "newUnconstructedRTSLayerInterfaceArray"), l_item_index, jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
            jr.call(l_rts_player_layer_interface, "add_1", [jr.call_static("BuildingSound", "getInstance_0", [])])
            jr.call(l_capital, "removeMoney_1", [l_cost])
            jr.call(jr.call_static("AssignWaypointsUtil", "getInstance_0", []), "set_2", [l_layer_interface, l_associated_rts_layer])
            jr.call(l_layer_manager, "appendAt_2", [l_layer_interface, jr.get_static("PlayersSingletonFactory", "total")])
            let l_advanced_r_t_s_player_layer_interface = l_rts_player_layer_interface
            let l_advanced_player_owned_r_t_s_layers = jr.call(l_advanced_r_t_s_player_layer_interface, "getAdvancedPlayerOwnedRTSLayers_0", [])
            jr.call(l_advanced_player_owned_r_t_s_layers, "addUnit_1", [l_layer_interface])
            case jr.truth(jr.not(jr.call(l_rts_player_layer_interface, "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
                True -> {
                jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "newUnitGameNotificationEvent")])
                Nil
            }
                False -> Nil
            }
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
            Nil
        }
        }
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_group_interface] = jargs
        jr.super_init("RTSFormInput", this, [l_group_interface])
        c1_jfields(this)
        let l_small_integer_singleton_factory = jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", [])
        let l_basic_color_factory = jr.call_static("BasicColorFactory", "getInstance_0", [])
        jr.set_field(this, "noMoneyGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "NO_MONEY"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "WHITE"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
        jr.set_field(this, "newUnitGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "NEW_UNIT"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "WHITE"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
        jr.call(jr.call_inherited(this, "UnitRTSFormInput", "getHashtable_0", []), "put_2", [jr.get_static("WorkWaypoint", "ID"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(50)])])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "UnitRTSFormInput",
        "org.allbinary.game.input.form.UnitRTSFormInput",
        "RTSFormInput",
        [],
        False,
        [#("noMoneyGameNotificationEvent", jr.JNull), #("newUnitGameNotificationEvent", jr.JNull)],
        [#("DECAL_ID", jr.JNull)],
        [
            jr.Method("setAllBinaryGameLayerManager_1", ["AllBinaryGameLayerManager"], False, c1_m5__setallbinarygamelayermanager), 
            jr.Method("processGameSpecific_5", ["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "ABCustomItem", "int"], False, c1_m6__processgamespecific), 
            jr.Method("attemptBuild_5", ["RTSLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "RTSLayer", "int"], False, c1_m7__attemptbuild), 
            jr.Method("jinit_1", ["GroupArr"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

