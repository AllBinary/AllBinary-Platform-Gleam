// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class WaypointInfoHudPaintable

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "rtsLayerP", jr.get_static("NullPathFindingLayer", "NULL_PATH_FINDING_LAYER"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__updatemeasurement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call_super("SelectionHudPaintable", this, "updateMeasurement_1", [l_graphics])
        let l_font = jr.call(l_graphics, "getFont_0", [])
        jr.set_field(this, "textLine2Y", jr.as_i(jr.add(jr.get_inherited(this, "WaypointInfoHudPaintable", "y"), jr.call(l_font, "getHeight_0", []))))
    jr.JNull
}

fn c1_m6__updateselectioninfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_rts_layer = jr.get_field(this, "rtsLayerP")
        jr.call_inherited(this, "WaypointInfoHudPaintable", "setName_1", [jr.call(l_rts_layer, "getName_0", [])])
        jr.call_inherited(this, "WaypointInfoHudPaintable", "setAnimationInterface_1", [jr.call(l_rts_layer, "getVerticleBuildAnimationInterface_0", [])])
        jr.call(jr.get_field(this, "keyvalueDrawString"), "update_1", [jr.call(jr.call(l_rts_layer, "getParentLayer_0", []), "getName_0", [])])
    jr.JNull
}

fn c1_m7__setrtslayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        jr.set_field(this, "rtsLayerP", l_rts_layer)
    jr.JNull
}

fn c1_m8__getrtslayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "rtsLayerP")
}

fn c1_m9__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call_super("SelectionHudPaintable", this, "paint_1", [l_graphics])
        jr.call(jr.get_field(this, "keyvalueDrawString"), "paint_2", [l_graphics, jr.get_field(this, "textLine2Y")])
        jr.call(jr.call_inherited(this, "WaypointInfoHudPaintable", "getAnimationInterface_0", []), "paintXY_3", [l_graphics, jr.get_inherited(this, "WaypointInfoHudPaintable", "imageX"), jr.get_inherited(this, "WaypointInfoHudPaintable", "y")])
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("SelectionHudPaintable", this, [])
    c1_jfields(this)
        jr.set_field(this, "keyvalueDrawString", jr.new("KeyValueDrawString", [jr.JStr("Owner: "), jr.get_inherited(this, "WaypointInfoHudPaintable", "textX")]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "WaypointInfoHudPaintable",
        "org.allbinary.game.layer.waypoint.WaypointInfoHudPaintable",
        "SelectionHudPaintable",
        [],
        False,
        [#("keyvalueDrawString", jr.JNull), #("rtsLayerP", jr.JNull), #("textLine2Y", jr.JInt(0))],
        [],
        [
            jr.Method("updateMeasurement_1", ["Graphics"], False, c1_m5__updatemeasurement), 
            jr.Method("updateSelectionInfo_0", [], False, c1_m6__updateselectioninfo), 
            jr.Method("setRtsLayer_1", ["RTSLayer"], False, c1_m7__setrtslayer), 
            jr.Method("getRtsLayer_0", [], False, c1_m8__getrtslayer), 
            jr.Method("paint_1", ["Graphics"], False, c1_m9__paint), 
            jr.Method("jinit_0", [], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

