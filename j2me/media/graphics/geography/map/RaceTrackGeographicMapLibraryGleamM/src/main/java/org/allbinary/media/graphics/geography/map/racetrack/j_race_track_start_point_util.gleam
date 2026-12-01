// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RaceTrackStartPointUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_path_finding_info, l_index] = jargs
    let l_index = jr.as_i(l_index)
        let l_list = jr.call(l_path_finding_info, "getStartPathFindingNodeList_0", [])
        let l_start_path_finding_node = jr.call(l_list, "get_1", [l_index])
        let l_geographic_map_cell_position = jr.get_field(l_start_path_finding_node, "geographicMapCellPosition")
        let l_point = jr.call(l_geographic_map_cell_position, "getPoint_0", [])
    jr.call(jr.call_static("PointFactory", "getInstance_0", []), "createXY_2", [jr.call(l_point, "getX_0", []), jr.add(jr.call(l_point, "getY_0", []), jr.call(jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", []), "getHalfCellHeight_0", []))])
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RaceTrackStartPointUtil",
        "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackStartPointUtil",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("get_3", ["BasicGeographicMap", "PathFindingInfo", "int"], True, c1_m1__get), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

