// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.drop
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class NullDropCellPositionGenerator

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("NullDropCellPositionGenerator", "instance", jr.new("NullDropCellPositionGenerator", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("NullDropCellPositionGenerator", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BaseDropCellPositionGenerator", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "NullDropCellPositionGenerator",
        "org.allbinary.media.graphics.geography.map.drop.NullDropCellPositionGenerator",
        "BaseDropCellPositionGenerator",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

