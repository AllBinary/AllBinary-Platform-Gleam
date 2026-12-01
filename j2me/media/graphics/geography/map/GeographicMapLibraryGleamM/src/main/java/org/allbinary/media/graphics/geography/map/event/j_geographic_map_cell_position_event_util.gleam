// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.event
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeographicMapCellPositionEventUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "geographicMapCellPositionEventHandler", jr.call_static("GeographicMapCellPositionEventHandler", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position_tracking] = jargs
        jr.call(jr.get_field(this, "geographicMapCellPositionEvent"), "setGeographicMapCellPosition_1", [jr.call(l_geographic_map_cell_position_tracking, "getCurrentGeographicMapCellPosition_0", [])])
        jr.call(jr.get_field(this, "geographicMapCellPositionEventHandler"), "fireEvent_1", [jr.get_field(this, "geographicMapCellPositionEvent")])
    jr.JNull
}

fn c1_m5__remove(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position_tracking] = jargs
        jr.call(jr.get_field(this, "geographicMapCellPositionEvent"), "setGeographicMapCellPosition_1", [jr.call(l_geographic_map_cell_position_tracking, "getCurrentGeographicMapCellPosition_0", [])])
        jr.call(jr.get_field(this, "geographicMapCellPositionEventHandler"), "fireRemoveEvent_1", [jr.get_field(this, "geographicMapCellPositionEvent")])
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "geographicMapCellPositionEvent", jr.new("GeographicMapCellPositionEvent", [l_any_type, jr.get_field(jr.call_static("CellPositionFactory", "getInstance_0", []), "NONE")]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeographicMapCellPositionEventUtil",
        "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventUtil",
        "Object",
        [],
        False,
        [#("geographicMapCellPositionEvent", jr.JNull), #("geographicMapCellPositionEventHandler", jr.JNull)],
        [],
        [
            jr.Method("update_1", ["GeographicMapCellPositionTracking"], False, c1_m4__update), 
            jr.Method("remove_1", ["GeographicMapCellPositionTracking"], False, c1_m5__remove), 
            jr.Method("jinit_1", ["Object"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

