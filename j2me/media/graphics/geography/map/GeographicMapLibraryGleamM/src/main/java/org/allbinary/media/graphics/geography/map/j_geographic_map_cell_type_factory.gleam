// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeographicMapCellTypeFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "geographicMapCellTypeArray", jr.new_array("L", 1, [jr.JInt(512)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GeographicMapCellTypeFactory", "instance", jr.new("GeographicMapCellTypeFactory", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GeographicMapCellTypeFactory", "instance")
}

fn c1_m5__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type] = jargs
    let l_type = jr.as_i(l_type)
    jr.aget(jr.get_field(this, "geographicMapCellTypeArray"), l_type)
}

fn c1_m6__getgeographicmapcelltypearray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "geographicMapCellTypeArray")
}

fn c1_m7__getstarttype(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m8__getendtype(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m9__getemptytype(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m10__ispath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell_type] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeographicMapCellTypeFactory",
        "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("geographicMapCellTypeArray", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("get_1", ["int"], False, c1_m5__get), 
            jr.Method("getGeographicMapCellTypeArray_0", [], False, c1_m6__getgeographicmapcelltypearray), 
            jr.Method("getStartType_0", [], False, c1_m7__getstarttype), 
            jr.Method("getEndType_0", [], False, c1_m8__getendtype), 
            jr.Method("getEmptyType_0", [], False, c1_m9__getemptytype), 
            jr.Method("isPath_1", ["GeographicMapCellType"], False, c1_m10__ispath), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

