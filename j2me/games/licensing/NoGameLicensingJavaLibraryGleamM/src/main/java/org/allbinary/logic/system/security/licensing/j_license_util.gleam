// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class LicenseUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "lockObject", jr.new("SynchObject", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("LicenseUtil", "instance", jr.new("LicenseUtil", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("LicenseUtil", "instance")
}

fn c1_m4__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m5__isrunning(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.monitor(jr.get_field(this, "lockObject"), fn() {
            jr.ret(jr.JBool(False))
            Nil
        })
        jr.JNull
    })
}

fn c1_m6__setrunning(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_running] = jargs
        jr.monitor(jr.get_field(this, "lockObject"), fn() {
            Nil
        })
    jr.JNull
}

fn c1_m7__shouldwait(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_command_listener] = jargs
    jr.call(this, "isRunning_0", [])
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "LicenseUtil",
        "org.allbinary.logic.system.security.licensing.LicenseUtil",
        "Object",
        [],
        False,
        [#("lockObject", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("init_0", [], False, c1_m4__init), 
            jr.Method("isRunning_0", [], False, c1_m5__isrunning), 
            jr.Method("setRunning_1", ["boolean"], False, c1_m6__setrunning), 
            jr.Method("shouldWait_1", ["CommandListener"], False, c1_m7__shouldwait), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

