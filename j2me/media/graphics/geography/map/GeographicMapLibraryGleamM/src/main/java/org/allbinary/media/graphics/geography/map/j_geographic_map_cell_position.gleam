// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeographicMapCellPosition

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__getpoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "point")
}

fn c1_m5__getmidpoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "midPoint")
}

fn c1_m6__setmidpoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_mid_point] = jargs
        jr.set_field(this, "midPoint", l_mid_point)
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_column, l_row, l_columns, l_rows, l_width, l_height] = jargs
    let l_column = jr.as_i(l_column)
    let l_row = jr.as_i(l_row)
    let l_columns = jr.as_i(l_columns)
    let l_rows = jr.as_i(l_rows)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        jr.super_init("CellPosition", this, [l_column, l_row, l_columns, l_rows])
        c1_jfields(this)
        let l_x = jr.as_i(jr.mul(jr.call_inherited(this, "GeographicMapCellPosition", "getColumn_0", []), l_width))
        let l_y = jr.as_i(jr.mul(jr.call_inherited(this, "GeographicMapCellPosition", "getRow_0", []), l_height))
        let l_point_factory = jr.call_static("PointFactory", "getInstance_0", [])
        jr.set_field(this, "point", jr.call(l_point_factory, "createXY_2", [l_x, l_y]))
        jr.set_field(this, "midPoint", jr.call(l_point_factory, "createXY_2", [jr.add(l_x, jr.shr(l_width, jr.JInt(1))), jr.add(l_y, jr.shr(l_height, jr.JInt(1)))]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeographicMapCellPosition",
        "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition",
        "CellPosition",
        [],
        False,
        [#("point", jr.JNull), #("midPoint", jr.JNull)],
        [],
        [
            jr.Method("getPoint_0", [], False, c1_m4__getpoint), 
            jr.Method("getMidPoint_0", [], False, c1_m5__getmidpoint), 
            jr.Method("setMidPoint_1", ["GPoint"], False, c1_m6__setmidpoint), 
            jr.Method("jinit_6", ["int", "int", "int", "int", "int", "int"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

