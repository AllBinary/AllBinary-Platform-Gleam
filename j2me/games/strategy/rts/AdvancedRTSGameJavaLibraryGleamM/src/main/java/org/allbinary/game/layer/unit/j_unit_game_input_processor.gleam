// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class UnitGameInputProcessor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_unit_layer] = jargs
    jr.super_init("GameInputProcessor", this, [])
    c1_jfields(this)
        jr.set_field(this, "unitLayer", l_unit_layer)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "UnitGameInputProcessor",
        "org.allbinary.game.layer.unit.UnitGameInputProcessor",
        "GameInputProcessor",
        [],
        False,
        [#("unitLayer", jr.JNull)],
        [],
        [
            jr.Method("jinit_1", ["UnitLayer"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

