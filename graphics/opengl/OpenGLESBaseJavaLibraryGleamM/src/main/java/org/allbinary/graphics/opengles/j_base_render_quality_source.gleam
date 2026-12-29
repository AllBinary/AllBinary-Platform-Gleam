// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BaseRenderQualitySource

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__scene(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_static("FrameQuality", "NONE"))
}

fn c1_m2__targetms(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(33))
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BaseRenderQualitySource",
        "org.allbinary.graphics.opengles.BaseRenderQualitySource",
        "Object",
        ["RenderQualitySource"],
        False,
        [],
        [],
        [
            jr.Method("scene_0", [], False, c1_m1__scene), 
            jr.Method("targetMs_0", [], False, c1_m2__targetms), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

