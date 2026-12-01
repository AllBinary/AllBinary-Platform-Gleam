// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BasicGeographicMapExtractedPathsCacheFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("BasicGeographicMapExtractedPathsCacheFactory", "instance", jr.new("BasicGeographicMapExtractedPathsCacheFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("BasicGeographicMapExtractedPathsCacheFactory", "instance")
}

fn c1_m6__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_max_concurrent_paths, l_max_paths] = jargs
    let l_max_concurrent_paths = jr.as_i(l_max_concurrent_paths)
    let l_max_paths = jr.as_i(l_max_paths)
        case jr.truth(jr.ne(l_max_concurrent_paths, jr.get_field(this, "maxConcurrentPaths"))) {
            True -> {
            {
                let l_index = jr.cell(jr.as_i(l_max_concurrent_paths))
                jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.get_field(this, "maxConcurrentPaths")) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
                jr.call(jr.get_inherited(this, "BasicGeographicMapExtractedPathsCacheFactory", "list"), "add_1", [jr.new("BasicArrayListS", [l_max_paths])])
                Nil
            })
                Nil
            }
            jr.set_field(this, "maxConcurrentPaths", jr.as_i(l_max_concurrent_paths))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "maxPaths", jr.as_i(l_max_paths))
    jr.JNull
}

fn c1_m7__getpaths(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.gt(jr.call(jr.get_inherited(this, "BasicGeographicMapExtractedPathsCacheFactory", "list"), "size_0", []), jr.JInt(0))) {
            True -> {
            jr.ret(jr.call(jr.get_inherited(this, "BasicGeographicMapExtractedPathsCacheFactory", "list"), "removeAt_1", [jr.JInt(0)]))
            Nil
        }
            False -> {
            jr.ret(jr.new("BasicArrayListS", [jr.get_field(this, "maxPaths")]))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m8__release(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_list] = jargs
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_list, "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            jr.call(jr.call_static("BasicGeographicMapExtractedPathCacheFactory", "getInstance_0", []), "release_1", [jr.call(l_list, "get_1", [jr.get(l_index)])])
            Nil
        })
            Nil
        }
        jr.call(l_list, "clear_0", [])
        jr.call(jr.get_inherited(this, "BasicGeographicMapExtractedPathsCacheFactory", "list"), "add_1", [l_list])
    jr.JNull
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BaseBasicArrayListCache", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BasicGeographicMapExtractedPathsCacheFactory",
        "org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapExtractedPathsCacheFactory",
        "BaseBasicArrayListCache",
        [],
        False,
        [#("maxConcurrentPaths", jr.JInt(0)), #("maxPaths", jr.JInt(0))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_2", ["int", "int"], False, c1_m6__init), 
            jr.Method("getPaths_0", [], False, c1_m7__getpaths), 
            jr.Method("release_1", ["BasicArrayList"], False, c1_m8__release), 
            jr.Method("jinit_0", [], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

