// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class WaypointRunnableSelectedLogHelper

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("WaypointRunnableSelectedLogHelper", "instanceC", jr.new("WaypointRunnableSelectedLogHelper", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("WaypointRunnableSelectedLogHelper", "instanceC")
}

fn c1_m5__start(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_path_finding_layer_interface, "getName_0", [])]), "append_1", [jr.get_field(jr.get_field(this, "commonStrings"), "START_RUNNABLE")]), "toString_0", []), this, jr.get_field(jr.get_field(this, "commonStrings"), "RUN")])
    jr.JNull
}

fn c1_m6__end(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_path_finding_layer_interface, "getName_0", [])]), "append_1", [jr.get_field(jr.get_field(this, "commonStrings"), "END_RUNNABLE")]), "toString_0", []), this, jr.get_field(jr.get_field(this, "commonStrings"), "RUN")])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("WaypointRunnableLogHelper", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "WaypointRunnableSelectedLogHelper",
        "org.allbinary.game.layer.waypoint.WaypointRunnableSelectedLogHelper",
        "WaypointRunnableLogHelper",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull)],
        [#("instanceC", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("start_1", ["PathFindingLayerInterface"], False, c1_m5__start), 
            jr.Method("end_1", ["PathFindingLayerInterface"], False, c1_m6__end), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

