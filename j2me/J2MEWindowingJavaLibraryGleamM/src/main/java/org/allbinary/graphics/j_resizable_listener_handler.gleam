// Generated Code Do Not Modify
// package org.allbinary.graphics
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ResizableListenerHandler

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "lockObject", jr.new("Object", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ResizableListenerHandler", "instance", jr.new("ResizableListenerHandler", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ResizableListenerHandler", "instance")
}

fn c1_m4__setlistener(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_resizable_listener_interface] = jargs
    jr.JNull
}

fn c1_m5__fire(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_is_full_screen] = jargs
    jr.JNull
}

fn c1_m6__fireevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
        jr.monitor(jr.get_field(this, "lockObject"), fn() {
            Nil
        })
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ResizableListenerHandler",
        "org.allbinary.graphics.ResizableListenerHandler",
        "Object",
        [],
        False,
        [#("lockObject", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("setListener_1", ["ResizableListenerInterface"], False, c1_m4__setlistener), 
            jr.Method("fire_1", ["boolean"], False, c1_m5__fire), 
            jr.Method("fireEvent_1", ["boolean"], False, c1_m6__fireevent), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

