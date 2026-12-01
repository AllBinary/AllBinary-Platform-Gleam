// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.topview
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BasicTopViewGeographicMapCellType

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__createtype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_type, l_cost] = jargs
    let l_type = jr.as_i(l_type)
    let l_cost = jr.as_i(l_cost)
        let l_types = jr.new("BasicArrayListS", [jr.JInt(1)])
        jr.call(l_types, "add_1", [l_type])
    jr.new("BasicTopViewGeographicMapCellType", [l_name, l_types, l_cost])
}

fn c1_m7__istype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type] = jargs
    jr.call(this, "hasType_1", [jr.call(l_type, "getType_0", [])])
}

fn c1_m8__hastype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type] = jargs
    let l_type = jr.as_i(l_type)
    jr.method(fn() {
            let l_size = jr.as_i(jr.alen(jr.get_field(this, "types")))
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            case jr.truth(jr.eq(jr.aget(jr.get_field(this, "types"), jr.get(l_index)), l_type)) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m9__gettypes(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "types")
}

fn c1_m10__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_string_maker = jr.new("StringMaker", [])
        let l_size = jr.as_i(jr.alen(jr.get_field(this, "types")))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.call(l_string_maker, "appendint_1", [jr.aget(jr.get_field(this, "types"), jr.get(l_index))]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "COMMA")])
            Nil
        })
            Nil
        }
    jr.call(l_string_maker, "toString_0", [])
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_types, l_cost] = jargs
    let l_cost = jr.as_i(l_cost)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_size = jr.as_i(jr.call(l_types, "size_0", []))
        let l_type_array = jr.new_array("I", 1, [l_size])
        let l_type_as_integer = jr.cell(jr.JNull)
        let l_type = jr.cell(jr.as_i(jr.JInt(0)))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_type_as_integer, jr.call(l_types, "get_1", [jr.get(l_index)]))
            jr.set(l_type, jr.as_i(jr.call(jr.get(l_type_as_integer), "intValue_0", [])))
            case jr.truth(jr.eq(jr.aget(jr.call(jr.call_static("GeographicMapCellTypeFactory", "getInstance_0", []), "getGeographicMapCellTypeArray_0", []), jr.get(l_type)), jr.JNull)) {
                True -> {
                jr.new("RaceTrackGeographicMapCellType", [l_name, jr.get(l_type), l_cost, jr.JInt(0)])
                Nil
            }
                False -> {
                Nil
            }
            }
            jr.aset(l_type_array, jr.get(l_index), jr.as_i(jr.get(l_type)))
            Nil
        })
            Nil
        }
        jr.set_field(this, "name", l_name)
        jr.set_field(this, "cost", jr.as_i(l_cost))
        jr.set_field(this, "types", l_type_array)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BasicTopViewGeographicMapCellType",
        "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("name", jr.JNull), #("cost", jr.JInt(0)), #("types", jr.JNull)],
        [],
        [
            jr.Method("createType_3", ["String", "int", "int"], True, c1_m5__createtype), 
            jr.Method("isType_1", ["GeographicMapCellType"], False, c1_m7__istype), 
            jr.Method("hasType_1", ["int"], False, c1_m8__hastype), 
            jr.Method("getTypes_0", [], False, c1_m9__gettypes), 
            jr.Method("toString_0", [], False, c1_m10__tostring), 
            jr.Method("jinit_3", ["String", "BasicArrayList", "int"], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

