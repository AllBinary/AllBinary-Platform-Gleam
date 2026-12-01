// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeographicMapCellType

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GeographicMapCellType", "NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.set_static("GeographicMapCellType", "NULL_GEOGRAPHIC_MAP_CELL_TYPE", jr.new("GeographicMapCellType", [jr.get_static("Integer", "MIN_VALUE"), jr.JInt(0)]))
    jr.JNull
}

fn c1_m6__gettype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "type"))
}

fn c1_m7__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.get_field(this, "type")]), "toString_0", [])
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_reset] = jargs
    let l_type = jr.as_i(l_type)
    let l_reset = jr.as_i(l_reset)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "type", jr.as_i(l_type))
        case jr.truth(jr.ne(l_type, jr.get_static("Integer", "MIN_VALUE"))) {
            True -> {
            let l_geographic_map_cell_type_factory = jr.call_static("GeographicMapCellTypeFactory", "getInstance_0", [])
            let l_geographic_map_cell_type_array = jr.call(l_geographic_map_cell_type_factory, "getGeographicMapCellTypeArray_0", [])
            case jr.truth(case jr.truth(jr.eq(jr.aget(l_geographic_map_cell_type_array, l_type), jr.JNull)) { True -> jr.JBool(True) False -> jr.eq(l_reset, jr.JInt(1)) }) {
                True -> {
                jr.aset(l_geographic_map_cell_type_array, l_type, this)
                Nil
            }
                False -> {
                case jr.truth(jr.ne(l_reset, jr.JInt(-1))) {
                    True -> {
                    jr.throw(jr.new("RuntimeException", []))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
            }
            Nil
        }
            False -> Nil
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeographicMapCellType",
        "org.allbinary.media.graphics.geography.map.GeographicMapCellType",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("type", jr.JInt(0))],
        [#("NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY", jr.JNull), #("NULL_GEOGRAPHIC_MAP_CELL_TYPE", jr.JNull)],
        [
            jr.Method("getType_0", [], False, c1_m6__gettype), 
            jr.Method("toString_0", [], False, c1_m7__tostring), 
            jr.Method("jinit_2", ["int", "int"], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

