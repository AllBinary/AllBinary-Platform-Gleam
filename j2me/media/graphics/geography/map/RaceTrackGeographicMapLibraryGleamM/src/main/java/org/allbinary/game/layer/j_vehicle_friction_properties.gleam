// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class VehicleFrictionProperties

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m6__gettirefrictionnominator(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "TIRE_FRICTION_NOMINATOR"))
}

fn c1_m7__getbrakefrictionnominator(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "BRAKE_FRICTION_NOMINATOR"))
}

fn c1_m8__getairfrictionnominator(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "AIR_FRICTION_NOMINATOR"))
}

fn c1_m9__getcrashfrictionnominator(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "CRASH_FRICTION_NOMINATOR"))
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tire_friction, l_brake_friction, l_air_friction, l_crash_friction] = jargs
    let l_tire_friction = jr.as_i(l_tire_friction)
    let l_brake_friction = jr.as_i(l_brake_friction)
    let l_air_friction = jr.as_i(l_air_friction)
    let l_crash_friction = jr.as_i(l_crash_friction)
    jr.super_init("FrictionProperties", this, [])
    c1_jfields(this)
        jr.set_field(this, "TIRE_FRICTION_NOMINATOR", jr.as_i(jr.sub(jr.call_static("FrictionData", "getFrictionDenominator_0", []), l_tire_friction)))
        jr.set_field(this, "BRAKE_FRICTION_NOMINATOR", jr.as_i(jr.sub(jr.call_static("FrictionData", "getFrictionDenominator_0", []), l_brake_friction)))
        jr.set_field(this, "AIR_FRICTION_NOMINATOR", jr.as_i(jr.sub(jr.call_static("FrictionData", "getFrictionDenominator_0", []), l_air_friction)))
        jr.set_field(this, "CRASH_FRICTION_NOMINATOR", jr.as_i(jr.sub(jr.call_static("FrictionData", "getFrictionDenominator_0", []), l_crash_friction)))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "VehicleFrictionProperties",
        "org.allbinary.game.layer.VehicleFrictionProperties",
        "FrictionProperties",
        [],
        False,
        [#("TIRE_FRICTION_NOMINATOR", jr.JInt(0)), #("BRAKE_FRICTION_NOMINATOR", jr.JInt(0)), #("AIR_FRICTION_NOMINATOR", jr.JInt(0)), #("CRASH_FRICTION_NOMINATOR", jr.JInt(0))],
        [],
        [
            jr.Method("getTireFrictionNominator_0", [], False, c1_m6__gettirefrictionnominator), 
            jr.Method("getBrakeFrictionNominator_0", [], False, c1_m7__getbrakefrictionnominator), 
            jr.Method("getAirFrictionNominator_0", [], False, c1_m8__getairfrictionnominator), 
            jr.Method("getCrashFrictionNominator_0", [], False, c1_m9__getcrashfrictionnominator), 
            jr.Method("jinit_4", ["int", "int", "int", "int"], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

