// Generated Code Do Not Modify
// package org.allbinary.game.state
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RaceGameStateFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "START_GAME_STATE", jr.call(jr.call_static("GameStateFactory", "getInstance_0", []), "createGameState_1", [jr.JStr("START_GAME_STATE")]))
    jr.set_field(this, "YELLOW_LIGHT_GAME_STATE", jr.call(jr.call_static("GameStateFactory", "getInstance_0", []), "createGameState_1", [jr.JStr("YELLOW_LIGHT_GAME_STATE")]))
    jr.set_field(this, "RED_LIGHT_GAME_STATE", jr.call(jr.call_static("GameStateFactory", "getInstance_0", []), "createGameState_1", [jr.JStr("RED_LIGHT_GAME_STATE")]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("RaceGameStateFactory", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_static("RaceGameStateFactory", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -> {
            jr.set_static("RaceGameStateFactory", "instance", jr.new("RaceGameStateFactory", []))
            Nil
        }
            False -> Nil
        }
    jr.get_static("RaceGameStateFactory", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RaceGameStateFactory",
        "org.allbinary.game.state.RaceGameStateFactory",
        "Object",
        [],
        False,
        [#("START_GAME_STATE", jr.JNull), #("YELLOW_LIGHT_GAME_STATE", jr.JNull), #("RED_LIGHT_GAME_STATE", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

