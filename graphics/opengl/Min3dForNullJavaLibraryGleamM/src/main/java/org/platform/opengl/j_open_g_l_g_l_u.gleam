// Generated Code Do Not Modify
// package org.platform.opengl
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class OpenGLGLU

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("OpenGLGLU", "instance", jr.new("OpenGLGLU", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("OpenGLGLU", "instance")
}

fn c1_m3__glulookat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_eye_x, l_eye_y, l_eye_z, l_center_x, l_center_y, l_center_z, l_up_x, l_up_y, l_up_z] = jargs
    let l_eye_x = jr.as_f(l_eye_x)
    let l_eye_y = jr.as_f(l_eye_y)
    let l_eye_z = jr.as_f(l_eye_z)
    let l_center_x = jr.as_f(l_center_x)
    let l_center_y = jr.as_f(l_center_y)
    let l_center_z = jr.as_f(l_center_z)
    let l_up_x = jr.as_f(l_up_x)
    let l_up_y = jr.as_f(l_up_y)
    let l_up_z = jr.as_f(l_up_z)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m4__gluproject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_obj_x, l_obj_y, l_obj_z, l_model, l_model_offset, l_project, l_project_offset, l_view, l_view_offset, l_win, l_win_offset] = jargs
    let l_obj_x = jr.as_f(l_obj_x)
    let l_obj_y = jr.as_f(l_obj_y)
    let l_obj_z = jr.as_f(l_obj_z)
    let l_model_offset = jr.as_i(l_model_offset)
    let l_project_offset = jr.as_i(l_project_offset)
    let l_view_offset = jr.as_i(l_view_offset)
    let l_win_offset = jr.as_i(l_win_offset)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m5__gluunproject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_win_x, l_win_y, l_win_z, l_model, l_model_offset, l_project, l_project_offset, l_view, l_view_offset, l_obj, l_obj_offset] = jargs
    let l_win_x = jr.as_f(l_win_x)
    let l_win_y = jr.as_f(l_win_y)
    let l_win_z = jr.as_f(l_win_z)
    let l_model_offset = jr.as_i(l_model_offset)
    let l_project_offset = jr.as_i(l_project_offset)
    let l_view_offset = jr.as_i(l_view_offset)
    let l_obj_offset = jr.as_i(l_obj_offset)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m6__glfrustumf(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_lt, l_rt, l_btm, l_top, l_z_near, l_z_far] = jargs
    let l_lt = jr.as_f(l_lt)
    let l_rt = jr.as_f(l_rt)
    let l_btm = jr.as_f(l_btm)
    let l_top = jr.as_f(l_top)
    let l_z_near = jr.as_f(l_z_near)
    let l_z_far = jr.as_f(l_z_far)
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
        "OpenGLGLU",
        "org.platform.opengl.OpenGLGLU",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("gluLookAt_10", ["GL10", "float", "float", "float", "float", "float", "float", "float", "float", "float"], False, c1_m3__glulookat), 
            jr.Method("gluProject_12", ["GL10", "float", "float", "float", "floatArr", "int", "floatArr", "int", "intArr", "int", "floatArr", "int"], False, c1_m4__gluproject), 
            jr.Method("gluUnProject_12", ["GL10", "float", "float", "float", "floatArr", "int", "floatArr", "int", "intArr", "int", "floatArr", "int"], False, c1_m5__gluunproject), 
            jr.Method("glFrustumf_7", ["GL10", "float", "float", "float", "float", "float", "float"], False, c1_m6__glfrustumf), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

