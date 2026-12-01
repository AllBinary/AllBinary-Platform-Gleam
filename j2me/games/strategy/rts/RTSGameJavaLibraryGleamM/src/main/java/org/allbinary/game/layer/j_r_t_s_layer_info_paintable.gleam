// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RTSLayerInfoPaintable

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "initUpdatePaintable", jr.call_static("NullInitUpdatePaintable", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "initUpdatePaintable"), "update_0", [])
    jr.JNull
}

fn c1_m4__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call(jr.get_field(this, "initUpdatePaintable"), "paint_1", [l_graphics])
    jr.JNull
}

fn c1_m5__updatertslayerinfoinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_hud_paintable] = jargs
        jr.set_field(this, "initUpdatePaintable", l_hud_paintable)
    jr.JNull
}

fn c1_m6__updatertslayerinfoselection(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_hud_paintable] = jargs
        jr.call(l_hud_paintable, "updateSelectionInfo_0", [])
        jr.set_field(this, "initUpdatePaintable", l_hud_paintable)
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("InitUpdatePaintable", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RTSLayerInfoPaintable",
        "org.allbinary.game.layer.RTSLayerInfoPaintable",
        "InitUpdatePaintable",
        [],
        False,
        [#("initUpdatePaintable", jr.JNull)],
        [],
        [
            jr.Method("update_0", [], False, c1_m3__update), 
            jr.Method("paint_1", ["Graphics"], False, c1_m4__paint), 
            jr.Method("updateRTSLayerInfoInit_1", ["InitUpdatePaintable"], False, c1_m5__updatertslayerinfoinit), 
            jr.Method("updateRTSLayerInfoSelection_1", ["SelectionHudPaintable"], False, c1_m6__updatertslayerinfoselection), 
            jr.Method("jinit_0", [], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

