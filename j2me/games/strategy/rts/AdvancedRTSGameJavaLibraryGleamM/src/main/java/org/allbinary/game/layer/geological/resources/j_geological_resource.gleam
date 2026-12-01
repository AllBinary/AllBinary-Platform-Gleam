// Generated Code Do Not Modify
// package org.allbinary.game.layer.geological.resources
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeologicalResource

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "setTotal_1", [jr.get_field(this, "initTotal")])
    jr.JNull
}

fn c1_m5__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
        let l_max = jr.as_i(jr.get_static("Integer", "MAX_VALUE"))
        case jr.truth(jr.gt(jr.add(jr.call(this, "getTotal_0", []), l_value), l_max)) {
            True -> {
            jr.call(this, "setTotal_1", [l_max])
            Nil
        }
            False -> {
            jr.call(this, "setTotal_1", [jr.add(jr.call(this, "getTotal_0", []), l_value)])
            Nil
        }
        }
    jr.JNull
}

fn c1_m6__remove(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
        case jr.truth(jr.lt(jr.sub(jr.call(this, "getTotal_0", []), l_value), jr.JInt(0))) {
            True -> {
            jr.call(this, "setTotal_1", [jr.JInt(0)])
            Nil
        }
            False -> {
            jr.call(this, "setTotal_1", [jr.sub(jr.call(this, "getTotal_0", []), l_value)])
            Nil
        }
        }
    jr.JNull
}

fn c1_m7__gettotal(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "total"))
}

fn c1_m8__settotal(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_total] = jargs
    let l_total = jr.as_i(l_total)
        jr.set_field(this, "total", jr.as_i(l_total))
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_init_total] = jargs
    let l_init_total = jr.as_i(l_init_total)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "initTotal", jr.as_i(l_init_total))
        jr.call(this, "init_0", [])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeologicalResource",
        "org.allbinary.game.layer.geological.resources.GeologicalResource",
        "Object",
        [],
        False,
        [#("total", jr.JInt(0)), #("initTotal", jr.JInt(0))],
        [],
        [
            jr.Method("init_0", [], False, c1_m4__init), 
            jr.Method("add_1", ["int"], False, c1_m5__add), 
            jr.Method("remove_1", ["int"], False, c1_m6__remove), 
            jr.Method("getTotal_0", [], False, c1_m7__gettotal), 
            jr.Method("setTotal_1", ["int"], False, c1_m8__settotal), 
            jr.Method("jinit_1", ["int"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

