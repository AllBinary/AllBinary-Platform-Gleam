// Generated Code Do Not Modify
// package org.allbinary.game.layer.hud
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class LapInfo

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("LapInfo", "NULL_LAP_INFO", jr.new("LapInfo", [jr.JInt(-1)]))
    jr.JNull
}

fn c1_m5__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.incr(fn() { jr.get_field(this, "numberOfLaps") }, fn(jv) { jr.set_field(this, "numberOfLaps", jv) }, 1, True)
    jr.JNull
}

fn c1_m6__getcurrentlap(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "numberOfLaps"))
}

fn c1_m7__gettotallaps(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "totalLaps"))
}

fn c1_m8__isdone(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.ge(jr.get_field(this, "numberOfLaps"), jr.get_field(this, "totalLaps"))) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m9__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.JStr("isDone: ")])
        jr.call(l_string_buffer, "appendboolean_1", [jr.call(this, "isDone_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" CurrentLap: ")])
        jr.call(l_string_buffer, "appendint_1", [jr.call(this, "getCurrentLap_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Total Laps: ")])
        jr.call(l_string_buffer, "appendint_1", [jr.call(this, "getTotalLaps_0", [])])
    jr.call(l_string_buffer, "toString_0", [])
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_total_laps] = jargs
    let l_total_laps = jr.as_i(l_total_laps)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "totalLaps", jr.as_i(l_total_laps))
        jr.set_field(this, "numberOfLaps", jr.as_i(jr.JInt(1)))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "LapInfo",
        "org.allbinary.game.layer.hud.LapInfo",
        "Object",
        [],
        False,
        [#("numberOfLaps", jr.JInt(0)), #("totalLaps", jr.JInt(0))],
        [#("NULL_LAP_INFO", jr.JNull)],
        [
            jr.Method("add_0", [], False, c1_m5__add), 
            jr.Method("getCurrentLap_0", [], False, c1_m6__getcurrentlap), 
            jr.Method("getTotalLaps_0", [], False, c1_m7__gettotallaps), 
            jr.Method("isDone_0", [], False, c1_m8__isdone), 
            jr.Method("toString_0", [], False, c1_m9__tostring), 
            jr.Method("jinit_1", ["int"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

