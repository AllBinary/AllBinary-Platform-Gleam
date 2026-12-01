// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.event
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeographicMapCellPositionEvent

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "geographicMapCellPosition", jr.get_field(jr.call_static("CellPositionFactory", "getInstance_0", []), "NONE"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type] = jargs
        jr.call_inherited(this, "GeographicMapCellPositionEvent", "setSource_1", [l_any_type])
    jr.JNull
}

fn c1_m4__setgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
        jr.set_field(this, "geographicMapCellPosition", l_geographic_map_cell_position)
    jr.JNull
}

fn c1_m5__getgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "geographicMapCellPosition")
}

fn c1_m6__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.JStr("CellPositionEvent: ")])
        jr.call(l_string_buffer, "append_1", [jr.JStr("\nGeographicMapCellPosition: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.call_static("StringUtil", "getInstance_0", []), "toString_1", [jr.call(this, "getGeographicMapCellPosition_0", [])])])
    jr.call(l_string_buffer, "toString_0", [])
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type, l_geographic_map_cell_position] = jargs
        jr.super_init("AllBinaryEventObject", this, [l_any_type])
        c1_jfields(this)
        jr.set_field(this, "geographicMapCellPosition", l_geographic_map_cell_position)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeographicMapCellPositionEvent",
        "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEvent",
        "AllBinaryEventObject",
        [],
        False,
        [#("geographicMapCellPosition", jr.JNull)],
        [],
        [
            jr.Method("init_1", ["Object"], False, c1_m3__init), 
            jr.Method("setGeographicMapCellPosition_1", ["GeographicMapCellPosition"], False, c1_m4__setgeographicmapcellposition), 
            jr.Method("getGeographicMapCellPosition_0", [], False, c1_m5__getgeographicmapcellposition), 
            jr.Method("toString_0", [], False, c1_m6__tostring), 
            jr.Method("jinit_2", ["Object", "CellPosition"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

