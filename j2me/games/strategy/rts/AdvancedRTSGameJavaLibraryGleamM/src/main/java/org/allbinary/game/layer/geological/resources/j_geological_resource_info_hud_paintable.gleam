// Generated Code Do Not Modify
// package org.allbinary.game.layer.geological.resources
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeologicalResourceInfoHudPaintable

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "fontHeight", jr.as_i(jr.JInt(0)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__updatemeasurement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call_super("WaypointInfoHudPaintable", this, "updateMeasurement_1", [l_graphics])
        let l_font = jr.call(l_graphics, "getFont_0", [])
        jr.set_field(this, "fontHeight", jr.as_i(jr.mul(jr.JInt(2), jr.call(l_font, "getHeight_0", []))))
    jr.JNull
}

fn c1_m6__updateselectioninfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_super("WaypointInfoHudPaintable", this, "updateSelectionInfo_0", [])
        let l_rts_layer = jr.get_inherited(this, "GeologicalResourceInfoHudPaintable", "rtsLayerP")
        let l_list = jr.call(jr.get_field(l_rts_layer, "geographicMapCellPositionAreaBase"), "getOccupyingGeographicMapCellPositionList_0", [])
        let l_total = jr.cell(jr.as_i(jr.JInt(0)))
        {
            let l_index = jr.cell(jr.as_i(jr.call(l_list, "size_0", [])))
            jr.for_simple(fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            let l_geographic_map_cell_position = jr.call(l_list, "get_1", [jr.get(l_index)])
            jr.compound(fn() { jr.get(l_total) }, fn(jv) { jr.add(jv, jr.call(jr.call(l_geographic_map_cell_position, "getGeologicalResource_0", []), "getTotal_0", [])) }, fn(jv) { jr.set(l_total, jv) })
            Nil
        })
            Nil
        }
        jr.call(jr.get_field(this, "keyvalueDrawString_pGeologicalResourceInfoHudPaintable"), "update_2", [jr.call(jr.call_inherited(this, "GeologicalResourceInfoHudPaintable", "getPrimitiveLongUtil_0", []), "getCharArray_1", [jr.get(l_total)]), jr.call(jr.call_inherited(this, "GeologicalResourceInfoHudPaintable", "getPrimitiveLongUtil_0", []), "getCurrentTotalDigits_0", [])])
    jr.JNull
}

fn c1_m7__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call_super("WaypointInfoHudPaintable", this, "paint_1", [l_graphics])
        jr.call(jr.get_field(this, "keyvalueDrawString_pGeologicalResourceInfoHudPaintable"), "paint_2", [l_graphics, jr.add(jr.get_inherited(this, "GeologicalResourceInfoHudPaintable", "y"), jr.get_field(this, "fontHeight"))])
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("WaypointInfoHudPaintable", this, [])
    c1_jfields(this)
        jr.set_field(this, "keyvalueDrawString_pGeologicalResourceInfoHudPaintable", jr.new("KeyValueDrawCharArray", [jr.get_static("GeologicalResourceInfoHudPaintable", "RESOURCES"), jr.get_inherited(this, "GeologicalResourceInfoHudPaintable", "textX")]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeologicalResourceInfoHudPaintable",
        "org.allbinary.game.layer.geological.resources.GeologicalResourceInfoHudPaintable",
        "WaypointInfoHudPaintable",
        [],
        False,
        [#("keyvalueDrawString_pGeologicalResourceInfoHudPaintable", jr.JNull), #("fontHeight", jr.JInt(0))],
        [#("RESOURCES", jr.JStr("Resources: "))],
        [
            jr.Method("updateMeasurement_1", ["Graphics"], False, c1_m5__updatemeasurement), 
            jr.Method("updateSelectionInfo_0", [], False, c1_m6__updateselectioninfo), 
            jr.Method("paint_1", ["Graphics"], False, c1_m7__paint), 
            jr.Method("jinit_0", [], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

