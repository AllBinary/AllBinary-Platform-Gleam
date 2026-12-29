// Generated Code Do Not Modify
// package org.allbinary.game.layer.hud.basic
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class LapWidget

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "LAP_STR", jr.JStr("Lap "))
    jr.set_field(this, "OF_STR", jr.JStr(" of "))
    jr.set_field(this, "string", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_lap_info] = jargs
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "delete_2", [jr.JInt(0), jr.call(l_string_buffer, "length_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(this, "LAP_STR")])
        jr.call(l_string_buffer, "appendint_1", [jr.to_i(jr.call(l_lap_info, "getCurrentLap_0", []))])
        jr.call(l_string_buffer, "append_1", [jr.get_field(this, "OF_STR")])
        jr.call(l_string_buffer, "appendint_1", [jr.to_i(jr.call(l_lap_info, "getTotalLaps_0", []))])
        jr.set_field(this, "string", jr.call(l_string_buffer, "toString_0", []))
    jr.JNull
}

fn c1_m6__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call_super("BasicHud", this, "paintString_2", [l_graphics, jr.get_field(this, "string")])
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_location, l_direction, l_basic_color] = jargs
    let l_location = jr.as_i(l_location)
    let l_direction = jr.as_i(l_direction)
        jr.super_init("BasicHud", this, [l_location, l_direction, jr.JInt(2), l_basic_color])
        c1_jfields(this)
        jr.set_inherited(this, "LapWidget", "updateMaxHeight", jr.JInt(15))
        jr.set_inherited(this, "LapWidget", "updateMaxWidth", jr.JInt(40))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "LapWidget",
        "org.allbinary.game.layer.hud.basic.LapWidget",
        "BasicHud",
        [],
        False,
        [#("LAP_STR", jr.JNull), #("OF_STR", jr.JNull), #("string", jr.JNull)],
        [],
        [
            jr.Method("update_1", ["LapInfo"], False, c1_m5__update), 
            jr.Method("paint_1", ["Graphics"], False, c1_m6__paint), 
            jr.Method("jinit_3", ["int", "int", "BasicColor"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

