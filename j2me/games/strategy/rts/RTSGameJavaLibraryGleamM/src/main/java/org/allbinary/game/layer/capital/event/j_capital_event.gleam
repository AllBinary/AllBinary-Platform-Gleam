// Generated Code Do Not Modify
// package org.allbinary.game.layer.capital.event
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class CapitalEvent

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.JStr("CapitalEvent: Value: \n")])
        jr.call(l_string_buffer, "appendint_1", [jr.call(this, "getValue_0", [])])
    jr.call(l_string_buffer, "toString_0", [])
}

fn c1_m4__getvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "value"))
}

fn c1_m5__setvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
        jr.set_field(this, "value", jr.as_i(l_value))
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type] = jargs
        jr.super_init("AllBinaryEventObject", this, [l_any_type])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "CapitalEvent",
        "org.allbinary.game.layer.capital.event.CapitalEvent",
        "AllBinaryEventObject",
        [],
        False,
        [#("value", jr.JInt(0))],
        [],
        [
            jr.Method("toString_0", [], False, c1_m3__tostring), 
            jr.Method("getValue_0", [], False, c1_m4__getvalue), 
            jr.Method("setValue_1", ["int"], False, c1_m5__setvalue), 
            jr.Method("jinit_1", ["Object"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

