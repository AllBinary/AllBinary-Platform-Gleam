// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint.event
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class WaypointEventHandler

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object, l_event_listener_interface] = jargs
        let l_waypoint_event_listener_interface = l_event_listener_interface
        jr.call(l_waypoint_event_listener_interface, "onWaypointEvent_1", [l_event_object])
    jr.JNull
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BasicEventHandler", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "WaypointEventHandler",
        "org.allbinary.game.layer.waypoint.event.WaypointEventHandler",
        "BasicEventHandler",
        [],
        False,
        [],
        [],
        [
            jr.Method("process_2", ["AllBinaryEventObject", "EventListenerInterface"], False, c1_m2__process), 
            jr.Method("jinit_0", [], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

