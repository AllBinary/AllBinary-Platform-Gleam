// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RaceTrackInfo

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m10__getid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "id")
}

fn c1_m11__setid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
        jr.set_field(this, "id", l_id)
    jr.JNull
}

fn c1_m12__getname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "name")
}

fn c1_m13__setname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
        jr.set_field(this, "name", l_name)
    jr.JNull
}

fn c1_m14__getqualifytime(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "qualifyTime"))
}

fn c1_m15__setqualifytime(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_qualify_time] = jargs
    let l_qualify_time = jr.as_i(l_qualify_time)
        jr.set_field(this, "qualifyTime", jr.as_i(l_qualify_time))
    jr.JNull
}

fn c1_m16__getworstcontinueposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "worstContinuePosition"))
}

fn c1_m17__setworstcontinueposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_worst_continue_position] = jargs
    let l_worst_continue_position = jr.as_i(l_worst_continue_position)
        jr.set_field(this, "worstContinuePosition", jr.as_i(l_worst_continue_position))
    jr.JNull
}

fn c1_m18__gettotallaps(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "totalLaps"))
}

fn c1_m19__settotallaps(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_total_laps] = jargs
    let l_total_laps = jr.as_i(l_total_laps)
        jr.set_field(this, "totalLaps", jr.as_i(l_total_laps))
    jr.JNull
}

fn c1_m20__getforegroundbasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "foregroundBasicColor")
}

fn c1_m21__setforegroundbasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_foreground_basic_color] = jargs
        jr.set_field(this, "foregroundBasicColor", l_foreground_basic_color)
    jr.JNull
}

fn c1_m22__getbackgroundbasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "backgroundBasicColor")
}

fn c1_m23__setbackgroundbasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_background_basic_color] = jargs
        jr.set_field(this, "backgroundBasicColor", l_background_basic_color)
    jr.JNull
}

fn c1_m24__getracetrackfrictionproperties(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "raceTrackFrictionProperties")
}

fn c1_m25__setracetrackfrictionproperties(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_race_track_friction_properties] = jargs
        jr.set_field(this, "raceTrackFrictionProperties", l_race_track_friction_properties)
    jr.JNull
}

fn c1_jinit9(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_name, l_race_track_friction_properties, l_foreground_basic_color, l_background_basic_color, l_qualify_time, l_worst_continue_position, l_total_laps] = jargs
    let l_qualify_time = jr.as_i(l_qualify_time)
    let l_worst_continue_position = jr.as_i(l_worst_continue_position)
    let l_total_laps = jr.as_i(l_total_laps)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "id", l_id)
        jr.set_field(this, "name", l_name)
        jr.set_field(this, "raceTrackFrictionProperties", l_race_track_friction_properties)
        jr.set_field(this, "backgroundBasicColor", l_background_basic_color)
        jr.set_field(this, "foregroundBasicColor", l_foreground_basic_color)
        jr.set_field(this, "qualifyTime", jr.as_i(l_qualify_time))
        jr.set_field(this, "worstContinuePosition", jr.as_i(l_worst_continue_position))
        jr.set_field(this, "totalLaps", jr.as_i(l_total_laps))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RaceTrackInfo",
        "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo",
        "Object",
        [],
        False,
        [#("id", jr.JNull), #("name", jr.JNull), #("raceTrackFrictionProperties", jr.JNull), #("foregroundBasicColor", jr.JNull), #("backgroundBasicColor", jr.JNull), #("qualifyTime", jr.JInt(0)), #("worstContinuePosition", jr.JInt(0)), #("totalLaps", jr.JInt(0))],
        [],
        [
            jr.Method("getId_0", [], False, c1_m10__getid), 
            jr.Method("setId_1", ["Integer"], False, c1_m11__setid), 
            jr.Method("getName_0", [], False, c1_m12__getname), 
            jr.Method("setName_1", ["String"], False, c1_m13__setname), 
            jr.Method("getQualifyTime_0", [], False, c1_m14__getqualifytime), 
            jr.Method("setQualifyTime_1", ["int"], False, c1_m15__setqualifytime), 
            jr.Method("getWorstContinuePosition_0", [], False, c1_m16__getworstcontinueposition), 
            jr.Method("setWorstContinuePosition_1", ["int"], False, c1_m17__setworstcontinueposition), 
            jr.Method("getTotalLaps_0", [], False, c1_m18__gettotallaps), 
            jr.Method("setTotalLaps_1", ["int"], False, c1_m19__settotallaps), 
            jr.Method("getForegroundBasicColor_0", [], False, c1_m20__getforegroundbasiccolor), 
            jr.Method("setForegroundBasicColor_1", ["BasicColor"], False, c1_m21__setforegroundbasiccolor), 
            jr.Method("getBackgroundBasicColor_0", [], False, c1_m22__getbackgroundbasiccolor), 
            jr.Method("setBackgroundBasicColor_1", ["BasicColor"], False, c1_m23__setbackgroundbasiccolor), 
            jr.Method("getRaceTrackFrictionProperties_0", [], False, c1_m24__getracetrackfrictionproperties), 
            jr.Method("setRaceTrackFrictionProperties_1", ["RaceTrackFrictionProperties"], False, c1_m25__setracetrackfrictionproperties), 
            jr.Method("jinit_8", ["Integer", "String", "RaceTrackFrictionProperties", "BasicColor", "BasicColor", "int", "int", "int"], False, c1_jinit9)],
        c1_jfields,
        c1_jclinit,
    )
}

