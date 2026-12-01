// Generated Code Do Not Modify
// package org.allbinary.game.layer.hud.basic
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PositionWidget

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "positionString", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "position"))
}

fn c1_m5__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_position] = jargs
    let l_position = jr.as_i(l_position)
        jr.set_field(this, "position", jr.as_i(l_position))
        jr.set_field(this, "positionString", jr.call_static("PositionWidget", "toString_1", [jr.call(this, "get_0", [])]))
    jr.JNull
}

fn c1_m6__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call_super("BasicHud", this, "paintString_2", [l_graphics, jr.get_field(this, "positionString")])
    jr.JNull
}

fn c1_m7__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_position] = jargs
    let l_position = jr.as_i(l_position)
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call_static("Integer", "toString_1", [l_position])])
        case jr.truth(jr.eq(l_position, jr.JInt(1))) {
            True -> {
            jr.call(l_string_buffer, "append_1", [jr.JStr("st")])
            Nil
        }
            False -> case jr.truth(jr.eq(l_position, jr.JInt(2))) {
            True -> {
            jr.call(l_string_buffer, "append_1", [jr.JStr("nd")])
            Nil
        }
            False -> case jr.truth(jr.eq(l_position, jr.JInt(3))) {
            True -> {
            jr.call(l_string_buffer, "append_1", [jr.JStr("rd")])
            Nil
        }
            False -> {
            jr.call(l_string_buffer, "append_1", [jr.JStr("th")])
            Nil
        }
        }
        }
        }
    jr.call(l_string_buffer, "toString_0", [])
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_position, l_location, l_direction, l_basic_color] = jargs
    let l_position = jr.as_i(l_position)
    let l_location = jr.as_i(l_location)
    let l_direction = jr.as_i(l_direction)
        jr.super_init("BasicHud", this, [l_location, l_direction, jr.JInt(2), l_basic_color])
        c1_jfields(this)
        jr.set_inherited(this, "PositionWidget", "updateMaxHeight", jr.JInt(10))
        jr.set_inherited(this, "PositionWidget", "updateMaxWidth", jr.JInt(40))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PositionWidget",
        "org.allbinary.game.layer.hud.basic.PositionWidget",
        "BasicHud",
        [],
        False,
        [#("position", jr.JInt(0)), #("positionString", jr.JNull)],
        [],
        [
            jr.Method("get_0", [], False, c1_m4__get), 
            jr.Method("set_1", ["int"], False, c1_m5__set), 
            jr.Method("paint_1", ["Graphics"], False, c1_m6__paint), 
            jr.Method("toString_1", ["int"], True, c1_m7__tostring), 
            jr.Method("jinit_4", ["int", "int", "int", "BasicColor"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

