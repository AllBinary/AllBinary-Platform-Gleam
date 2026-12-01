// Generated Code Do Not Modify
// package org.allbinary.animation
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ShapeTypeFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "KEY_LINE", jr.JStr("line"))
    jr.set_field(this, "KEY_CIRCLE", jr.JStr("circle"))
    jr.set_field(this, "KEY_RECTANGLE", jr.JStr("rectangle"))
    jr.set_field(this, "KEY_RECT", jr.JStr("rect"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ShapeTypeFactory", "instance", jr.new("ShapeTypeFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ShapeTypeFactory", "instance")
}

fn c1_jinit10(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "LINE", jr.new("ShapeType", [jr.get_field(this, "KEY_LINE")]))
        jr.set_field(this, "CIRCLE", jr.new("ShapeType", [jr.get_field(this, "KEY_CIRCLE")]))
        jr.set_field(this, "RECTANGLE", jr.new("ShapeType", [jr.get_field(this, "KEY_RECTANGLE")]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ShapeTypeFactory",
        "org.allbinary.animation.ShapeTypeFactory",
        "Object",
        [],
        False,
        [#("KEY_LINE", jr.JNull), #("KEY_CIRCLE", jr.JNull), #("KEY_RECTANGLE", jr.JNull), #("KEY_RECT", jr.JNull), #("LINE", jr.JNull), #("CIRCLE", jr.JNull), #("RECTANGLE", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit10)],
        c1_jfields,
        c1_jclinit,
    )
}

