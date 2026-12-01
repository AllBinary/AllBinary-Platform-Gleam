// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class TopViewGameLayerBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "isJumpAction", jr.JBool(True))
    jr.set_field(this, "isJumpOver", jr.JBool(False))
    jr.set_field(this, "isFallingWithoutJumpAttempt", jr.JBool(False))
    jr.set_field(this, "gravityActionIndex", jr.as_i(jr.JInt(0)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m7__gravity(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_field(this, "gravityActionIndex"), jr.JInt(0))) {
            True -> {
            jr.incr(fn() { jr.get_field(this, "gravityActionIndex") }, fn(jv) { jr.set_field(this, "gravityActionIndex", jv) }, 1, True)
            jr.set_field(this, "isFallingWithoutJumpAttempt", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m8__land(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_velocity_properties] = jargs
        jr.call(jr.call(l_velocity_properties, "getVelocityYBasicDecimalP_0", []), "setint_1", [jr.JInt(0)])
        jr.call(this, "landReset_0", [])
    jr.JNull
}

fn c1_m9__landreset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "gravityActionIndex", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "isFallingWithoutJumpAttempt", jr.JBool(False))
        jr.set_field(this, "isJumpAction", jr.JBool(True))
        jr.set_field(this, "isJumpOver", jr.JBool(False))
    jr.JNull
}

fn c1_m10__up(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_velocity_properties, l_acceleration, l_jump_behavior, l_acceleration_multiplier] = jargs
    let l_acceleration_multiplier = jr.as_i(l_acceleration_multiplier)
        case jr.truth(jr.not(jr.get_field(this, "isJumpOver"))) {
            True -> {
            case jr.truth(jr.lt(jr.get_field(this, "gravityActionIndex"), jr.get_field(this, "maxGravityActionIndex"))) {
                True -> {
                let l_acceleration2 = jr.as_i(jr.mul(jr.neg(jr.call(l_acceleration, "getForward_0", [])), l_acceleration_multiplier))
                jr.call(jr.call(l_velocity_properties, "getVelocityYBasicDecimalP_0", []), "addint_1", [l_acceleration2])
                jr.call(l_velocity_properties, "limitXYToForwardAndReverseMaxVelocity_0", [])
                jr.incr(fn() { jr.get_field(this, "gravityActionIndex") }, fn(jv) { jr.set_field(this, "gravityActionIndex", jv) }, 1, True)
                Nil
            }
                False -> {
                Nil
            }
            }
            Nil
        }
            False -> {
            Nil
        }
        }
        case jr.truth(jr.get_field(this, "isJumpAction")) {
            True -> {
            jr.call(l_jump_behavior, "process_0", [])
            jr.set_field(this, "isJumpAction", jr.JBool(False))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m11__inputframes(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_velocity_properties] = jargs
        case jr.truth(case jr.truth(jr.gt(jr.get_field(this, "gravityActionIndex"), jr.JInt(0))) { True -> jr.gt(jr.call(jr.call(l_velocity_properties, "getVelocityYBasicDecimalP_0", []), "getUnscaled_0", []), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "isJumpOver", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_max_gravity_action_index] = jargs
    let l_max_gravity_action_index = jr.as_i(l_max_gravity_action_index)
    jr.super_init("GameLayerBehavior", this, [])
    c1_jfields(this)
        jr.set_field(this, "maxGravityActionIndex", jr.as_i(l_max_gravity_action_index))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "TopViewGameLayerBehavior",
        "org.allbinary.game.behavior.topview.TopViewGameLayerBehavior",
        "GameLayerBehavior",
        [],
        False,
        [#("maxGravityActionIndex", jr.JInt(0)), #("isJumpAction", jr.JBool(False)), #("isJumpOver", jr.JBool(False)), #("isFallingWithoutJumpAttempt", jr.JBool(False)), #("gravityActionIndex", jr.JInt(0))],
        [],
        [
            jr.Method("gravity_0", [], False, c1_m7__gravity), 
            jr.Method("land_1", ["VelocityProperties"], False, c1_m8__land), 
            jr.Method("landReset_0", [], False, c1_m9__landreset), 
            jr.Method("up_4", ["VelocityProperties", "BasicAccelerationProperties", "InitialJumpBehavior", "int"], False, c1_m10__up), 
            jr.Method("inputFrames_1", ["VelocityProperties"], False, c1_m11__inputframes), 
            jr.Method("jinit_1", ["int"], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

