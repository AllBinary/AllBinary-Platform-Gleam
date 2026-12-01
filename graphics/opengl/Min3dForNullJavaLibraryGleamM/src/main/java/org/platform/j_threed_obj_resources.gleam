// Generated Code Do Not Modify
// package org.platform
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ThreedObjResources

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "hashtable", jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ThreedObjResources", "instance", jr.new("ThreedObjResources", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ThreedObjResources", "instance")
}

fn c1_m4__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_resource_name] = jargs
    jr.method(fn() {
            let l_resource_name2 = jr.call(jr.get_field(this, "hashtable"), "get_1", [l_resource_name])
            case jr.truth(jr.ne(l_resource_name2, jr.JNull)) {
            True -> {
            jr.ret(l_resource_name2)
            Nil
        }
            False -> Nil
        }
            jr.ret(l_resource_name)
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ThreedObjResources",
        "org.platform.ThreedObjResources",
        "Object",
        [],
        False,
        [#("hashtable", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("get_1", ["String"], False, c1_m4__get), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

