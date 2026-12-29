// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class FinalPositionRaceTrackFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("FinalPositionRaceTrackFactory", "CLASS_LOCK_OBJECT", jr.new("SynchObject", []))
    jr.set_static("FinalPositionRaceTrackFactory", "index", jr.as_i(jr.get_static("FinalPositionRaceTrackFactory", "FIRST_POSITION")))
    jr.JNull
}

fn c1_m5__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            {
            jr.ret(jr.as_i(jr.incr(fn() { jr.get_static("FinalPositionRaceTrackFactory", "index") }, fn(jv) { jr.set_static("FinalPositionRaceTrackFactory", "index", jv) }, 1, True)))
            Nil
        }
        jr.JNull
    })
}

fn c1_m6__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        {
            jr.set_static("FinalPositionRaceTrackFactory", "index", jr.as_i(jr.get_static("FinalPositionRaceTrackFactory", "FIRST_POSITION")))
            Nil
        }
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "FinalPositionRaceTrackFactory",
        "org.allbinary.media.graphics.geography.map.racetrack.FinalPositionRaceTrackFactory",
        "Object",
        [],
        False,
        [],
        [#("CLASS_LOCK_OBJECT", jr.JNull), #("FIRST_POSITION", jr.as_i(jr.JInt(1))), #("index", jr.JInt(0))],
        [
            jr.Method("getInstance_0", [], True, c1_m5__getinstance), 
            jr.Method("reset_0", [], True, c1_m6__reset), 
            jr.Method("jinit_0", [], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

