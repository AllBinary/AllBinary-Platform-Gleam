// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class UpgradableWideRTSLayerPaintable

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "cost", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        jr.call_super("RTSLayerCompositePaintable", this, "update_1", [l_rts_layer])
        jr.call(this, "setCost_1", [jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call_inherited(this, "UpgradableWideRTSLayerPaintable", "getUpgradeCost_0", [])]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "SPACE")]), "append_1", [jr.call_inherited(this, "UpgradableWideRTSLayerPaintable", "getDownGradeCost_0", [])]), "toString_0", [])])
    jr.JNull
}

fn c1_m4__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call(l_graphics, "drawString_4", [jr.call(this, "getCost_0", []), jr.get_field(jr.get_inherited(this, "UpgradableWideRTSLayerPaintable", "upgradableRTSLayerHudPaintable"), "textX"), jr.get_field(jr.get_inherited(this, "UpgradableWideRTSLayerPaintable", "upgradableRTSLayerHudPaintable"), "costY"), jr.JInt(0)])
    jr.JNull
}

fn c1_m5__setcost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cost] = jargs
        jr.set_field(this, "cost", l_cost)
    jr.JNull
}

fn c1_m6__getcost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "cost")
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_upgradable_r_t_s_layer_hud_paintable] = jargs
        jr.super_init("RTSLayerCompositePaintable", this, [l_upgradable_r_t_s_layer_hud_paintable])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "UpgradableWideRTSLayerPaintable",
        "org.allbinary.game.layer.UpgradableWideRTSLayerPaintable",
        "RTSLayerCompositePaintable",
        [],
        False,
        [#("cost", jr.JNull)],
        [],
        [
            jr.Method("update_1", ["RTSLayer"], False, c1_m3__update), 
            jr.Method("paint_1", ["Graphics"], False, c1_m4__paint), 
            jr.Method("setCost_1", ["String"], False, c1_m5__setcost), 
            jr.Method("getCost_0", [], False, c1_m6__getcost), 
            jr.Method("jinit_1", ["UpgradableRTSLayerHudPaintable"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

