// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PathFindingNodeCostInfoFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_going_to_geographic_map_cell_position, l_geographic_map_cell_position, l_cost_from_start, l_cost_to_end] = jargs
    let l_cost_from_start = jr.as_j(l_cost_from_start)
    let l_cost_to_end = jr.as_j(l_cost_to_end)
        jr.call(this, "getInstance_4", [l_going_to_geographic_map_cell_position, l_geographic_map_cell_position, l_cost_from_start, l_cost_to_end])
    jr.JNull
}

fn c1_m4__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_going_to_geographic_map_cell_position, l_geographic_map_cell_position, l_cost_from_start, l_cost_to_end] = jargs
    let l_cost_from_start = jr.as_j(l_cost_from_start)
    let l_cost_to_end = jr.as_j(l_cost_to_end)
        let l_path_finding_node_cost_info = jr.cell(jr.call(this, "getInstance_2", [l_going_to_geographic_map_cell_position, l_geographic_map_cell_position]))
        case jr.truth(jr.eq(jr.get(l_path_finding_node_cost_info), jr.JNull)) {
            True -> {
            jr.set(l_path_finding_node_cost_info, jr.new("PathFindingNodeCostInfo", [l_cost_from_start, l_cost_to_end]))
            jr.call(jr.get(l_path_finding_node_cost_info), "setCalculatedTotalCost_0", [])
            jr.aset(jr.aget(jr.get_field(this, "pathFindingNodeCostInfoAdjacencyList"), jr.call(l_geographic_map_cell_position, "getId_0", [])), jr.call(l_going_to_geographic_map_cell_position, "getId_0", []), jr.get(l_path_finding_node_cost_info))
            Nil
        }
            False -> {
            jr.call(jr.get(l_path_finding_node_cost_info), "setCostFromStart_1", [l_cost_from_start])
            jr.call(jr.get(l_path_finding_node_cost_info), "setCostToEnd_1", [l_cost_to_end])
            jr.call(jr.get(l_path_finding_node_cost_info), "setCalculatedTotalCost_0", [])
            Nil
        }
        }
    jr.get(l_path_finding_node_cost_info)
}

fn c1_m5__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_going_to_from_geographic_map_cell_position, l_geographic_map_cell_position] = jargs
    jr.aget(jr.aget(jr.get_field(this, "pathFindingNodeCostInfoAdjacencyList"), jr.call(l_geographic_map_cell_position, "getId_0", [])), jr.call(l_going_to_from_geographic_map_cell_position, "getId_0", []))
}

fn c1_m6__gettotalcost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_coming_from_geographic_map_cell_position, l_geographic_map_cell_position] = jargs
    jr.as_j(jr.get_field(jr.call(this, "getInstance_2", [l_coming_from_geographic_map_cell_position, l_geographic_map_cell_position]), "totalCostP"))
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_max] = jargs
    let l_max = jr.as_i(l_max)
    jr.super_init("PathFindingNodeCostInfoFactoryBase", this, [])
    c1_jfields(this)
        jr.set_field(this, "pathFindingNodeCostInfoAdjacencyList", jr.new_array("L", 2, [l_max, l_max]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PathFindingNodeCostInfoFactory",
        "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory",
        "PathFindingNodeCostInfoFactoryBase",
        [],
        False,
        [#("pathFindingNodeCostInfoAdjacencyList", jr.JNull)],
        [],
        [
            jr.Method("create_5", ["BasicGeographicMap", "GeographicMapCellPosition", "GeographicMapCellPosition", "long", "long"], False, c1_m3__create), 
            jr.Method("getInstance_4", ["GeographicMapCellPosition", "GeographicMapCellPosition", "long", "long"], False, c1_m4__getinstance), 
            jr.Method("getInstance_2", ["GeographicMapCellPosition", "GeographicMapCellPosition"], False, c1_m5__getinstance), 
            jr.Method("getTotalCost_3", ["BasicGeographicMap", "GeographicMapCellPosition", "GeographicMapCellPosition"], False, c1_m6__gettotalcost), 
            jr.Method("jinit_1", ["int"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

