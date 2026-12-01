// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeographicMapCellPositionArea

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "cellPositionsUtil", jr.call_static("CellPositionsUtil", "getInstance_0", []))
    jr.set_field(this, "layerCoveringCellPositionsUtil", jr.call_static("LayerCoveringCellPositionsUtil", "getInstance_0", []))
    jr.set_field(this, "reusableOccupyingGeographicMapCellPositionList", jr.new("BasicArrayListS", [jr.JInt(4)]))
    jr.set_field(this, "reusableSurroundingGeographicMapCellPositionList", jr.new("BasicArrayListS", [jr.JInt(12)]))
    jr.set_field(this, "surroundingCircularIndexUtil", jr.call_static("CircularIndexUtil", "createInstance_1", [jr.JInt(0)]))
    jr.set_field(this, "LIST", jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getImmutableInstance_0", []))
    jr.set_field(this, "occupyingGeographicMapCellPositionList", jr.get_field(this, "LIST"))
    jr.set_field(this, "surroundingGeographicMapCellPositionList", jr.get_field(this, "LIST"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m11__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface] = jargs
        jr.set_field(this, "occupyingGeographicMapCellPositionList", jr.call(jr.get_field(this, "layerCoveringCellPositionsUtil"), "getAllXY_5", [l_geographic_map_interface, jr.get_field(this, "layerInterface"), jr.call(jr.get_field(this, "layerInterface"), "getXP_0", []), jr.call(jr.get_field(this, "layerInterface"), "getYP_0", []), jr.get_field(this, "reusableOccupyingGeographicMapCellPositionList")]))
        jr.set_field(this, "surroundingGeographicMapCellPositionList", jr.call(jr.get_field(this, "cellPositionsUtil"), "getAllSurrounding_3", [l_geographic_map_interface, jr.get_field(this, "occupyingGeographicMapCellPositionList"), jr.get_field(this, "reusableSurroundingGeographicMapCellPositionList")]))
        jr.call(jr.get_field(this, "surroundingCircularIndexUtil"), "setSize_1", [jr.call(jr.get_field(this, "surroundingGeographicMapCellPositionList"), "size_0", [])])
    jr.JNull
}

fn c1_m12__getoccupyinggeographicmapcellpositionlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "occupyingGeographicMapCellPositionList")
}

fn c1_m13__getsurroundinggeographicmapcellpositionlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "surroundingGeographicMapCellPositionList")
}

fn c1_m14__getnextsurroundinggeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_geographic_map_cell_position = jr.call(jr.get_field(this, "surroundingGeographicMapCellPositionList"), "get_1", [jr.call(jr.get_field(this, "surroundingCircularIndexUtil"), "getIndex_0", [])])
        jr.call(jr.get_field(this, "surroundingCircularIndexUtil"), "next_0", [])
    l_geographic_map_cell_position
}

fn c1_jinit10(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_interface] = jargs
    jr.super_init("GeographicMapCellPositionAreaBase", this, [])
    c1_jfields(this)
        jr.set_field(this, "layerInterface", l_layer_interface)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeographicMapCellPositionArea",
        "org.allbinary.game.layer.GeographicMapCellPositionArea",
        "GeographicMapCellPositionAreaBase",
        [],
        False,
        [#("cellPositionsUtil", jr.JNull), #("layerCoveringCellPositionsUtil", jr.JNull), #("reusableOccupyingGeographicMapCellPositionList", jr.JNull), #("reusableSurroundingGeographicMapCellPositionList", jr.JNull), #("surroundingCircularIndexUtil", jr.JNull), #("layerInterface", jr.JNull), #("LIST", jr.JNull), #("occupyingGeographicMapCellPositionList", jr.JNull), #("surroundingGeographicMapCellPositionList", jr.JNull)],
        [],
        [
            jr.Method("update_1", ["BasicGeographicMap"], False, c1_m11__update), 
            jr.Method("getOccupyingGeographicMapCellPositionList_0", [], False, c1_m12__getoccupyinggeographicmapcellpositionlist), 
            jr.Method("getSurroundingGeographicMapCellPositionList_0", [], False, c1_m13__getsurroundinggeographicmapcellpositionlist), 
            jr.Method("getNextSurroundingGeographicMapCellPosition_0", [], False, c1_m14__getnextsurroundinggeographicmapcellposition), 
            jr.Method("jinit_1", ["AllBinaryLayer"], False, c1_jinit10)],
        c1_jfields,
        c1_jclinit,
    )
}

