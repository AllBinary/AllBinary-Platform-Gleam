// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class CustomMapGeneratorBase

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__copymapintocustommap(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m2__getcustommaparray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_INT_ARRAY_ARRAY")
}

fn c1_m3__getcustomtype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_column, l_row, l_current_type] = jargs
    let l_column = jr.as_i(l_column)
    let l_row = jr.as_i(l_row)
    let l_current_type = jr.as_i(l_current_type)
    jr.as_i(jr.JInt(-1))
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "CustomMapGeneratorBase",
        "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBase",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("copyMapIntoCustomMap_0", [], False, c1_m1__copymapintocustommap), 
            jr.Method("getCustomMapArray_0", [], False, c1_m2__getcustommaparray), 
            jr.Method("getCustomType_3", ["int", "int", "int"], False, c1_m3__getcustomtype), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

