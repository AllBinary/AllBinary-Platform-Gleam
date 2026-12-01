// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PathFindingNodeCostInfoFactoryBase

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("PathFindingNodeCostInfoFactoryBase", "NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE", jr.new("PathFindingNodeCostInfoFactoryBase", []))
    jr.JNull
}

fn c1_m2__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_coming_from_geographic_map_cell_position, l_geographic_map_cell_position, l_cost_from_start, l_cost_to_end] = jargs
    let l_cost_from_start = jr.as_j(l_cost_from_start)
    let l_cost_to_end = jr.as_j(l_cost_to_end)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m3__gettotalcost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_coming_from_geographic_map_cell_position, l_geographic_map_cell_position] = jargs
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
        "PathFindingNodeCostInfoFactoryBase",
        "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase",
        "Object",
        ["PathFindingNodeCostInfoFactoryBaseInterface"],
        False,
        [],
        [#("NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE", jr.JNull)],
        [
            jr.Method("create_5", ["BasicGeographicMap", "GeographicMapCellPosition", "GeographicMapCellPosition", "long", "long"], False, c1_m2__create), 
            jr.Method("getTotalCost_3", ["BasicGeographicMap", "GeographicMapCellPosition", "GeographicMapCellPosition"], False, c1_m3__gettotalcost), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

