// Generated Code Do Not Modify
// package org.allbinary.animation
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class AnimationEventHandler

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("AnimationEventHandler", "CLASS_LOCK_OBJECT", jr.new("SynchObject", []))
    jr.set_static("AnimationEventHandler", "eventHandler", jr.new("AnimationEventHandler", []))
    jr.JNull
}

fn c1_m4__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.monitor(jr.get_static("AnimationEventHandler", "CLASS_LOCK_OBJECT"), fn() {
            jr.ret(jr.get_static("AnimationEventHandler", "eventHandler"))
            Nil
        })
        jr.JNull
    })
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BasicEventHandler", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "AnimationEventHandler",
        "org.allbinary.animation.AnimationEventHandler",
        "BasicEventHandler",
        [],
        False,
        [],
        [#("CLASS_LOCK_OBJECT", jr.JNull), #("eventHandler", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m4__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

