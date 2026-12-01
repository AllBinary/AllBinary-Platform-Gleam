// Generated Code Do Not Modify
// package org.platform.opengl
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class OpenGLTextureFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "gluUtils", jr.call_static("OpenGLGLUUtils", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("OpenGLTextureFactory", "instance", jr.new("OpenGLTextureFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("OpenGLTextureFactory", "instance")
}

fn c1_m5__load(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_target, l_level, l_image, l_border, l_flip] = jargs
    let l_target = jr.as_i(l_target)
    let l_level = jr.as_i(l_level)
    let l_border = jr.as_i(l_border)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("PlatformTextureBaseFactory", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "OpenGLTextureFactory",
        "org.platform.opengl.OpenGLTextureFactory",
        "PlatformTextureBaseFactory",
        [],
        False,
        [#("gluUtils", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("load_6", ["GL10", "int", "int", "MidpImage", "int", "boolean"], False, c1_m5__load), 
            jr.Method("jinit_0", [], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

