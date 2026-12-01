// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.renderer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class EmulatorCustomRenderer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "renderStrings", jr.call_static("RendererStrings", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__onsurfacecreated(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_egl_config] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "START"), this, jr.get_field(jr.get_field(this, "renderStrings"), "ON_SURFACE_CREATED")])
        let l_init_emulator_factory = jr.call_static("InitEmulatorFactory", "getInstance_0", [])
        case jr.truth(jr.not(jr.call(l_init_emulator_factory, "isInitEmulator_0", []))) {
            True -> {
            jr.try_catch(fn() {
                let l__w_a_i_t___f_o_r___e_m_u_l_a_t_o_r = jr.JStr("Waiting on Emulator Initialization")
                jr.while_loop("", fn() { jr.not(jr.call(l_init_emulator_factory, "isInitEmulator_0", [])) }, fn() {
                    jr.call_static("PreLogUtil", "put_3", [l__w_a_i_t___f_o_r___e_m_u_l_a_t_o_r, this, jr.get_field(jr.get_field(this, "renderStrings"), "ON_SURFACE_CREATED")])
                    jr.call_static("Thread", "sleep_1", [jr.JInt(180)])
                    Nil
                })
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "renderStrings"), "ON_SURFACE_CREATED"), l_e])
                Nil
            } })], fn() { Nil })
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "EmulatorCustomRenderer",
        "org.allbinary.graphics.opengles.renderer.EmulatorCustomRenderer",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("renderStrings", jr.JNull)],
        [],
        [
            jr.Method("onSurfaceCreated_2", ["GL10", "EGLConfig"], False, c1_m4__onsurfacecreated), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

