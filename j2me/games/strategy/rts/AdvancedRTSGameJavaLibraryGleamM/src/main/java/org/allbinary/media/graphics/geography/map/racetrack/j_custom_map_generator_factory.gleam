// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class CustomMapGeneratorFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_race_track_geographic_map] = jargs
    jr.new("CustomMapGenerator", [l_race_track_geographic_map])
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("CustomMapGeneratorBaseFactory", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "CustomMapGeneratorFactory",
        "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorFactory",
        "CustomMapGeneratorBaseFactory",
        [],
        False,
        [],
        [],
        [
            jr.Method("create_1", ["RaceTrackGeographicMap"], False, c1_m1__create), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

