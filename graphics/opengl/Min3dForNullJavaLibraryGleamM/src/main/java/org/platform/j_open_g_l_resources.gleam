// Generated Code Do Not Modify
// package org.platform
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class OpenGLResources

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("OpenGLResources", "instance", jr.new("OpenGLResources", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("OpenGLResources", "instance")
}

fn c1_m3__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m4__isexcluded(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m5__getidentifier(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_def_type, l_def_package] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m6__openrawresource(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
    let l_id = jr.as_i(l_id)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m7__openrawresourcefromname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_resource_name] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m8__getresourceasstream(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_resource_name] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m9__getpackagename(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
        "OpenGLResources",
        "org.platform.OpenGLResources",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_0", [], False, c1_m3__init), 
            jr.Method("isExcluded_1", ["String"], False, c1_m4__isexcluded), 
            jr.Method("getIdentifier_3", ["String", "String", "String"], False, c1_m5__getidentifier), 
            jr.Method("openRawResource_1", ["int"], False, c1_m6__openrawresource), 
            jr.Method("openRawResourceFromName_1", ["String"], False, c1_m7__openrawresourcefromname), 
            jr.Method("getResourceAsStream_1", ["String"], False, c1_m8__getresourceasstream), 
            jr.Method("getPackageName_0", [], False, c1_m9__getpackagename), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

