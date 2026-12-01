// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RaceTrackGeographicMapCellType

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__gettravelcost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "travelCost"))
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_type, l_travel_cost, l_reset] = jargs
    let l_type = jr.as_i(l_type)
    let l_travel_cost = jr.as_i(l_travel_cost)
    let l_reset = jr.as_i(l_reset)
        jr.super_init("GeographicMapCellType", this, [l_type, l_reset])
        c1_jfields(this)
        jr.set_field(this, "name", l_name)
        jr.set_field(this, "travelCost", jr.as_i(l_travel_cost))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RaceTrackGeographicMapCellType",
        "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType",
        "GeographicMapCellType",
        [],
        False,
        [#("name", jr.JNull), #("travelCost", jr.JInt(0))],
        [],
        [
            jr.Method("getTravelCost_0", [], False, c1_m4__gettravelcost), 
            jr.Method("jinit_4", ["String", "int", "int", "int"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

