// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PathFindingNodeCostInfo

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "pathFindingNodeCostInfoData", jr.call_static("PathFindingNodeCostInfoData", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m6__setcosttoend(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cost_to_end] = jargs
    let l_cost_to_end = jr.as_j(l_cost_to_end)
        jr.set_field(this, "costToEndP", jr.as_j(l_cost_to_end))
    jr.JNull
}

fn c1_m7__settotalcost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_total_cost] = jargs
    let l_total_cost = jr.as_j(l_total_cost)
        jr.set_field(this, "totalCostP", jr.as_j(l_total_cost))
    jr.JNull
}

fn c1_m8__setcalculatedtotalcost(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "totalCostP", jr.as_j(jr.add(jr.get_field(this, "costFromStartP"), jr.get_field(this, "costToEndP"))))
        case jr.truth(jr.gt(jr.get_field(this, "totalCostP"), jr.to_j(jr.get_field(jr.get_field(this, "pathFindingNodeCostInfoData"), "MAX_NODE_COST")))) {
            True -> {
            jr.throw(jr.new("Exception", [jr.JStr("Max Cost Exceeded")]))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m9__setcostfromstart(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cost] = jargs
    let l_cost = jr.as_j(l_cost)
        jr.set_field(this, "costFromStartP", jr.as_j(l_cost))
    jr.JNull
}

fn c1_m10__addcostfromstart(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cost] = jargs
    let l_cost = jr.as_j(l_cost)
        jr.compound(fn() { jr.get_field(this, "costFromStartP") }, fn(jv) { jr.add(jv, l_cost) }, fn(jv) { jr.set_field(this, "costFromStartP", jv) })
    jr.JNull
}

fn c1_m11__compareto(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_node_cost_info] = jargs
    jr.method(fn() {
            case jr.truth(jr.lt(jr.get_field(this, "totalCostP"), jr.get_field(l_path_finding_node_cost_info, "totalCostP"))) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(-1)))
            Nil
        }
            False -> case jr.truth(jr.gt(jr.get_field(this, "totalCostP"), jr.get_field(l_path_finding_node_cost_info, "totalCostP"))) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(1)))
            Nil
        }
            False -> Nil
        }
        }
            jr.ret(jr.as_i(jr.JInt(0)))
        jr.JNull
    })
}

fn c1_m12__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.call_inherited(this, "PathFindingNodeCostInfo", "getClass_0", []), "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.call_static("CommonLabels", "getInstance_0", []), "COLON_SEP")])
        jr.call(l_string_buffer, "append_1", [jr.JStr("CostFromStart: ")])
        jr.call(l_string_buffer, "appendlong_1", [jr.get_field(this, "costFromStartP")])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" CostToEnd: ")])
        jr.call(l_string_buffer, "appendlong_1", [jr.get_field(this, "costToEndP")])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" TotalCost: ")])
        jr.call(l_string_buffer, "appendlong_1", [jr.get_field(this, "totalCostP")])
    jr.call(l_string_buffer, "toString_0", [])
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cost_from_start, l_cost_to_goal] = jargs
    let l_cost_from_start = jr.as_j(l_cost_from_start)
    let l_cost_to_goal = jr.as_j(l_cost_to_goal)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "costFromStartP", jr.as_j(l_cost_from_start))
        jr.set_field(this, "costToEndP", jr.as_j(l_cost_to_goal))
        jr.call(this, "setCalculatedTotalCost_0", [])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PathFindingNodeCostInfo",
        "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfo",
        "Object",
        ["Comparable"],
        False,
        [#("pathFindingNodeCostInfoData", jr.JNull), #("costFromStartP", jr.JLong(0)), #("costToEndP", jr.JLong(0)), #("totalCostP", jr.JLong(0))],
        [],
        [
            jr.Method("setCostToEnd_1", ["long"], False, c1_m6__setcosttoend), 
            jr.Method("setTotalCost_1", ["long"], False, c1_m7__settotalcost), 
            jr.Method("setCalculatedTotalCost_0", [], False, c1_m8__setcalculatedtotalcost), 
            jr.Method("setCostFromStart_1", ["long"], False, c1_m9__setcostfromstart), 
            jr.Method("addCostFromStart_1", ["long"], False, c1_m10__addcostfromstart), 
            jr.Method("compareTo_1", ["PathFindingNodeCostInfo"], False, c1_m11__compareto), 
            jr.Method("toString_0", [], False, c1_m12__tostring), 
            jr.Method("jinit_2", ["long", "long"], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

