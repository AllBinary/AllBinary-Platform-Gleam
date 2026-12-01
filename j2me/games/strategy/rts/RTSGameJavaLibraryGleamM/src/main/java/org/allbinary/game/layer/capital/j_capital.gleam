// Generated Code Do Not Modify
// package org.allbinary.game.layer.capital
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class Capital

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__gettotalmoney(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "value"))
}

fn c1_m4__removemoney(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_points] = jargs
    let l_points = jr.as_i(l_points)
        jr.compound(fn() { jr.get_field(this, "value") }, fn(jv) { jr.sub(jv, l_points) }, fn(jv) { jr.set_field(this, "value", jv) })
    jr.JNull
}

fn c1_m5__addmoney(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_points] = jargs
    let l_points = jr.as_i(l_points)
        jr.compound(fn() { jr.get_field(this, "value") }, fn(jv) { jr.add(jv, l_points) }, fn(jv) { jr.set_field(this, "value", jv) })
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "Capital",
        "org.allbinary.game.layer.capital.Capital",
        "Object",
        [],
        False,
        [#("value", jr.JInt(0))],
        [],
        [
            jr.Method("getTotalMoney_0", [], False, c1_m3__gettotalmoney), 
            jr.Method("removeMoney_1", ["int"], False, c1_m4__removemoney), 
            jr.Method("addMoney_1", ["int"], False, c1_m5__addmoney), 
            jr.Method("jinit_0", [], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

