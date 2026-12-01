// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class UnitWaypointStrings

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "PATHING", jr.JStr("Pathing"))
    jr.set_field(this, "WANDERING", jr.JStr("Order?"))
    jr.set_field(this, "THINKING", jr.JStr("Thinking"))
    jr.set_field(this, "THINKING_ABOUT_TARGET", jr.JStr("Hmmm"))
    jr.set_field(this, "TARGET", jr.JStr("Target"))
    jr.set_field(this, "KILL", jr.JStr("Kill!"))
    jr.set_field(this, "STOP", jr.JStr("Stop"))
    jr.set_field(this, "WAYPOINT_DESTROYED_SHORT", jr.JStr("Uh Oh"))
    jr.set_field(this, "WAYPOINT_DESTROYED", jr.JStr("Waypoint Destroyed"))
    jr.set_field(this, "ALL_VISITED_SHORT", jr.JStr("Arrived"))
    jr.set_field(this, "ALL_VISITED", jr.JStr("All Visited"))
    jr.set_field(this, "ALREADY_THERE_SHORT", jr.JStr("Again?"))
    jr.set_field(this, "ALREADY_THERE", jr.JStr("Already There"))
    jr.set_field(this, "NEXT_PATH_NODE", jr.concat(jr.get_field(jr.call_static("CommonLabels", "getInstance_0", []), "NEXT"), jr.JStr(" Path Node")))
    jr.set_field(this, "_ALL_VISITED_SHORT", jr.JStr(" Arrived"))
    jr.set_field(this, "_ALREADY_THERE_SHORT", jr.JStr(" Again?"))
    jr.set_field(this, "VISITED_MOST_OF_THE_PATH", jr.JStr(" visited most of the path"))
    jr.set_field(this, "RETURNING_AS_WAYPOINT_PATH_LIST", jr.JStr(" returning as waypointPathsList was runningWaypointPathList"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("UnitWaypointStrings", "instance", jr.new("UnitWaypointStrings", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("UnitWaypointStrings", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "UnitWaypointStrings",
        "org.allbinary.game.layer.unit.UnitWaypointStrings",
        "Object",
        [],
        False,
        [#("PATHING", jr.JNull), #("WANDERING", jr.JNull), #("THINKING", jr.JNull), #("THINKING_ABOUT_TARGET", jr.JNull), #("TARGET", jr.JNull), #("KILL", jr.JNull), #("STOP", jr.JNull), #("WAYPOINT_DESTROYED_SHORT", jr.JNull), #("WAYPOINT_DESTROYED", jr.JNull), #("ALL_VISITED_SHORT", jr.JNull), #("ALL_VISITED", jr.JNull), #("ALREADY_THERE_SHORT", jr.JNull), #("ALREADY_THERE", jr.JNull), #("NEXT_PATH_NODE", jr.JNull), #("_ALL_VISITED_SHORT", jr.JNull), #("_ALREADY_THERE_SHORT", jr.JNull), #("VISITED_MOST_OF_THE_PATH", jr.JNull), #("RETURNING_AS_WAYPOINT_PATH_LIST", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

