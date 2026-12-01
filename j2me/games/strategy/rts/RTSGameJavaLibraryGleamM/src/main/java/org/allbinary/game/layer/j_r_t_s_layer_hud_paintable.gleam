// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RTSLayerHudPaintable

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "weaponProperties", jr.call(jr.call_static("StringUtil", "getInstance_0", []), "getArrayInstance_0", []))
    jr.set_field(this, "rtsLayer", jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("RTSLayerHudPaintable", "instance", jr.new("RTSLayerHudPaintable", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("RTSLayerHudPaintable", "instance")
}

fn c1_m9__updatemeasurement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call_super("SelectionHudPaintable", this, "updateMeasurement_1", [l_graphics])
        let l_font = jr.call(l_graphics, "getFont_0", [])
        jr.set_field(this, "fontHeight", jr.as_i(jr.call(l_font, "getHeight_0", [])))
        jr.set_field(this, "costY1", jr.as_i(jr.add(jr.get_inherited(this, "RTSLayerHudPaintable", "y"), jr.mul(jr.add(jr.alen(jr.get_field(this, "weaponProperties")), jr.JInt(1)), jr.get_field(this, "fontHeight")))))
        case jr.truth(jr.not(jr.call_static("AndroidUtil", "isAndroid_0", []))) {
            True -> {
            jr.set_field(this, "costY", jr.as_i(jr.get_field(this, "costY1")))
            Nil
        }
            False -> {
            jr.set_field(this, "costY", jr.as_i(jr.add(jr.get_inherited(this, "RTSLayerHudPaintable", "y"), jr.mul(jr.add(jr.alen(jr.get_field(this, "weaponProperties")), jr.JInt(2)), jr.get_field(this, "fontHeight")))))
            Nil
        }
        }
    jr.JNull
}

fn c1_m10__updateselectioninfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_inherited(this, "RTSLayerHudPaintable", "setName_1", [jr.call(jr.call(this, "getRtsLayer_0", []), "getName_0", [])])
        let l_part_interface = jr.aget(jr.call(jr.call(this, "getRtsLayer_0", []), "getPartInterfaceArray_0", []), jr.JInt(0))
        jr.set_field(this, "weaponProperties", jr.call(jr.call(l_part_interface, "getWeaponProperties_0", []), "toStringArray_0", []))
        jr.set_inherited(this, "RTSLayerHudPaintable", "myFontProcessor", jr.get_inherited(this, "RTSLayerHudPaintable", "updateMyFontProcessor"))
    jr.JNull
}

fn c1_m11__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call_super("SelectionHudPaintable", this, "paint_1", [l_graphics])
        let l_size = jr.as_i(jr.alen(jr.get_field(this, "weaponProperties")))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(l_graphics, "drawString_4", [jr.aget(jr.get_field(this, "weaponProperties"), jr.get(l_index)), jr.get_inherited(this, "RTSLayerHudPaintable", "textX"), jr.add(jr.get_inherited(this, "RTSLayerHudPaintable", "y"), jr.mul(jr.add(jr.get(l_index), jr.JInt(1)), jr.get_field(this, "fontHeight"))), jr.JInt(0)])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m12__setrtslayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        jr.set_field(this, "rtsLayer", l_rts_layer)
    jr.JNull
}

fn c1_m13__getrtslayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "rtsLayer")
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("SelectionHudPaintable", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RTSLayerHudPaintable",
        "org.allbinary.game.layer.RTSLayerHudPaintable",
        "SelectionHudPaintable",
        ["UpdateMyFontInterface"],
        False,
        [#("weaponProperties", jr.JNull), #("rtsLayer", jr.JNull), #("costY", jr.JInt(0)), #("costY1", jr.JInt(0)), #("fontHeight", jr.JInt(0))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("updateMeasurement_1", ["Graphics"], False, c1_m9__updatemeasurement), 
            jr.Method("updateSelectionInfo_0", [], False, c1_m10__updateselectioninfo), 
            jr.Method("paint_1", ["Graphics"], False, c1_m11__paint), 
            jr.Method("setRtsLayer_1", ["RTSLayer"], False, c1_m12__setrtslayer), 
            jr.Method("getRtsLayer_0", [], False, c1_m13__getrtslayer), 
            jr.Method("jinit_0", [], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}

