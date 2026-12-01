// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ShaderStrings

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "NO_PROGRAM_HANDLE", jr.JStr("No program handle"))
    jr.set_field(this, "UNIFORM_BLOCK_HANDLE", jr.JStr("Uniform Block Handle: "))
    jr.set_field(this, "UNIFORM_HANDLE", jr.JStr("Uniform Handle: "))
    jr.set_field(this, "UNIFORM_ATTRIBUTE_HANDLE", jr.JStr("Uniform Attribute Handle: "))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ShaderStrings", "instance", jr.new("ShaderStrings", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ShaderStrings", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ShaderStrings",
        "org.allbinary.graphics.opengles.shader.ShaderStrings",
        "Object",
        [],
        False,
        [#("NO_PROGRAM_HANDLE", jr.JNull), #("UNIFORM_BLOCK_HANDLE", jr.JNull), #("UNIFORM_HANDLE", jr.JNull), #("UNIFORM_ATTRIBUTE_HANDLE", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

