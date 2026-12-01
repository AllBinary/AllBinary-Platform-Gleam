// Generated Code Do Not Modify
// package org.allbinary.game.input.form
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class TechRTSFormInput

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "EVENT", jr.new("AllBinaryEventObject", [this]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__setallbinarygamelayermanager(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager] = jargs
        jr.call_super("RTSFormInput", this, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
        let l_geographic_map_composite_interface = l_all_binary_game_layer_manager
        let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
        jr.call(jr.get_field(this, "noMoneyGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
    jr.JNull
}

fn c1_m5__processgamespecific(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_item, l_item_index] = jargs
    let l_item_index = jr.as_i(l_item_index)
        jr.call_super("RTSFormInput", this, "process_1", [l_layer_manager])
        let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
        let l_string_maker = jr.new("StringMaker", [])
        let l_technology_r_t_s_interface_image_item = l_item
        let l_rts_interface = jr.call(l_technology_r_t_s_interface_image_item, "getRtsInterface_0", [])
        jr.call(jr.get_inherited(this, "TechRTSFormInput", "logUtil"), "putF_3", [jr.call(jr.call(jr.call(l_string_maker, "append_1", [jr.JStr("isUpgradeable: ")]), "appendboolean_1", [jr.call(l_rts_interface, "isUpgradeable_0", [])]), "toString_0", []), this, jr.get_field(l_common_strings, "PROCESS")])
        case jr.truth(jr.call(l_rts_interface, "isUpgradeable_0", [])) {
            True -> {
            let l_cost = jr.as_i(jr.call(l_rts_interface, "getUpgradeCost_0", []))
            let l_capital = jr.call(l_rts_player_layer_interface, "getCapital_0", [])
            jr.call(l_string_maker, "delete_2", [jr.JInt(0), jr.call(l_string_maker, "length_0", [])])
            jr.call(jr.get_inherited(this, "TechRTSFormInput", "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.call(l_string_maker, "appendint_1", [l_cost]), "append_1", [jr.JStr("<=")]), "appendint_1", [jr.call(l_capital, "getTotalMoney_0", [])]), "toString_0", []), this, jr.get_field(l_common_strings, "PROCESS")])
            case jr.truth(jr.le(l_cost, jr.call(l_capital, "getTotalMoney_0", []))) {
                True -> {
                jr.call(l_rts_player_layer_interface, "add_1", [jr.call_static("BuildingSound", "getInstance_0", [])])
                jr.call(l_capital, "removeMoney_1", [l_cost])
                jr.call(l_rts_interface, "upgrade_0", [])
                jr.call(l_technology_r_t_s_interface_image_item, "update_0", [])
                jr.call(jr.call_static("TechEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "EVENT")])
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
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_group_interface] = jargs
        jr.super_init("RTSFormInput", this, [l_group_interface])
        c1_jfields(this)
        let l_basic_color_factory = jr.call_static("BasicColorFactory", "getInstance_0", [])
        jr.set_field(this, "noMoneyGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "NO_MONEY"), jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "WHITE"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "TechRTSFormInput",
        "org.allbinary.game.input.form.TechRTSFormInput",
        "RTSFormInput",
        [],
        False,
        [#("EVENT", jr.JNull), #("noMoneyGameNotificationEvent", jr.JNull)],
        [],
        [
            jr.Method("setAllBinaryGameLayerManager_1", ["AllBinaryGameLayerManager"], False, c1_m4__setallbinarygamelayermanager), 
            jr.Method("processGameSpecific_5", ["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "ABCustomItem", "int"], False, c1_m5__processgamespecific), 
            jr.Method("jinit_1", ["GroupArr"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

