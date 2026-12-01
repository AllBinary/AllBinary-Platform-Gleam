// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class LinePathRelativeAnimation

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("LinePathRelativeAnimation", "instanceC", jr.new("LinePathRelativeAnimation", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("LinePathRelativeAnimation", "instanceC")
}

fn c1_m3__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_point, l_next_point, l_tiled_layer] = jargs
        jr.call(l_graphics, "drawLine_4", [jr.sub(jr.call(l_next_point, "getX_0", []), jr.call(l_tiled_layer, "getXP_0", [])), jr.sub(jr.call(l_next_point, "getY_0", []), jr.call(l_tiled_layer, "getYP_0", [])), jr.sub(jr.call(l_point, "getX_0", []), jr.call(l_tiled_layer, "getXP_0", [])), jr.sub(jr.call(l_point, "getY_0", []), jr.call(l_tiled_layer, "getYP_0", []))])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("LinePathAnimation", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "LinePathRelativeAnimation",
        "org.allbinary.game.layer.LinePathRelativeAnimation",
        "LinePathAnimation",
        [],
        False,
        [],
        [#("instanceC", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("paint_4", ["Graphics", "GPoint", "GPoint", "Layer"], False, c1_m3__paint), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

