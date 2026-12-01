// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RaceTrackGameFeature

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("RaceTrackGameFeature", "MINI_MAP", jr.new("RaceTrackGameFeature", [jr.JStr("Mini Map")]))
    jr.set_static("RaceTrackGameFeature", "AUTO_FINISH_AI", jr.new("RaceTrackGameFeature", [jr.JStr("Auto Finish AI")]))
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
        jr.super_init("GameFeature", this, [l_name])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RaceTrackGameFeature",
        "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGameFeature",
        "GameFeature",
        [],
        False,
        [],
        [#("MINI_MAP", jr.JNull), #("AUTO_FINISH_AI", jr.JNull)],
        [
            jr.Method("jinit_1", ["String"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

