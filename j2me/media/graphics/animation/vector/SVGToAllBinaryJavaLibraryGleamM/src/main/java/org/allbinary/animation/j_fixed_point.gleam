// Generated Code Do Not Modify
// package org.allbinary.animation
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class FixedPoint

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "ONE", jr.as_i(jr.shl(jr.JInt(1), jr.JInt(16))))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("FixedPoint", "instance", jr.new("FixedPoint", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("FixedPoint", "instance")
}

fn c1_m4__tofixed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_val] = jargs
    let l_val = jr.as_d(l_val)
    jr.as_i(jr.to_i(jr.mul(l_val, jr.JDouble(65536.0))))
}

fn c1_m5__tofixed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_val] = jargs
    let l_val = jr.as_f(l_val)
    jr.as_i(jr.to_i(jr.mul(l_val, jr.JFloat(65536.0))))
}

fn c1_m6__mul(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_a, l_b] = jargs
    let l_a = jr.as_i(l_a)
    let l_b = jr.as_i(l_b)
    jr.as_i(jr.to_i(jr.shr(jr.mul(jr.to_j(l_a), jr.to_j(l_b)), jr.JInt(16))))
}

fn c1_m7__div(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_a, l_b] = jargs
    let l_a = jr.as_i(l_a)
    let l_b = jr.as_i(l_b)
    jr.as_i(jr.to_i(jr.div(jr.shl(jr.to_j(l_a), jr.JInt(16)), jr.to_j(l_b))))
}

fn c1_m8__toint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_fixed] = jargs
    let l_fixed = jr.as_i(l_fixed)
    jr.as_i(jr.shr(l_fixed, jr.JInt(16)))
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "FixedPoint",
        "org.allbinary.animation.FixedPoint",
        "Object",
        [],
        False,
        [#("ONE", jr.JInt(0))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("toFixed_1", ["double"], False, c1_m4__tofixed), 
            jr.Method("toFixed_1", ["float"], False, c1_m5__tofixed), 
            jr.Method("mul_2", ["int", "int"], False, c1_m6__mul), 
            jr.Method("div_2", ["int", "int"], False, c1_m7__div), 
            jr.Method("toInt_1", ["int"], False, c1_m8__toint), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

