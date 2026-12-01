// Generated Code Do Not Modify
// package org.allbinary.game.layer.capital
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class HudCapital

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__removemoney(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_points] = jargs
    let l_points = jr.as_i(l_points)
        jr.call_super("Capital", this, "removeMoney_1", [l_points])
        jr.call(jr.get_field(this, "capitalGraphic"), "reduce_1", [l_points])
    jr.JNull
}

fn c1_m4__gettotalmoney(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "capitalGraphic"), "get_0", []))
}

fn c1_m5__addmoney(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_points] = jargs
    let l_points = jr.as_i(l_points)
        jr.call_super("Capital", this, "addMoney_1", [l_points])
        jr.call(jr.get_field(this, "capitalGraphic"), "add_1", [l_points])
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_money_graphic] = jargs
    jr.super_init("Capital", this, [])
    c1_jfields(this)
        jr.set_field(this, "capitalGraphic", l_money_graphic)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "HudCapital",
        "org.allbinary.game.layer.capital.HudCapital",
        "Capital",
        [],
        False,
        [#("capitalGraphic", jr.JNull)],
        [],
        [
            jr.Method("removeMoney_1", ["int"], False, c1_m3__removemoney), 
            jr.Method("getTotalMoney_0", [], False, c1_m4__gettotalmoney), 
            jr.Method("addMoney_1", ["int"], False, c1_m5__addmoney), 
            jr.Method("jinit_1", ["NumberStringHud"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

