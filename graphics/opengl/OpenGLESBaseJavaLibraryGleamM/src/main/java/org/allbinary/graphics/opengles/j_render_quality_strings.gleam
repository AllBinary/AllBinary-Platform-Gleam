// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RenderQualityStrings

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "JOGL", jr.JStr("JOGL"))
    jr.set_field(this, "DETAIL", jr.JStr("detail"))
    jr.set_field(this, "CAMERA_BACK", jr.JStr("cameraBack"))
    jr.set_field(this, "CAR_GLOW", jr.JStr("carGlow"))
    jr.set_field(this, "SAMPLER", jr.JStr("myTexture"))
    jr.set_field(this, "LIGHT_POSITION", jr.JStr("lightPos"))
    jr.set_field(this, "LIGHT_COLOR", jr.JStr("lightColor"))
    jr.set_field(this, "CAMERA_POSITION", jr.JStr("cameraPos"))
    jr.set_field(this, "DIMENSION_SEPARATOR", jr.JStr("x"))
    jr.set_field(this, "BEGIN_METHOD", jr.JStr("begin"))
    jr.set_field(this, "LINKED_PROGRAM", jr.JStr(" linked=true program="))
    jr.set_field(this, "SHADER_LABEL", jr.JStr(" shader="))
    jr.set_field(this, "CREATE_METHOD", jr.JStr("create"))
    jr.set_field(this, "LINK_FAILURE", jr.JStr("Failed to link "))
    jr.set_field(this, "ES3_REQUIRED", jr.JStr("Expected an ES 3 context, got major version "))
    jr.set_field(this, "LEGACY_CACHED", jr.JStr(" quality=Legacy cached=true"))
    jr.set_field(this, "AUTOMATIC_METHOD", jr.JStr("automatic"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("RenderQualityStrings", "INSTANCE", jr.new("RenderQualityStrings", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("RenderQualityStrings", "INSTANCE")
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RenderQualityStrings",
        "org.allbinary.graphics.opengles.RenderQualityStrings",
        "Object",
        [],
        False,
        [#("JOGL", jr.JNull), #("DETAIL", jr.JNull), #("CAMERA_BACK", jr.JNull), #("CAR_GLOW", jr.JNull), #("SAMPLER", jr.JNull), #("LIGHT_POSITION", jr.JNull), #("LIGHT_COLOR", jr.JNull), #("CAMERA_POSITION", jr.JNull), #("DIMENSION_SEPARATOR", jr.JNull), #("BEGIN_METHOD", jr.JNull), #("LINKED_PROGRAM", jr.JNull), #("SHADER_LABEL", jr.JNull), #("CREATE_METHOD", jr.JNull), #("LINK_FAILURE", jr.JNull), #("ES3_REQUIRED", jr.JNull), #("LEGACY_CACHED", jr.JNull), #("AUTOMATIC_METHOD", jr.JNull)],
        [#("INSTANCE", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

