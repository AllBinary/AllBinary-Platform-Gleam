// Generated Code Do Not Modify
// package org.allbinary.game.input
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class SelectAdvancedRTSLayerVisitor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__visit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type] = jargs
        let l_selected_layer = l_any_type
        case jr.truth(case jr.truth(jr.ne(l_selected_layer, jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) { True -> jr.eq(jr.call(l_selected_layer, "getType_0", []), jr.call_static("BuildingLayer", "getStaticType_0", [])) False -> jr.JBool(False) }) {
            True -> {
            let l_rts_game_layer = l_selected_layer
            let l_assign_waypoints_util = jr.call_static("AssignWaypointsUtil", "getInstance_0", [])
            let l_list = jr.call(jr.get_field(this, "selectedRTSLayersPlayerGameInput"), "getSelectedBasicArrayList_0", [])
            let l_current_r_t_s_layer = jr.cell(jr.JNull)
            let l_unit_layer = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_list, "size_0", []), jr.JInt(1))))
                jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
                jr.set(l_current_r_t_s_layer, jr.call(l_list, "get_1", [jr.get(l_index)]))
                case jr.truth(jr.eq(jr.call(jr.get(l_current_r_t_s_layer), "getType_0", []), jr.call_static("UnitLayer", "getStaticType_0", []))) {
                    True -> {
                    jr.set(l_unit_layer, jr.get(l_current_r_t_s_layer))
                    jr.call(jr.get(l_unit_layer), "setParentLayer_1", [l_rts_game_layer])
                    jr.call(l_assign_waypoints_util, "set_2", [jr.get(l_unit_layer), l_rts_game_layer])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
    jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT")
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_selected_r_t_s_layers_player_game_input] = jargs
    jr.super_init("Visitor", this, [])
    c1_jfields(this)
        jr.set_field(this, "selectedRTSLayersPlayerGameInput", l_selected_r_t_s_layers_player_game_input)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "SelectAdvancedRTSLayerVisitor",
        "org.allbinary.game.input.SelectAdvancedRTSLayerVisitor",
        "Visitor",
        [],
        False,
        [#("selectedRTSLayersPlayerGameInput", jr.JNull)],
        [],
        [
            jr.Method("visit_1", ["Object"], False, c1_m3__visit), 
            jr.Method("jinit_1", ["SelectedRTSLayersPlayerGameInput"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

