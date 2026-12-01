// Generated Code Do Not Modify
// package org.allbinary.game.input.form
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BuildingAdvancedRTSFormInput

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "BUILD_BUILDING_RTS_LAYER_EVENT", jr.new("RTSLayerEvent", [jr.get_static("NullPathFindingLayer", "NULL_PATH_FINDING_LAYER")]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__setallbinarygamelayermanager(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager] = jargs
        jr.call_super("BuildingRTSFormInput", this, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
        let l_geographic_map_composite_interface = l_all_binary_game_layer_manager
        let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
        jr.call(jr.get_field(this, "atLeastOneHouseGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
    jr.JNull
}

fn c1_m4__ispositionblocked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.call(jr.call_static("DropCellPositionHistory", "getInstance_0", []), "isCellPositionWithDrop_1", [jr.call_inherited(this, "BuildingAdvancedRTSFormInput", "getSelectedGeographicCellPosition_0", [])])) { True -> jr.JBool(True) False -> jr.call(jr.call_static("WaypointCellPositionHistory", "getInstance_0", []), "isCellPositionWithDrop_1", [jr.call_inherited(this, "BuildingAdvancedRTSFormInput", "getSelectedGeographicCellPosition_0", [])]) }) {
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

fn c1_m5__isbuildattemptvalid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_player_layer_interface, l_layer_interface] = jargs
    jr.method(fn() {
            let l_advanced_r_t_s_player_layer_interface = l_rts_player_layer_interface
            let l_advanced_player_owned_r_t_s_layers = jr.call(l_advanced_r_t_s_player_layer_interface, "getAdvancedPlayerOwnedRTSLayers_0", [])
            let l_total_houses = jr.as_i(jr.call(jr.call(l_advanced_player_owned_r_t_s_layers, "getHouseList_0", []), "size_0", []))
            case jr.truth(case jr.truth(jr.lt(l_total_houses, jr.JInt(1))) { True -> jr.lt(jr.call(jr.call(l_layer_interface, "getName_0", []), "indexOf_1", [jr.JStr(" House")]), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_rts_player_layer_interface, "add_1", [jr.call_static("ErrorSound", "getInstance_0", [])])
            case jr.truth(jr.not(jr.call(l_rts_player_layer_interface, "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
                True -> {
                jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "atLeastOneHouseGameNotificationEvent")])
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.call_super("BuildingRTSFormInput", this, "isBuildAttemptValid_2", [l_rts_player_layer_interface, l_layer_interface]))
        jr.JNull
    })
}

fn c1_m7__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_player_layer_interface, l_layer_manager, l_layer_interface] = jargs
        jr.call(jr.get_field(this, "BUILD_BUILDING_RTS_LAYER_EVENT"), "setRtsLayer_1", [l_layer_interface])
        jr.call(jr.call_static("BuildingEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "BUILD_BUILDING_RTS_LAYER_EVENT")])
        case jr.truth(jr.call(l_rts_player_layer_interface, "isLocalPlayer_0", [])) {
            True -> {
            jr.call(jr.call_static("LocalPlayerBuildingEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "BUILD_BUILDING_RTS_LAYER_EVENT")])
            Nil
        }
            False -> Nil
        }
        jr.call_super("BuildingRTSFormInput", this, "add_3", [l_rts_player_layer_interface, l_layer_manager, l_layer_interface])
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_group_interface, l_is_unit_producer] = jargs
        jr.super_init("BuildingRTSFormInput", this, [l_group_interface, l_is_unit_producer])
        c1_jfields(this)
        let l_basic_color_factory = jr.call_static("BasicColorFactory", "getInstance_0", [])
        jr.set_field(this, "atLeastOneHouseGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.JStr("Build At Least One House First"), jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "WHITE"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BuildingAdvancedRTSFormInput",
        "org.allbinary.game.input.form.BuildingAdvancedRTSFormInput",
        "BuildingRTSFormInput",
        [],
        False,
        [#("atLeastOneHouseGameNotificationEvent", jr.JNull), #("BUILD_BUILDING_RTS_LAYER_EVENT", jr.JNull)],
        [],
        [
            jr.Method("setAllBinaryGameLayerManager_1", ["AllBinaryGameLayerManager"], False, c1_m3__setallbinarygamelayermanager), 
            jr.Method("isPositionBlocked_0", [], False, c1_m4__ispositionblocked), 
            jr.Method("isBuildAttemptValid_2", ["RTSPlayerLayerInterface", "RTSLayer"], False, c1_m5__isbuildattemptvalid), 
            jr.Method("add_3", ["RTSPlayerLayerInterface", "AllBinaryLayerManager", "RTSLayer"], False, c1_m7__add), 
            jr.Method("jinit_2", ["GroupArr", "boolean"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

