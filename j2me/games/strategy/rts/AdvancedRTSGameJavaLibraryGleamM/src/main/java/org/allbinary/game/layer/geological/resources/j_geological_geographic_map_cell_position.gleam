// Generated Code Do Not Modify
// package org.allbinary.game.layer.geological.resources
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeologicalGeographicMapCellPosition

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__getgeologicalresource(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "geologicalResource")
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_column, l_row, l_columns, l_rows, l_width, l_height, l_geological_resource] = jargs
    let l_column = jr.as_i(l_column)
    let l_row = jr.as_i(l_row)
    let l_columns = jr.as_i(l_columns)
    let l_rows = jr.as_i(l_rows)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        jr.super_init("GeographicMapCellPosition", this, [l_column, l_row, l_columns, l_rows, l_width, l_height])
        c1_jfields(this)
        jr.set_field(this, "geologicalResource", l_geological_resource)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeologicalGeographicMapCellPosition",
        "org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPosition",
        "GeographicMapCellPosition",
        [],
        False,
        [#("geologicalResource", jr.JNull)],
        [],
        [
            jr.Method("getGeologicalResource_0", [], False, c1_m3__getgeologicalresource), 
            jr.Method("jinit_7", ["int", "int", "int", "int", "int", "int", "GeologicalResource"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

