// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PathCacheFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "basicArrayListUtil", jr.call_static("BasicArrayListUtil", "getInstance_0", []))
    jr.set_field(this, "hashtable", jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("PathCacheFactory", "pathFactory", jr.new("PathCacheFactory", []))
    jr.JNull
}

fn c1_m5__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("PathCacheFactory", "pathFactory")
}

fn c1_m6__getsize(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "hashtable"), "size_0", []))
}

fn c1_m7__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_id, l_list] = jargs
        jr.call(jr.get_field(this, "hashtable"), "put_2", [l_path_id, l_list])
    jr.JNull
}

fn c1_m8__remove(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_id] = jargs
        jr.call(jr.get_field(this, "hashtable"), "remove_1", [l_path_id])
    jr.JNull
}

fn c1_m9__removeall(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "hashtable"), "clear_0", [])
        case jr.truth(jr.gt(jr.call(jr.get_field(this, "hashtable"), "size_0", []), jr.JInt(0))) {
            True -> {
            jr.throw(jr.new("Exception", [jr.JStr("Did not clear")]))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m10__getorcreate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_id_integer] = jargs
        let l_list_can_be_null = jr.cell(jr.call(jr.get_field(this, "hashtable"), "get_1", [l_path_id_integer]))
        case jr.truth(jr.eq(jr.get(l_list_can_be_null), jr.JNull)) {
            True -> {
            jr.set(l_list_can_be_null, jr.call(jr.get_field(this, "basicArrayListUtil"), "getImmutableInstance_0", []))
            Nil
        }
            False -> Nil
        }
    jr.get(l_list_can_be_null)
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PathCacheFactory",
        "org.allbinary.media.graphics.geography.pathfinding.PathCacheFactory",
        "Object",
        [],
        False,
        [#("basicArrayListUtil", jr.JNull), #("hashtable", jr.JNull)],
        [#("pathFactory", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m5__getinstance), 
            jr.Method("getSize_0", [], False, c1_m6__getsize), 
            jr.Method("add_2", ["Integer", "BasicArrayList"], False, c1_m7__add), 
            jr.Method("remove_1", ["Integer"], False, c1_m8__remove), 
            jr.Method("removeAll_0", [], False, c1_m9__removeall), 
            jr.Method("getOrCreate_1", ["Integer"], False, c1_m10__getorcreate), 
            jr.Method("jinit_0", [], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

