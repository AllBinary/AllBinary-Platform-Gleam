// Generated Code Do Not Modify
// package org.allbinary.game.layer.hud.basic
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class VelocityWidget

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "KILOMETERS_PER_HOUR_STR", jr.array_of("C", [jr.JChar(32), jr.JChar(107), jr.JChar(109), jr.JChar(47), jr.JChar(104)]))
    jr.set_field(this, "totalChars", jr.as_i(jr.alen(jr.get_field(this, "KILOMETERS_PER_HOUR_STR"))))
    jr.set_field(this, "string", jr.get_field(jr.call_static("PrimitiveLongSingleton", "getInstance_0", []), "ZERO"))
    jr.set_field(this, "totalDigits", jr.as_i(jr.JInt(1)))
    jr.set_field(this, "offset", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "offset2", jr.as_i(jr.JInt(0)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m12__updatemeasurement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        let l_font = jr.call(l_graphics, "getFont_0", [])
        jr.set_inherited(this, "VelocityWidget", "updateMaxWidth", jr.mul(jr.call(l_font, "getSize_0", []), jr.add(jr.add(jr.JInt(5), jr.call(jr.call_static("MathUtil", "getInstance_0", []), "getTotalDigits_1", [jr.get_field(this, "powerOfTenVelocity")])), jr.JInt(1))))
        jr.call_super("BasicHud", this, "updateMeasurement_1", [l_graphics])
        jr.set_field(this, "offset", jr.as_i(jr.add(jr.call_static("MyFontProcessor", "defaultStringWidth_2", [l_font, jr.call(jr.get_field(this, "primitiveLongUtil"), "getMaxDigits_0", [])]), jr.call_static("MyFontProcessor", "defaultStringWidth_2", [l_font, jr.JInt(2)]))))
        jr.set_field(this, "offset2", jr.as_i(jr.sub(jr.sub(jr.get_field(this, "offset"), jr.call_static("MyFontProcessor", "defaultStringWidth_2", [l_font, jr.get_field(this, "totalDigits")])), jr.call_static("MyFontProcessor", "defaultStringWidth_2", [l_font, jr.JInt(2)]))))
    jr.JNull
}

fn c1_m13__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "velocity"))
}

fn c1_m14__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
        jr.call(this, "set_1", [jr.add(jr.get_field(this, "velocity"), l_value)])
    jr.JNull
}

fn c1_m15__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
        let l_last_velocity = jr.as_i(jr.get_field(this, "velocity"))
        jr.set_field(this, "velocity", jr.as_i(l_value))
        case jr.truth(jr.gt(jr.get_field(this, "velocity"), jr.get_field(this, "maxVelocity"))) {
            True -> {
            jr.set_field(this, "velocity", jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.ne(l_last_velocity, jr.get_field(this, "velocity"))) {
            True -> {
            jr.set_field(this, "string", jr.call(jr.get_field(this, "primitiveLongUtil"), "getCharArray_1", [jr.mul(jr.get_field(this, "velocity"), jr.JInt(18))]))
            case jr.truth(jr.call(jr.call_static("OpenGLFeatureUtil", "getInstance_0", []), "isAnyThreed_0", [])) {
                True -> {
                jr.set_field(this, "totalDigits", jr.as_i(jr.add(jr.call(jr.get_field(this, "primitiveLongUtil"), "getCurrentTotalDigits_0", []), jr.JInt(1))))
                Nil
            }
                False -> {
                jr.set_field(this, "totalDigits", jr.as_i(jr.call(jr.get_field(this, "primitiveLongUtil"), "getCurrentTotalDigits_0", [])))
                Nil
            }
            }
            jr.set_inherited(this, "VelocityWidget", "myFontProcessor", jr.get_inherited(this, "VelocityWidget", "updateMyFontProcessor"))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m16__reduce(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_i(l_value)
        jr.call(this, "set_1", [jr.sub(jr.get_field(this, "velocity"), l_value)])
    jr.JNull
}

fn c1_m17__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call_super("BasicHud", this, "paintDXY_9", [l_graphics, jr.get_field(this, "string"), jr.JInt(0), jr.get_field(this, "totalDigits"), jr.get_field(this, "KILOMETERS_PER_HOUR_STR"), jr.JInt(0), jr.get_field(this, "totalChars"), jr.get_field(this, "offset2"), jr.get_field(this, "offset")])
    jr.JNull
}

fn c1_jinit11(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_power_of_ten_velocity, l_location, l_direction, l_basic_color] = jargs
    let l_power_of_ten_velocity = jr.as_i(l_power_of_ten_velocity)
    let l_location = jr.as_i(l_location)
    let l_direction = jr.as_i(l_direction)
        jr.super_init("BasicHud", this, [l_location, l_direction, jr.JInt(2), l_basic_color])
        c1_jfields(this)
        jr.set_field(this, "powerOfTenVelocity", jr.as_i(l_power_of_ten_velocity))
        jr.set_field(this, "maxVelocity", jr.as_i(l_power_of_ten_velocity))
        jr.set_field(this, "velocity", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "primitiveLongUtil", jr.call_static("PrimitiveLongUtil", "createPowerOfTen_1", [l_power_of_ten_velocity]))
        jr.set_inherited(this, "VelocityWidget", "updateMaxHeight", jr.JInt(14))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "VelocityWidget",
        "org.allbinary.game.layer.hud.basic.VelocityWidget",
        "BasicHud",
        [],
        False,
        [#("KILOMETERS_PER_HOUR_STR", jr.JNull), #("totalChars", jr.JInt(0)), #("velocity", jr.JInt(0)), #("maxVelocity", jr.JInt(0)), #("string", jr.JNull), #("totalDigits", jr.JInt(0)), #("powerOfTenVelocity", jr.JInt(0)), #("primitiveLongUtil", jr.JNull), #("offset", jr.JInt(0)), #("offset2", jr.JInt(0))],
        [],
        [
            jr.Method("updateMeasurement_1", ["Graphics"], False, c1_m12__updatemeasurement), 
            jr.Method("get_0", [], False, c1_m13__get), 
            jr.Method("add_1", ["int"], False, c1_m14__add), 
            jr.Method("set_1", ["int"], False, c1_m15__set), 
            jr.Method("reduce_1", ["int"], False, c1_m16__reduce), 
            jr.Method("paint_1", ["Graphics"], False, c1_m17__paint), 
            jr.Method("jinit_4", ["int", "int", "int", "BasicColor"], False, c1_jinit11)],
        c1_jfields,
        c1_jclinit,
    )
}

