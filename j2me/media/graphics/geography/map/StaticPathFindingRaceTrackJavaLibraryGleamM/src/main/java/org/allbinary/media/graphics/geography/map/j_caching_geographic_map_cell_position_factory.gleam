// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class CachingGeographicMapCellPositionFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__createinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_i__column, l_i__row, l_width, l_height] = jargs
    let l_i__column = jr.as_i(l_i__column)
    let l_i__row = jr.as_i(l_i__row)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        let l_hashtable = jr.call_static("GeographicMapCellPositionFactory", "getHashtable_0", [])
        let l_cell_position_key = jr.call_static("CellPosition", "toStringColRow_2", [l_i__column, l_i__row])
        let l_cell_position_can_be_null = jr.cell(jr.call(l_hashtable, "get_1", [l_cell_position_key]))
        case jr.truth(jr.eq(jr.get(l_cell_position_can_be_null), jr.JNull)) {
            True -> {
            jr.set(l_cell_position_can_be_null, jr.call(jr.get_inherited(this, "CachingGeographicMapCellPositionFactory", "geographicMapCellPositionFactoryInterface"), "getInstance_7", [jr.get_inherited(this, "CachingGeographicMapCellPositionFactory", "geographicMapInterface"), l_i__column, l_i__row, jr.call_inherited(this, "CachingGeographicMapCellPositionFactory", "getColumns_0", []), jr.call_inherited(this, "CachingGeographicMapCellPositionFactory", "getRows_0", []), l_width, l_height]))
            jr.aset(jr.aget(jr.get_inherited(this, "CachingGeographicMapCellPositionFactory", "geographicMapCellPositionArray"), l_i__row), l_i__column, jr.get(l_cell_position_can_be_null))
            jr.call(l_hashtable, "put_2", [l_cell_position_key, jr.get(l_cell_position_can_be_null)])
            Nil
        }
            False -> Nil
        }
    jr.get(l_cell_position_can_be_null)
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface] = jargs
        jr.super_init("BasicGeographicMapCellPositionFactory", this, [l_geographic_map_interface])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "CachingGeographicMapCellPositionFactory",
        "org.allbinary.media.graphics.geography.map.CachingGeographicMapCellPositionFactory",
        "BasicGeographicMapCellPositionFactory",
        [],
        False,
        [],
        [],
        [
            jr.Method("createInstance_4", ["int", "int", "int", "int"], False, c1_m2__createinstance), 
            jr.Method("jinit_1", ["BasicGeographicMap"], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

