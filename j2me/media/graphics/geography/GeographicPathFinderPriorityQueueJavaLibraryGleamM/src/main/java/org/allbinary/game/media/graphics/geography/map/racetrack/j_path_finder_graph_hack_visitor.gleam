// Generated Code Do Not Modify
// package org.allbinary.game.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PathFinderGraphHackVisitor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__visit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graph, l_start_path_finding_node_list, l_end_path_finding_node_list] = jargs
        jr.call(this, "fixStart_2", [l_graph, l_start_path_finding_node_list])
        jr.call(this, "fixEnd_2", [l_graph, l_end_path_finding_node_list])
        jr.call(this, "fixOverPassEdges_1", [l_graph])
    jr.JNull
}

fn c1_m3__fixstart(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graph, l_start_path_finding_node_list] = jargs
    jr.JNull
}

fn c1_m4__fixend(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graph, l_end_path_finding_node_list] = jargs
    jr.JNull
}

fn c1_m5__fixoverpassedges(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graph] = jargs
    jr.JNull
}

fn c1_m6__fixpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start_path_finding_node_list, l_end_path_finding_node_list, l_path_list] = jargs
    jr.JNull
}

fn c1_m7__removeoverpassedges(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_list] = jargs
    jr.JNull
}

fn c1_m8__isvalid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graph_path] = jargs
    jr.JBool(False)
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_edge_minimum, l_min_path_weight, l_max_path_weight] = jargs
    let l_edge_minimum = jr.as_i(l_edge_minimum)
    let l_min_path_weight = jr.as_i(l_min_path_weight)
    let l_max_path_weight = jr.as_i(l_max_path_weight)
        jr.super_init("BasePathFinderGraphVisitor", this, [l_geographic_map_interface, l_edge_minimum, l_min_path_weight, l_max_path_weight])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PathFinderGraphHackVisitor",
        "org.allbinary.game.media.graphics.geography.map.racetrack.PathFinderGraphHackVisitor",
        "BasePathFinderGraphVisitor",
        [],
        False,
        [],
        [],
        [
            jr.Method("visit_3", ["Object", "BasicArrayList", "BasicArrayList"], False, c1_m2__visit), 
            jr.Method("fixStart_2", ["Object", "BasicArrayList"], False, c1_m3__fixstart), 
            jr.Method("fixEnd_2", ["Object", "BasicArrayList"], False, c1_m4__fixend), 
            jr.Method("fixOverPassEdges_1", ["Object"], False, c1_m5__fixoverpassedges), 
            jr.Method("fixPath_3", ["BasicArrayList", "BasicArrayList", "BasicArrayList"], False, c1_m6__fixpath), 
            jr.Method("removeOverPassEdges_1", ["BasicArrayList"], False, c1_m7__removeoverpassedges), 
            jr.Method("isValid_1", ["Object"], False, c1_m8__isvalid), 
            jr.Method("jinit_4", ["BasicGeographicMap", "int", "int", "int"], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

