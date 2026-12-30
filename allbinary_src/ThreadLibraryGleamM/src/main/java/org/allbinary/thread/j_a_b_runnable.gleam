// Generated Code Do Not Modify
// package org.allbinary.thread
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ABRunnable

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "lockObject", jr.new("SynchObject", []))
    jr.set_field(this, "running", jr.JBool(False))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__setthread(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_thread] = jargs
    jr.JNull
}

fn c1_m4__isrunning(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.monitor(jr.get_field(this, "lockObject"), fn() {
            jr.ret(jr.get_field(this, "running"))
            Nil
        })
        jr.JNull
    })
}

fn c1_m5__setrunning(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_running] = jargs
        jr.monitor(jr.get_field(this, "lockObject"), fn() {
            jr.set_field(this, "running", l_running)
            Nil
        })
    jr.JNull
}

fn c1_m6__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m7__gettype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(-1))
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ABRunnable",
        "org.allbinary.thread.ABRunnable",
        "Object",
        ["RunnableInterface"],
        False,
        [#("lockObject", jr.JNull), #("running", jr.JBool(False))],
        [],
        [
            jr.Method("setThread_1", ["Thread"], False, c1_m3__setthread), 
            jr.Method("isRunning_0", [], False, c1_m4__isrunning), 
            jr.Method("setRunning_1", ["boolean"], False, c1_m5__setrunning), 
            jr.Method("run_0", [], False, c1_m6__run), 
            jr.Method("getType_0", [], False, c1_m7__gettype), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

