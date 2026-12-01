// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RaceTracksPathPrinter

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__printpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_list] = jargs
        let l_size = jr.as_i(jr.call(l_list, "size_0", []))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_any_type = jr.call(l_list, "get_1", [jr.get(l_index)])
            jr.call_static("PreLogUtil", "put_3", [jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("pathList.add(cellPositionFactory.getInstance")]), "append_1", [jr.call(l_any_type, "toString_0", [])]), "append_1", [jr.JStr(");")]), "toString_0", []), this, jr.JStr("printPath")])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m2__printpaths(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_list] = jargs
        let l_size = jr.as_i(jr.call(l_list, "size_0", []))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.get_static("System", "out"), "println_1", [jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr(" Path ")]), "appendint_1", [jr.get(l_index)]), "append_1", [jr.get_field(jr.call_static("CommonLabels", "getInstance_0", []), "COLON_SEP")]), "toString_0", [])])
            jr.call(this, "printPath_1", [jr.call(l_list, "get_1", [jr.get(l_index)])])
            Nil
        })
            Nil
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
        "RaceTracksPathPrinter",
        "org.allbinary.media.graphics.geography.map.racetrack.RaceTracksPathPrinter",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("printPath_1", ["BasicArrayList"], False, c1_m1__printpath), 
            jr.Method("printPaths_1", ["BasicArrayList"], False, c1_m2__printpaths), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

