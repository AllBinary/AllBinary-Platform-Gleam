// Generated Code Do Not Modify
// package org.allbinary.game.input.form
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class NullRTSFormInputFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("NullRTSFormInputFactory", "SINGLETON", jr.new("RTSFormInput", [jr.get_field(jr.call_static("BasicGroupFactory", "getInstance_0", []), "NONE_ARRAY")]))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("NullRTSFormInputFactory", "SINGLETON")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "NullRTSFormInputFactory",
        "org.allbinary.game.input.form.NullRTSFormInputFactory",
        "Object",
        [],
        False,
        [],
        [#("SINGLETON", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

