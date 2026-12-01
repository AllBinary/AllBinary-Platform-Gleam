// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class WaypointRunnableLogHelper

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("WaypointRunnableLogHelper", "instance", jr.new("WaypointRunnableLogHelper", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("WaypointRunnableLogHelper", "instance")
}

fn c1_m3__start(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface] = jargs
    jr.JNull
}

fn c1_m4__end(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface] = jargs
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "WaypointRunnableLogHelper",
        "org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("start_1", ["PathFindingLayerInterface"], False, c1_m3__start), 
            jr.Method("end_1", ["PathFindingLayerInterface"], False, c1_m4__end), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

