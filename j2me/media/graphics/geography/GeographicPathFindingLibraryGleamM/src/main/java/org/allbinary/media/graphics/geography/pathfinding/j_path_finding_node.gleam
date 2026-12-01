// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PathFindingNode

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "parent", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.set_field(this, "geographicMapCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__getparentp(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "parent")
}

fn c1_m5__setgeographicmapcellpositionp(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
        jr.set_field(this, "geographicMapCellPosition", l_geographic_map_cell_position)
    jr.JNull
}

fn c1_m6__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.call_inherited(this, "PathFindingNode", "getClass_0", []), "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.call_static("CommonLabels", "getInstance_0", []), "COLON_SEP")])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Path: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.get_field(this, "geographicMapCellPosition"), "toString_0", [])])
        let l_path_finding_node = jr.cell(jr.call(this, "getParentP_0", []))
        jr.while_loop("", fn() { jr.ne(jr.get(l_path_finding_node), jr.JNull) }, fn() {
            jr.call(l_string_buffer, "append_1", [jr.call(jr.get_field(jr.get(l_path_finding_node), "geographicMapCellPosition"), "toString_0", [])])
            jr.call(l_string_buffer, "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "SPACE")])
            jr.set(l_path_finding_node, jr.call(jr.get(l_path_finding_node), "getParentP_0", []))
            Nil
        })
    jr.call(l_string_buffer, "toString_0", [])
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_parent, l_geographic_map_cell_position] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "parent", l_parent)
        jr.call(this, "setGeographicMapCellPositionP_1", [l_geographic_map_cell_position])
        case jr.truth(jr.eq(jr.get_field(this, "geographicMapCellPosition"), jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) {
            True -> {
            jr.throw(jr.new("Exception", [jr.JStr("No GeographicMapCellPosition")]))
            Nil
        }
            False -> Nil
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PathFindingNode",
        "org.allbinary.media.graphics.geography.pathfinding.PathFindingNode",
        "Object",
        [],
        False,
        [#("parent", jr.JNull), #("geographicMapCellPosition", jr.JNull)],
        [],
        [
            jr.Method("getParentP_0", [], False, c1_m4__getparentp), 
            jr.Method("setGeographicMapCellPositionP_1", ["GeographicMapCellPosition"], False, c1_m5__setgeographicmapcellpositionp), 
            jr.Method("toString_0", [], False, c1_m6__tostring), 
            jr.Method("jinit_2", ["Object", "GeographicMapCellPosition"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

