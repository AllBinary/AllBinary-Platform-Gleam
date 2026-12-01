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

fn c1_m2__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_going_to_geographic_map_cell_position, l_geographic_map_cell_position, l_cost_from_start, l_cost_to_end] = jargs
    let l_cost_from_start = jr.as_j(l_cost_from_start)
    let l_cost_to_end = jr.as_j(l_cost_to_end)
    jr.JNull
}

fn c1_m3__gettotalcost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_coming_from_geographic_map_cell_position, l_geographic_map_cell_position] = jargs
        let l_geographic_map_cell_type = jr.call(l_geographic_map_interface, "getCellTypeAt_1", [l_coming_from_geographic_map_cell_position])
        let l_geographic_map_cell_type2 = jr.call(l_geographic_map_interface, "getCellTypeAt_1", [l_geographic_map_cell_position])
        let l_race_track_geographic_map_cell_type = l_geographic_map_cell_type
        let l_race_track_geographic_map_cell_type2 = l_geographic_map_cell_type2
    jr.as_j(jr.add(jr.to_j(jr.call(l_race_track_geographic_map_cell_type, "getTravelCost_0", [])), jr.to_j(jr.call(l_race_track_geographic_map_cell_type2, "getTravelCost_0", []))))
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_max] = jargs
    let l_max = jr.as_i(l_max)
    jr.super_init("PathFindingNodeCostInfoFactoryBase", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PathFindingNodeCostInfoFactory",
        "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory",
        "PathFindingNodeCostInfoFactoryBase",
        [],
        False,
        [],
        [],
        [
            jr.Method("create_5", ["BasicGeographicMap", "GeographicMapCellPosition", "GeographicMapCellPosition", "long", "long"], False, c1_m2__create), 
            jr.Method("getTotalCost_3", ["BasicGeographicMap", "GeographicMapCellPosition", "GeographicMapCellPosition"], False, c1_m3__gettotalcost), 
            jr.Method("jinit_1", ["int"], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

