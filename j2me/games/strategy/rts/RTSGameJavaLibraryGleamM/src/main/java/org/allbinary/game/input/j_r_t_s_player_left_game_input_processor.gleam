// Generated Code Do Not Modify
// package org.allbinary.game.input
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RTSPlayerLeftGameInputProcessor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__processevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_allbinary_layer_manager, l_game_key_event] = jargs
        jr.call(jr.get_inherited(this, "RTSPlayerLeftGameInputProcessor", "rtsPlayerGameInput"), "left_0", [])
    jr.JNull
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_player_game_input] = jargs
        jr.super_init("RTSPlayerGameInputProcessor", this, [l_rts_player_game_input])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RTSPlayerLeftGameInputProcessor",
        "org.allbinary.game.input.RTSPlayerLeftGameInputProcessor",
        "RTSPlayerGameInputProcessor",
        [],
        False,
        [],
        [],
        [
            jr.Method("processEvent_2", ["AllBinaryLayerManager", "GameKeyEvent"], False, c1_m2__processevent), 
            jr.Method("jinit_1", ["RTSPlayerGameInput"], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

