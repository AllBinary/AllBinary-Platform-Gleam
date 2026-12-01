// Generated Code Do Not Modify
// package org.allbinary.game.input.resource
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class TouchButtonDowngradeResource

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("TouchButtonDowngradeResource", "instance", jr.new("TouchButtonDowngradeResource", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("TouchButtonDowngradeResource", "instance")
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.super_init("TouchButtonResource", this, [jr.JStr("/touch_button_downgrade_64_by_64.png"), jr.JStr("/touch_button_downgrade_hint_64_by_64.png")])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "TouchButtonDowngradeResource",
        "org.allbinary.game.input.resource.TouchButtonDowngradeResource",
        "TouchButtonResource",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

