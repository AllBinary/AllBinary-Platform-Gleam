// Generated Code Do Not Modify
// package org.allbinary.game.input.form
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PrimaryWaypointHelper

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "waypointLayer", jr.get_static("NullPathFindingLayer", "NULL_PATH_FINDING_LAYER"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("PrimaryWaypointHelper", "instance", jr.new("PrimaryWaypointHelper", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("PrimaryWaypointHelper", "instance")
}

fn c1_m5__getwaypointlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "waypointLayer")
}

fn c1_m6__setwaypointlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_waypoint_layer] = jargs
        jr.set_field(this, "waypointLayer", l_waypoint_layer)
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PrimaryWaypointHelper",
        "org.allbinary.game.input.form.PrimaryWaypointHelper",
        "Object",
        [],
        False,
        [#("waypointLayer", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("getWaypointLayer_0", [], False, c1_m5__getwaypointlayer), 
            jr.Method("setWaypointLayer_1", ["WaypointLayer"], False, c1_m6__setwaypointlayer), 
            jr.Method("jinit_0", [], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

