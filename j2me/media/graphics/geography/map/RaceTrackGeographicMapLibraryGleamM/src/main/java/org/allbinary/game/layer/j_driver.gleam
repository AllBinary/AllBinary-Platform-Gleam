// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class Driver

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "turnSpeed", jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.JInt(0)]))
    jr.set_field(this, "trackPathSelectionSkill", jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.JInt(0)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("Driver", "NULL_DRIVER", jr.new("Driver", [jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.JInt(0)]), jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.JInt(0)]), jr.new("Aggression", [jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.JInt(0)]), jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.JInt(0)]), jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.JInt(0)])])]))
    jr.JNull
}

fn c1_m6__getturnspeed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "turnSpeed")
}

fn c1_m7__setturnspeed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_turn_speed] = jargs
        jr.set_field(this, "turnSpeed", l_turn_speed)
    jr.JNull
}

fn c1_m8__gettrackpathselectionskill(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "trackPathSelectionSkill")
}

fn c1_m9__settrackpathselectionskill(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_track_path_selection_skill] = jargs
        jr.set_field(this, "trackPathSelectionSkill", l_track_path_selection_skill)
    jr.JNull
}

fn c1_m10__getaggression(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "aggression")
}

fn c1_m11__setaggression(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_aggression] = jargs
        jr.set_field(this, "aggression", l_aggression)
    jr.JNull
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_turn_speed, l_track_path_selection_skill, l_aggression] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.call(this, "setTurnSpeed_1", [l_turn_speed])
        jr.call(this, "setTrackPathSelectionSkill_1", [l_track_path_selection_skill])
        jr.set_field(this, "aggression", l_aggression)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "Driver",
        "org.allbinary.game.layer.Driver",
        "Object",
        [],
        False,
        [#("turnSpeed", jr.JNull), #("trackPathSelectionSkill", jr.JNull), #("aggression", jr.JNull)],
        [#("NULL_DRIVER", jr.JNull)],
        [
            jr.Method("getTurnSpeed_0", [], False, c1_m6__getturnspeed), 
            jr.Method("setTurnSpeed_1", ["Integer"], False, c1_m7__setturnspeed), 
            jr.Method("getTrackPathSelectionSkill_0", [], False, c1_m8__gettrackpathselectionskill), 
            jr.Method("setTrackPathSelectionSkill_1", ["Integer"], False, c1_m9__settrackpathselectionskill), 
            jr.Method("getAggression_0", [], False, c1_m10__getaggression), 
            jr.Method("setAggression_1", ["Aggression"], False, c1_m11__setaggression), 
            jr.Method("jinit_3", ["Integer", "Integer", "Aggression"], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

