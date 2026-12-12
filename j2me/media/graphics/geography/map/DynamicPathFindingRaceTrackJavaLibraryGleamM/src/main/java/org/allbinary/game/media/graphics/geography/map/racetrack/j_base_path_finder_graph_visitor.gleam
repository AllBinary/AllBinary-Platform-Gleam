// Generated Code Do Not Modify
// package org.allbinary.game.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BasePathFinderGraphVisitor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m6__visit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graph, l_start_path_finding_node_list, l_end_path_finding_node_list] = jargs
    jr.JNull
}

fn c1_m7__fixpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start_path_finding_node_list, l_end_path_finding_node_list, l_path_list] = jargs
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_start_path_finding_node_list, "size_0", []), jr.JInt(1))))
            jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_start_path_finding_node = jr.call(l_start_path_finding_node_list, "get_1", [jr.get(l_index)])
            jr.call(l_path_list, "remove_1", [jr.get_field(l_start_path_finding_node, "geographicMapCellPosition")])
            jr.call(l_path_list, "addAt_2", [jr.JInt(0), jr.get_field(l_start_path_finding_node, "geographicMapCellPosition")])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m8__isvalid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graph_path] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(jr.gt(jr.call(jr.call(l_graph_path, "getEdgeList_0", []), "size_0", []), jr.get_field(this, "edgeMinimum"))) { True -> jr.lt(jr.call(l_graph_path, "getWeight_0", []), jr.to_j(jr.get_field(this, "maxPathWeight"))) False -> jr.JBool(False) }) { True -> jr.gt(jr.call(l_graph_path, "getWeight_0", []), jr.to_j(jr.get_field(this, "minPathWeight"))) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(False))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m9__getinvalidreason(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graph_path] = jargs
        let l_string_buffer = jr.new("StringMaker", [])
        case jr.truth(jr.lt(jr.call(jr.call(l_graph_path, "getEdgeList_0", []), "size_0", []), jr.get_field(this, "edgeMinimum"))) {
            True -> {
            jr.call(l_string_buffer, "append_1", [jr.concat(jr.JStr("Ignoring Small: "), jr.call(jr.call(l_graph_path, "getEdgeList_0", []), "size_0", []))])
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.le(jr.call(l_graph_path, "getWeight_0", []), jr.to_j(jr.get_field(this, "minPathWeight")))) {
            True -> {
            jr.call(l_string_buffer, "append_1", [jr.concat(jr.JStr(" Low Weighted Path: "), jr.call(l_graph_path, "getWeight_0", []))])
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.ge(jr.call(l_graph_path, "getWeight_0", []), jr.to_j(jr.get_field(this, "maxPathWeight")))) {
            True -> {
            jr.call(l_string_buffer, "append_1", [jr.concat(jr.JStr(" To High Weighted Path: "), jr.call(l_graph_path, "getWeight_0", []))])
            Nil
        }
            False -> Nil
        }
    jr.call(l_string_buffer, "toString_0", [])
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_edge_minimum, l_min_path_weight, l_max_path_weight] = jargs
    let l_edge_minimum = jr.as_i(l_edge_minimum)
    let l_min_path_weight = jr.as_i(l_min_path_weight)
    let l_max_path_weight = jr.as_i(l_max_path_weight)
    jr.super_init("PathFinderGraphVisitorBase", this, [])
    c1_jfields(this)
        jr.set_field(this, "geographicMapInterface", l_geographic_map_interface)
        jr.set_field(this, "edgeMinimum", jr.as_i(l_edge_minimum))
        jr.set_field(this, "minPathWeight", jr.as_i(l_min_path_weight))
        jr.set_field(this, "maxPathWeight", jr.as_i(l_max_path_weight))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BasePathFinderGraphVisitor",
        "org.allbinary.game.media.graphics.geography.map.racetrack.BasePathFinderGraphVisitor",
        "PathFinderGraphVisitorBase",
        [],
        False,
        [#("geographicMapInterface", jr.JNull), #("edgeMinimum", jr.JInt(0)), #("minPathWeight", jr.JInt(0)), #("maxPathWeight", jr.JInt(0))],
        [],
        [
            jr.Method("visit_3", ["SimpleWeightedGraph", "BasicArrayList", "BasicArrayList"], False, c1_m6__visit), 
            jr.Method("fixPath_3", ["BasicArrayList", "BasicArrayList", "BasicArrayList"], False, c1_m7__fixpath), 
            jr.Method("isValid_1", ["GraphPath"], False, c1_m8__isvalid), 
            jr.Method("getInvalidReason_1", ["GraphPath"], False, c1_m9__getinvalidreason), 
            jr.Method("jinit_4", ["BasicGeographicMap", "int", "int", "int"], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

