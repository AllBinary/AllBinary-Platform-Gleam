// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeographicMapCellPositionAreaBase

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GeographicMapCellPositionAreaBase", "NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE", jr.new("GeographicMapCellPositionAreaBase", []))
    jr.JNull
}

fn c1_m2__getnextsurroundinggeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m3__getoccupyinggeographicmapcellpositionlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m4__getsurroundinggeographicmapcellpositionlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m5__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeographicMapCellPositionAreaBase",
        "org.allbinary.game.layer.GeographicMapCellPositionAreaBase",
        "Object",
        ["GeographicMapCellPositionAreaInterface"],
        False,
        [],
        [#("NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE", jr.JNull)],
        [
            jr.Method("getNextSurroundingGeographicMapCellPosition_0", [], False, c1_m2__getnextsurroundinggeographicmapcellposition), 
            jr.Method("getOccupyingGeographicMapCellPositionList_0", [], False, c1_m3__getoccupyinggeographicmapcellpositionlist), 
            jr.Method("getSurroundingGeographicMapCellPositionList_0", [], False, c1_m4__getsurroundinggeographicmapcellpositionlist), 
            jr.Method("update_1", ["BasicGeographicMap"], False, c1_m5__update), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

