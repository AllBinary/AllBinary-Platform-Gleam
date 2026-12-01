// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeographicMapCellHistoryProgressBase

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GeographicMapCellHistoryProgressBase", "instance", jr.new("GeographicMapCellHistoryProgressBase", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GeographicMapCellHistoryProgressBase", "instance")
}

fn c1_m4__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m5__isanyprogress(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeographicMapCellHistoryProgressBase",
        "org.allbinary.media.graphics.geography.map.GeographicMapCellHistoryProgressBase",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_0", [], False, c1_m4__init), 
            jr.Method("isAnyProgress_0", [], False, c1_m5__isanyprogress), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

