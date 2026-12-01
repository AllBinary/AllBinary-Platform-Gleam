// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class SimpleGeographicMapCellPositionFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION", jr.new("GeographicMapCellPosition", [jr.JInt(-1), jr.JInt(-1), jr.JInt(-1), jr.JInt(-1), jr.JInt(-1), jr.JInt(-1)]))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_i__column, l_i__row, l_columns, l_rows, l_width, l_height] = jargs
    let l_i__column = jr.as_i(l_i__column)
    let l_i__row = jr.as_i(l_i__row)
    let l_columns = jr.as_i(l_columns)
    let l_rows = jr.as_i(l_rows)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.new("GeographicMapCellPosition", [l_i__column, l_i__row, l_columns, l_rows, l_width, l_height])
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "SimpleGeographicMapCellPositionFactory",
        "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory",
        "Object",
        ["GeographicMapCellPositionFactoryInterface"],
        False,
        [],
        [#("NULL_GEOGRAPHIC_MAP_CELL_POSITION", jr.JNull)],
        [
            jr.Method("getInstance_7", ["BasicGeographicMap", "int", "int", "int", "int", "int", "int"], False, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

