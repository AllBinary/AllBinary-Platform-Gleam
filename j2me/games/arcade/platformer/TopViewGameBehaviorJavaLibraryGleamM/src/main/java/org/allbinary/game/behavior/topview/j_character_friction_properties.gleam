// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class CharacterFrictionProperties

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__getwater__friction__nominator(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "WATER_FRICTION_NOMINATOR"))
}

fn c1_m6__getair__friction__nominator(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "AIR_FRICTION_NOMINATOR"))
}

fn c1_m7__getcollision__friction__nominator(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "COLLISION_FRICTION_NOMINATOR"))
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_air_friction, l_water_friction, l_collision_friction] = jargs
    let l_air_friction = jr.as_i(l_air_friction)
    let l_water_friction = jr.as_i(l_water_friction)
    let l_collision_friction = jr.as_i(l_collision_friction)
    jr.super_init("FrictionProperties", this, [])
    c1_jfields(this)
        jr.set_field(this, "AIR_FRICTION_NOMINATOR", jr.as_i(jr.sub(jr.call_static("FrictionData", "getFrictionDenominator_0", []), l_air_friction)))
        jr.set_field(this, "COLLISION_FRICTION_NOMINATOR", jr.as_i(jr.sub(jr.call_static("FrictionData", "getFrictionDenominator_0", []), l_collision_friction)))
        jr.set_field(this, "WATER_FRICTION_NOMINATOR", jr.as_i(jr.sub(jr.call_static("FrictionData", "getFrictionDenominator_0", []), l_water_friction)))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "CharacterFrictionProperties",
        "org.allbinary.game.behavior.topview.CharacterFrictionProperties",
        "FrictionProperties",
        [],
        False,
        [#("WATER_FRICTION_NOMINATOR", jr.JInt(0)), #("AIR_FRICTION_NOMINATOR", jr.JInt(0)), #("COLLISION_FRICTION_NOMINATOR", jr.JInt(0))],
        [],
        [
            jr.Method("getWATER_FRICTION_NOMINATOR_0", [], False, c1_m5__getwater__friction__nominator), 
            jr.Method("getAIR_FRICTION_NOMINATOR_0", [], False, c1_m6__getair__friction__nominator), 
            jr.Method("getCOLLISION_FRICTION_NOMINATOR_0", [], False, c1_m7__getcollision__friction__nominator), 
            jr.Method("jinit_3", ["int", "int", "int"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

