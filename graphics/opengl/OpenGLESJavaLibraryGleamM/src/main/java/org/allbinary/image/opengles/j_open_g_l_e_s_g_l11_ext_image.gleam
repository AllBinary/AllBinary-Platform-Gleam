// Generated Code Do Not Modify
// package org.allbinary.image.opengles
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class OpenGLESGL11ExtImage

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil_OpenGLESGL11ExtImage", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__ondisplaychangeevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_display_change_event] = jargs
        jr.try_catch(fn() {
            jr.call(jr.get_field(this, "logUtil_OpenGLESGL11ExtImage"), "putF_3", [jr.get_field(jr.get_inherited(this, "OpenGLESGL11ExtImage", "commonStrings"), "START"), this, jr.JStr("onResize")])
            jr.set_field(this, "a", jr.as_i(jr.sub(jr.call(jr.call_static("DisplayInfoSingleton", "getInstance_0", []), "getLastHeight_0", []), jr.call_inherited(this, "OpenGLESGL11ExtImage", "getHeight_0", []))))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil_OpenGLESGL11ExtImage"), "put_4", [jr.get_field(jr.get_inherited(this, "OpenGLESGL11ExtImage", "commonStrings"), "EXCEPTION"), this, jr.JStr("onResize"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m6__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl] = jargs
        jr.call(this, "onDisplayChangeEvent_1", [jr.get_field(jr.call_static("DisplayInfoSingleton", "getInstance_0", []), "displayChangeEvent")])
        let l_gl11 = l_gl
        case jr.truth(jr.call_super("OpenGLESImage", this, "initTexture_1", [l_gl11])) {
            True -> {
            jr.call(jr.get_inherited(this, "OpenGLESGL11ExtImage", "textureFactory"), "load_6", [l_gl11, jr.get_static("GL10", "GL_TEXTURE_2D"), jr.JInt(0), this, jr.JInt(0), jr.JBool(True)])
            jr.call(l_gl11, "glTexParameteriv_4", [jr.get_static("GL10", "GL_TEXTURE_2D"), jr.get_static("GL11Ext", "GL_TEXTURE_CROP_RECT_OES"), jr.get_field(this, "rectangle"), jr.JInt(0)])
            jr.call(l_gl11, "glDisable_1", [jr.get_static("GL10", "GL_TEXTURE_2D")])
            jr.call(jr.call_static("OpenGLLogUtil", "getInstance_0", []), "logError_2", [l_gl11, this])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m7__draw(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_x, l_y, l_z] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_z = jr.as_i(l_z)
        jr.call(l_gl, "glEnable_1", [jr.get_static("GL10", "GL_TEXTURE_2D")])
        jr.call(l_gl, "glBindTexture_2", [jr.get_static("GL10", "GL_TEXTURE_2D"), jr.get_field(jr.get_inherited(this, "OpenGLESGL11ExtImage", "openGLESImageProperties"), "textureID")])
        let l_gl11_ext = l_gl
        jr.call(l_gl11_ext, "glDrawTexfOES_5", [jr.to_f(l_x), jr.to_f(jr.sub(jr.get_field(this, "a"), l_y)), jr.to_f(l_z), jr.to_f(jr.call_inherited(this, "OpenGLESGL11ExtImage", "getWidth_0", [])), jr.to_f(jr.call_inherited(this, "OpenGLESGL11ExtImage", "getHeight_0", []))])
        jr.call(l_gl, "glDisable_1", [jr.get_static("GL10", "GL_TEXTURE_2D")])
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image, l_bitmap_factory, l_texture_factory] = jargs
        jr.super_init("OpenGLESImage", this, [l_image, l_bitmap_factory, l_texture_factory])
        c1_jfields(this)
        jr.call(this, "onDisplayChangeEvent_1", [jr.get_field(jr.call_static("DisplayInfoSingleton", "getInstance_0", []), "displayChangeEvent")])
        jr.set_field(this, "rectangle", jr.array_of("I", [jr.JInt(0), jr.call_inherited(this, "OpenGLESGL11ExtImage", "getHeight_0", []), jr.call_inherited(this, "OpenGLESGL11ExtImage", "getWidth_0", []), jr.neg(jr.call_inherited(this, "OpenGLESGL11ExtImage", "getHeight_0", []))]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "OpenGLESGL11ExtImage",
        "org.allbinary.image.opengles.OpenGLESGL11ExtImage",
        "OpenGLESImage",
        [],
        False,
        [#("logUtil_OpenGLESGL11ExtImage", jr.JNull), #("a", jr.JInt(0)), #("rectangle", jr.JNull)],
        [],
        [
            jr.Method("onDisplayChangeEvent_1", ["DisplayChangeEvent"], False, c1_m5__ondisplaychangeevent), 
            jr.Method("set_1", ["GL"], False, c1_m6__set), 
            jr.Method("draw_4", ["GL10", "int", "int", "int"], False, c1_m7__draw), 
            jr.Method("jinit_3", ["MidpImage", "PlatformBitmapBaseFactory", "PlatformTextureBaseFactory"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

