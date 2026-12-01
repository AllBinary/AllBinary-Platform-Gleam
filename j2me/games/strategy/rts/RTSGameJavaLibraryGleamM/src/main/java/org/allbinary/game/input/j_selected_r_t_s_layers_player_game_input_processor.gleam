// Generated Code Do Not Modify
// package org.allbinary.game.input
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class SelectedRTSLayersPlayerGameInputProcessor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_selected_r_t_s_layers_player_game_input] = jargs
    jr.super_init("GameInputProcessor", this, [])
    c1_jfields(this)
        jr.set_field(this, "selectedRTSLayersPlayerGameInput", l_selected_r_t_s_layers_player_game_input)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "SelectedRTSLayersPlayerGameInputProcessor",
        "org.allbinary.game.input.SelectedRTSLayersPlayerGameInputProcessor",
        "GameInputProcessor",
        [],
        False,
        [#("selectedRTSLayersPlayerGameInput", jr.JNull)],
        [],
        [
            jr.Method("jinit_1", ["SelectedRTSLayersPlayerGameInput"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

