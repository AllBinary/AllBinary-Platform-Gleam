// Generated Code Do Not Modify
// package org.allbinary.game.input
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ScrollMapGameInputProcessor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scroll_map_player_game_input] = jargs
    jr.super_init("GameInputProcessor", this, [])
    c1_jfields(this)
        jr.set_field(this, "scrollMapPlayerGameInput", l_scroll_map_player_game_input)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ScrollMapGameInputProcessor",
        "org.allbinary.game.input.ScrollMapGameInputProcessor",
        "GameInputProcessor",
        [],
        False,
        [#("scrollMapPlayerGameInput", jr.JNull)],
        [],
        [
            jr.Method("jinit_1", ["ScrollMapPlayerGameInput"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

