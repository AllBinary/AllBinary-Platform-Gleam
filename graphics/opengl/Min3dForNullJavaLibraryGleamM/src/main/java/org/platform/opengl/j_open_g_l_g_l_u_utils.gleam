// Generated Code Do Not Modify
// package org.platform.opengl
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class OpenGLGLUUtils

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("OpenGLGLUUtils", "instance", jr.new("OpenGLGLUUtils", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("OpenGLGLUUtils", "instance")
}

fn c1_m3__makebytebuffer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_bmp, l_flip] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m4__teximage2d(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_gl_version, l_target, l_level, l_generate_mip_map, l_open_g_l_e_s_image, l_border, l_flip] = jargs
    let l_target = jr.as_i(l_target)
    let l_level = jr.as_i(l_level)
    let l_border = jr.as_i(l_border)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m5__teximage2d(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_gl_version, l_target, l_level, l_generate_mip_map, l_bitmap, l_border, l_flip] = jargs
    let l_target = jr.as_i(l_target)
    let l_level = jr.as_i(l_level)
    let l_border = jr.as_i(l_border)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "OpenGLGLUUtils",
        "org.platform.opengl.OpenGLGLUUtils",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("makeByteBuffer_2", ["OpenGLBitmap", "boolean"], False, c1_m3__makebytebuffer), 
            jr.Method("texImage2D_8", ["GL10", "String", "int", "int", "boolean", "OpenGLESImage", "int", "boolean"], False, c1_m4__teximage2d), 
            jr.Method("texImage2D_8", ["GL10", "String", "int", "int", "boolean", "OpenGLBitmap", "int", "boolean"], False, c1_m5__teximage2d), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

