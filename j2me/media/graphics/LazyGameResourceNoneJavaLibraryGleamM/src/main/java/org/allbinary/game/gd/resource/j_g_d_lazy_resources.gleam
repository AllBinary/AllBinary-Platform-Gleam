// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDLazyResources

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "imageResourceWidthArray", jr.array_of("I", []))
    jr.set_field(this, "imageResourceHeightArray", jr.array_of("I", []))
    jr.set_field(this, "requiredResourcesBeforeLoadingArray", jr.array_of("L", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDLazyResources", "instance", jr.new("GDLazyResources", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDLazyResources", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDLazyResources",
        "org.allbinary.game.gd.resource.GDLazyResources",
        "Object",
        [],
        False,
        [#("imageResourceWidthArray", jr.JNull), #("imageResourceHeightArray", jr.JNull), #("requiredResourcesBeforeLoadingArray", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

