// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PathFindingNodeCost

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "commonSeps", jr.call_static("CommonSeps", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("PathFindingNodeCost", "NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY", jr.new_array("L", 2, [jr.JInt(0), jr.JInt(0)]))
    jr.JNull
}

fn c1_m5__getpathfindingnodecostinfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "pathFindingNodeCostInfoP")
}

fn c1_m6__setpathfindingnodecostinfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_node_cost_info] = jargs
        jr.set_field(this, "pathFindingNodeCostInfoP", l_path_finding_node_cost_info)
    jr.JNull
}

fn c1_m7__compareto(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_node_cost] = jargs
    jr.as_i(jr.call(jr.get_field(this, "pathFindingNodeCostInfoP"), "compareTo_1", [jr.get_field(l_path_finding_node_cost, "pathFindingNodeCostInfoP")]))
}

fn c1_m8__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.call_inherited(this, "PathFindingNodeCost", "getClass_0", []), "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.call_static("CommonLabels", "getInstance_0", []), "COLON_SEP")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.call(this, "getPathFindingNodeCostInfo_0", []), "toString_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Path: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.get_inherited(this, "PathFindingNodeCost", "geographicMapCellPosition"), "toString_0", [])])
        let l_path_finding_node = jr.cell(jr.get_inherited(this, "PathFindingNodeCost", "parent"))
        jr.while_loop("", fn() { jr.ne(jr.get(l_path_finding_node), jr.JNull) }, fn() {
            jr.call(l_string_buffer, "append_1", [jr.call(jr.get_field(jr.get(l_path_finding_node), "geographicMapCellPosition"), "toString_0", [])])
            jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
            jr.set(l_path_finding_node, jr.get_field(jr.get(l_path_finding_node), "parent"))
            Nil
        })
    jr.call(l_string_buffer, "toString_0", [])
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_parent, l_geographic_map_cell_position, l_path_finding_node_cost_info] = jargs
        jr.super_init("PathFindingNode", this, [l_parent, l_geographic_map_cell_position])
        c1_jfields(this)
        jr.set_field(this, "pathFindingNodeCostInfoP", l_path_finding_node_cost_info)
        case jr.truth(jr.eq(jr.get_inherited(this, "PathFindingNodeCost", "geographicMapCellPosition"), jr.JNull)) {
            True -> {
            jr.throw(jr.new("Exception", [jr.JStr("No GeographicMapCellPosition")]))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.eq(jr.call(this, "getPathFindingNodeCostInfo_0", []), jr.JNull)) {
            True -> {
            jr.throw(jr.new("Exception", [jr.JStr("No PathFindingNodeCostInfo")]))
            Nil
        }
            False -> Nil
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PathFindingNodeCost",
        "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCost",
        "PathFindingNode",
        ["Comparable"],
        False,
        [#("commonSeps", jr.JNull), #("pathFindingNodeCostInfoP", jr.JNull)],
        [#("NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY", jr.JNull)],
        [
            jr.Method("getPathFindingNodeCostInfo_0", [], False, c1_m5__getpathfindingnodecostinfo), 
            jr.Method("setPathFindingNodeCostInfo_1", ["PathFindingNodeCostInfo"], False, c1_m6__setpathfindingnodecostinfo), 
            jr.Method("compareTo_1", ["PathFindingNodeCost"], False, c1_m7__compareto), 
            jr.Method("toString_0", [], False, c1_m8__tostring), 
            jr.Method("jinit_3", ["Object", "GeographicMapCellPosition", "PathFindingNodeCostInfo"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

