// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class SensorActionFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "ATTACK", jr.new("SensorAction", [jr.JStr("Attack")]))
    jr.set_field(this, "EVADE", jr.new("SensorAction", [jr.JStr("Evade")]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("SensorActionFactory", "instance", jr.new("SensorActionFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("SensorActionFactory", "instance")
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "SensorActionFactory",
        "org.allbinary.game.layer.SensorActionFactory",
        "Object",
        [],
        False,
        [#("ATTACK", jr.JNull), #("EVADE", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

