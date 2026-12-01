// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PathFinderGraphVisitorBase

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__visit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graph, l_start_path_finding_node_list, l_end_path_finding_node_list] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m2__fixpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start_path_finding_node_list, l_end_path_finding_node_list, l_path_list] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m3__isvalid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graph_path] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m4__getinvalidreason(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graph_path] = jargs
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
        "PathFinderGraphVisitorBase",
        "org.allbinary.media.graphics.geography.pathfinding.PathFinderGraphVisitorBase",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("visit_3", ["Object", "BasicArrayList", "BasicArrayList"], False, c1_m1__visit), 
            jr.Method("fixPath_3", ["BasicArrayList", "BasicArrayList", "BasicArrayList"], False, c1_m2__fixpath), 
            jr.Method("isValid_1", ["Object"], False, c1_m3__isvalid), 
            jr.Method("getInvalidReason_1", ["Object"], False, c1_m4__getinvalidreason), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

