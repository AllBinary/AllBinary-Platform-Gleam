// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.platform
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BasicPlatormGeographicMapCellType

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__createtype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type] = jargs
    let l_type = jr.as_i(l_type)
        let l_types = jr.new("BasicArrayListS", [jr.JInt(1)])
        jr.call(l_types, "add_1", [jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [l_type])])
        let l_basic_platorm_geographic_map_cell_type = jr.new("BasicPlatormGeographicMapCellType", [l_types])
    l_basic_platorm_geographic_map_cell_type
}

fn c1_m4__istype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type] = jargs
    jr.call(this, "hasType_1", [jr.call(l_type, "getType_0", [])])
}

fn c1_m5__hastype(this: jr.V, jargs: List(jr.V)) -> jr.V {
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

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_types] = jargs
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
            jr.new("GeographicMapCellType", [jr.get(l_type), jr.JInt(0)])
            jr.aset(l_type_array, jr.get(l_index), jr.as_i(jr.get(l_type)))
            Nil
        })
            Nil
        }
        jr.set_field(this, "types", l_type_array)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BasicPlatormGeographicMapCellType",
        "org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellType",
        "Object",
        [],
        False,
        [#("types", jr.JNull)],
        [],
        [
            jr.Method("createType_1", ["int"], True, c1_m2__createtype), 
            jr.Method("isType_1", ["GeographicMapCellType"], False, c1_m4__istype), 
            jr.Method("hasType_1", ["int"], False, c1_m5__hastype), 
            jr.Method("jinit_1", ["BasicArrayList"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

