// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint.event
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class WaypointEventHandlerFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("WaypointEventHandlerFactory", "eventHandlerArray", jr.array_of("L", [jr.new("WaypointEventHandler", []), jr.new("WaypointEventHandler", []), jr.new("WaypointEventHandler", []), jr.new("WaypointEventHandler", []), jr.new("WaypointEventHandler", []), jr.new("WaypointEventHandler", []), jr.new("WaypointEventHandler", []), jr.new("WaypointEventHandler", []), jr.new("WaypointEventHandler", []), jr.new("WaypointEventHandler", [])]))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_group_interface] = jargs
        let l_group_id = jr.as_i(jr.to_i(jr.call(l_group_interface, "getGroupId_0", [])))
    jr.aget(jr.get_static("WaypointEventHandlerFactory", "eventHandlerArray"), l_group_id)
}

fn c1_m3__removeall(this: jr.V, jargs: List(jr.V)) -> jr.V {
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.alen(jr.get_static("WaypointEventHandlerFactory", "eventHandlerArray")), jr.JInt(1))))
            jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            jr.call(jr.aget(jr.get_static("WaypointEventHandlerFactory", "eventHandlerArray"), jr.get(l_index)), "removeAllListeners_0", [])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "WaypointEventHandlerFactory",
        "org.allbinary.game.layer.waypoint.event.WaypointEventHandlerFactory",
        "Object",
        [],
        False,
        [],
        [#("eventHandlerArray", jr.JNull)],
        [
            jr.Method("getInstance_1", ["GameGroup"], True, c1_m2__getinstance), 
            jr.Method("removeAll_0", [], True, c1_m3__removeall), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

