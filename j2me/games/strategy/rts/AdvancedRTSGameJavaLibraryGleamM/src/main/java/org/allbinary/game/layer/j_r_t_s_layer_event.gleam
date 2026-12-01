// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RTSLayerEvent

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "rtsLayer", jr.get_static("NullPathFindingLayer", "NULL_PATH_FINDING_LAYER"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.JStr("RTSLayerEvent: \n")])
        jr.call(l_string_buffer, "append_1", [jr.JStr("RTSLayer: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.call(this, "getRtsLayer_0", []), "toString_0", [])])
    jr.call(l_string_buffer, "toString_0", [])
}

fn c1_m4__getrtslayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "rtsLayer")
}

fn c1_m5__setrtslayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        jr.set_field(this, "rtsLayer", l_rts_layer)
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        jr.super_init("AllBinaryEventObject", this, [l_rts_layer])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RTSLayerEvent",
        "org.allbinary.game.layer.RTSLayerEvent",
        "AllBinaryEventObject",
        [],
        False,
        [#("rtsLayer", jr.JNull)],
        [],
        [
            jr.Method("toString_0", [], False, c1_m3__tostring), 
            jr.Method("getRtsLayer_0", [], False, c1_m4__getrtslayer), 
            jr.Method("setRtsLayer_1", ["PathFindingLayerInterface"], False, c1_m5__setrtslayer), 
            jr.Method("jinit_1", ["PathFindingLayerInterface"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

