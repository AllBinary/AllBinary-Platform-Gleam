// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PlayerOwnedRTSLayers

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "rtsLayerList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.JStr("All: ")])
        jr.call(l_string_buffer, "appendint_1", [jr.call(jr.get_field(this, "rtsLayerList"), "size_0", [])])
    jr.call(l_string_buffer, "toString_0", [])
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PlayerOwnedRTSLayers",
        "org.allbinary.game.layer.PlayerOwnedRTSLayers",
        "Object",
        [],
        False,
        [#("rtsLayerList", jr.JNull)],
        [],
        [
            jr.Method("toString_0", [], False, c1_m2__tostring), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

