// Generated Code Do Not Modify
// package org.allbinary.game.input
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class SelectAdvancedRTSLayerVisitorFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("SelectAdvancedRTSLayerVisitorFactory", "instance", jr.new("SelectAdvancedRTSLayerVisitorFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("SelectAdvancedRTSLayerVisitorFactory", "instance")
}

fn c1_m4__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_selected_r_t_s_layers_player_game_input] = jargs
    jr.new("SelectAdvancedRTSLayerVisitor", [l_selected_r_t_s_layers_player_game_input])
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "SelectAdvancedRTSLayerVisitorFactory",
        "org.allbinary.game.input.SelectAdvancedRTSLayerVisitorFactory",
        "Object",
        ["SelectRTSLayerVisitorFactoryInterface"],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("create_1", ["SelectedRTSLayersPlayerGameInput"], False, c1_m4__create), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

