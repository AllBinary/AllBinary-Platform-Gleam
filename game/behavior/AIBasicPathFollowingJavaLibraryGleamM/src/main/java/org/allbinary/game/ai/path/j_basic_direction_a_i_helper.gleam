// Generated Code Do Not Modify
// package org.allbinary.game.ai.path
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BasicDirectionAIHelper

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__turnai(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame] = jargs
    let l_frame = jr.as_i(l_frame)
        let l_key_direction = jr.cell(jr.as_i(jr.JInt(-1)))
        let l_direction_angle = jr.as_i(jr.call(jr.call(jr.get_field(this, "angleInfo"), "getAngleIncrementInfo_0", []), "getFrameAngle_1", [l_frame]))
        let l_angle = jr.as_s(jr.call(jr.get_field(this, "angleInfo"), "getAngle_0", []))
        let l_degrees = jr.as_i(jr.call_static("Math", "abs_1", [jr.sub(l_direction_angle, jr.to_i(l_angle))]))
        case jr.truth(jr.lt(l_degrees, jr.JInt(180))) {
            True -> {
            case jr.truth(jr.gt(jr.to_i(l_angle), l_direction_angle)) {
                True -> {
                jr.set(l_key_direction, jr.as_i(jr.get_static("MidpCanvas", "LEFT")))
                Nil
            }
                False -> case jr.truth(jr.lt(jr.to_i(l_angle), l_direction_angle)) {
                True -> {
                jr.set(l_key_direction, jr.as_i(jr.get_static("MidpCanvas", "RIGHT")))
                Nil
            }
                False -> Nil
            }
            }
            Nil
        }
            False -> {
            case jr.truth(jr.gt(jr.to_i(l_angle), l_direction_angle)) {
                True -> {
                jr.set(l_key_direction, jr.as_i(jr.get_static("MidpCanvas", "RIGHT")))
                Nil
            }
                False -> case jr.truth(jr.lt(jr.to_i(l_angle), l_direction_angle)) {
                True -> {
                jr.set(l_key_direction, jr.as_i(jr.get_static("MidpCanvas", "LEFT")))
                Nil
            }
                False -> Nil
            }
            }
            Nil
        }
        }
    jr.as_i(jr.get(l_key_direction))
}

fn c1_m5__getaikeypressed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame] = jargs
    jr.method(fn() {
            let l_angle = jr.as_s(jr.to_s(jr.call(jr.call(jr.get_field(this, "angleInfo"), "getAngleIncrementInfo_0", []), "getFrameAngle_1", [jr.call(l_frame, "intValue_0", [])])))
            case jr.truth(jr.ne(jr.call(jr.get_field(this, "angleInfo"), "getAngle_0", []), l_angle)) {
            True -> {
            jr.ret(jr.as_i(jr.call(this, "turnAI_1", [jr.call(l_frame, "intValue_0", [])])))
            Nil
        }
            False -> {
            jr.ret(jr.as_i(jr.get_static("MidpCanvas", "UP")))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m6__getaikeypressedfromdirection(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_direction_data] = jargs
        let l_key_direction = jr.cell(jr.as_i(jr.JInt(-1)))
        let l_angle_increment_info = jr.call(jr.get_field(this, "angleInfo"), "getAngleIncrementInfo_0", [])
        let l_direction_factory = jr.call_static("DirectionFactory", "getInstance_0", [])
        case jr.truth(jr.eq(l_geographic_map_direction_data, jr.get_field(l_direction_factory, "DOWN"))) {
            True -> {
            jr.set(l_key_direction, jr.as_i(jr.call(this, "getAIKeyPressed_1", [jr.get_field(l_angle_increment_info, "DOWN_FRAME")])))
            Nil
        }
            False -> case jr.truth(jr.eq(l_geographic_map_direction_data, jr.get_field(l_direction_factory, "UP"))) {
            True -> {
            jr.set(l_key_direction, jr.as_i(jr.call(this, "getAIKeyPressed_1", [jr.get_field(l_angle_increment_info, "UP_FRAME")])))
            Nil
        }
            False -> case jr.truth(jr.eq(l_geographic_map_direction_data, jr.get_field(l_direction_factory, "LEFT"))) {
            True -> {
            jr.set(l_key_direction, jr.as_i(jr.call(this, "getAIKeyPressed_1", [jr.get_field(l_angle_increment_info, "LEFT_FRAME")])))
            Nil
        }
            False -> case jr.truth(jr.eq(l_geographic_map_direction_data, jr.get_field(l_direction_factory, "RIGHT"))) {
            True -> {
            jr.set(l_key_direction, jr.as_i(jr.call(this, "getAIKeyPressed_1", [jr.get_field(l_angle_increment_info, "RIGHT_FRAME")])))
            Nil
        }
            False -> Nil
        }
        }
        }
        }
    jr.as_i(jr.get(l_key_direction))
}

fn c1_m7__getangleinfop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "angleInfo")
}

fn c1_m8__getname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "name")
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_angle_info] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "name", l_name)
        jr.set_field(this, "angleInfo", l_angle_info)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BasicDirectionAIHelper",
        "org.allbinary.game.ai.path.BasicDirectionAIHelper",
        "Object",
        [],
        False,
        [#("name", jr.JNull), #("angleInfo", jr.JNull)],
        [],
        [
            jr.Method("turnAI_1", ["int"], False, c1_m4__turnai), 
            jr.Method("getAIKeyPressed_1", ["Integer"], False, c1_m5__getaikeypressed), 
            jr.Method("getAIKeyPressedFromDirection_1", ["Direction"], False, c1_m6__getaikeypressedfromdirection), 
            jr.Method("getAngleInfoP_0", [], False, c1_m7__getangleinfop), 
            jr.Method("getName_0", [], False, c1_m8__getname), 
            jr.Method("jinit_2", ["String", "AngleInfo"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

