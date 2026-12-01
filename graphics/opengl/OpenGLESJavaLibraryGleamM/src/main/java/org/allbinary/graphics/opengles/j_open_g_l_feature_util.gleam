// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class OpenGLFeatureUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("OpenGLFeatureUtil", "instance", jr.new("OpenGLFeatureUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("OpenGLFeatureUtil", "instance")
}

fn c1_m5__isanythreed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "anyThreed")
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_open_g_l_configuration = jr.call_static("OpenGLConfiguration", "getInstance_0", [])
        let l_features = jr.call_static("Features", "getInstance_0", [])
        let l_open_g_l_feature_factory = jr.call_static("OpenGLFeatureFactory", "getInstance_0", [])
        jr.set_field(this, "anyThreed", case jr.truth(jr.call(l_open_g_l_configuration, "isOpenGL_0", [])) { True -> case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_2D_AND_3D")])) { True -> jr.JBool(True) False -> jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_3D")]) } False -> jr.JBool(False) })
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "OpenGLFeatureUtil",
        "org.allbinary.graphics.opengles.OpenGLFeatureUtil",
        "Object",
        [],
        False,
        [#("anyThreed", jr.JBool(False))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("isAnyThreed_0", [], False, c1_m5__isanythreed), 
            jr.Method("jinit_0", [], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

