// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class MultiGeographicMapBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__getcelltypeat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_geographic_map_cell_position] = jargs
        let l_size = jr.as_i(jr.alen(l_geographic_map_interface_array))
        let l_cell_type = jr.cell(jr.get_static("GeographicMapCellType", "NULL_GEOGRAPHIC_MAP_CELL_TYPE"))
        {
            let l_index = jr.cell(jr.as_i(l_size))
            jr.for_loop("", fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.set(l_cell_type, jr.call(jr.aget(l_geographic_map_interface_array, jr.get(l_index)), "getCellTypeAt_1", [l_geographic_map_cell_position]))
            jr.aset(l_geographic_map_cell_type_array, jr.get(l_index), jr.get(l_cell_type))
            Nil
        })
            Nil
        }
    l_geographic_map_cell_type_array
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "MultiGeographicMapBehavior",
        "org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("getCellTypeAt_3", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "GeographicMapCellPosition"], False, c1_m1__getcelltypeat), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

