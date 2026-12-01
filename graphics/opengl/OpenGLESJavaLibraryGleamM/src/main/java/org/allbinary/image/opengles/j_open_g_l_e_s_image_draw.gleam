// Generated Code Do Not Modify
// package org.allbinary.image.opengles
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class OpenGLESImageDraw

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("OpenGLESImageDraw", "instance", jr.new("OpenGLESImageDraw", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("OpenGLESImageDraw", "instance")
}

fn c1_m3__drawregion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_view_height, l_x__src, l_y__src, l_width, l_height, l_x, l_y, l_z] = jargs
    let l_view_height = jr.as_i(l_view_height)
    let l_x__src = jr.as_f(l_x__src)
    let l_y__src = jr.as_f(l_y__src)
    let l_width = jr.as_f(l_width)
    let l_height = jr.as_f(l_height)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_z = jr.as_i(l_z)
    jr.JNull
}

fn c1_m4__draw(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_x, l_y, l_z] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_z = jr.as_i(l_z)
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "OpenGLESImageDraw",
        "org.allbinary.image.opengles.OpenGLESImageDraw",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("drawRegion_9", ["GL10", "int", "float", "float", "float", "float", "int", "int", "int"], False, c1_m3__drawregion), 
            jr.Method("draw_4", ["GL10", "int", "int", "int"], False, c1_m4__draw), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

