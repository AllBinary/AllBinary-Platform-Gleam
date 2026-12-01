// Generated Code Do Not Modify
// package org.allbinary.game.layer.geological.resources
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeologicalGeographicMapCellPositionFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_i__column, l_i__row, l_columns, l_rows, l_width, l_height] = jargs
    let l_i__column = jr.as_i(l_i__column)
    let l_i__row = jr.as_i(l_i__row)
    let l_columns = jr.as_i(l_columns)
    let l_rows = jr.as_i(l_rows)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        let l_tiled_layer = jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", [])
        let l_resources = jr.as_i(jr.add(jr.aget(jr.get_field(this, "resourcePerMapCellType"), jr.call(l_tiled_layer, "getCell_2", [l_i__column, l_i__row])), jr.call(jr.call_static("MyRandomFactory", "getInstance_0", []), "getAbsoluteNextInt_1", [jr.JInt(1000)])))
    jr.new("GeologicalGeographicMapCellPosition", [l_i__column, l_i__row, l_columns, l_rows, l_width, l_height, jr.new("GeologicalResource", [l_resources])])
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_resource_per_map_cell_type] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "resourcePerMapCellType", l_resource_per_map_cell_type)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeologicalGeographicMapCellPositionFactory",
        "org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPositionFactory",
        "Object",
        ["GeographicMapCellPositionFactoryInterface"],
        False,
        [#("resourcePerMapCellType", jr.JNull)],
        [],
        [
            jr.Method("getInstance_7", ["BasicGeographicMap", "int", "int", "int", "int", "int", "int"], False, c1_m3__getinstance), 
            jr.Method("jinit_1", ["intArr"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

