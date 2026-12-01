// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RaceTrackFrictionProperties

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__getroadfrictionnominator(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "ROAD_FRICTION_NOMINATOR"))
}

fn c1_m5__getgroundfrictionnominator(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "GROUND_FRICTION_NOMINATOR"))
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_road_friction, l_ground_friction] = jargs
    let l_road_friction = jr.as_i(l_road_friction)
    let l_ground_friction = jr.as_i(l_ground_friction)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "ROAD_FRICTION_NOMINATOR", jr.as_i(jr.sub(jr.call_static("FrictionData", "getFrictionDenominator_0", []), l_road_friction)))
        jr.set_field(this, "GROUND_FRICTION_NOMINATOR", jr.as_i(jr.sub(jr.call_static("FrictionData", "getFrictionDenominator_0", []), l_ground_friction)))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RaceTrackFrictionProperties",
        "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties",
        "Object",
        [],
        False,
        [#("ROAD_FRICTION_NOMINATOR", jr.JInt(0)), #("GROUND_FRICTION_NOMINATOR", jr.JInt(0))],
        [],
        [
            jr.Method("getRoadFrictionNominator_0", [], False, c1_m4__getroadfrictionnominator), 
            jr.Method("getGroundFrictionNominator_0", [], False, c1_m5__getgroundfrictionnominator), 
            jr.Method("jinit_2", ["int", "int"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

