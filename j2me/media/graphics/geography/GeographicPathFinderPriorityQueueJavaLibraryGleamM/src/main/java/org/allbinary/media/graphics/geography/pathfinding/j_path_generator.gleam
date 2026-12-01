// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PathGenerator

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("PathGenerator", "SINGLETON", jr.new("PathGenerator", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("PathGenerator", "SINGLETON")
}

fn c1_m4__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_total_paths] = jargs
    let l_total_paths = jr.as_i(l_total_paths)
    jr.JNull
}

fn c1_m5__getinstancenocache(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_path_finding_info, l_total_paths] = jargs
    let l_total_paths = jr.as_i(l_total_paths)
        let l_geographic_map_cell_position_basic_array_list = jr.call(this, "create_3", [l_geographic_map_interface, l_path_finding_info, l_total_paths])
    l_geographic_map_cell_position_basic_array_list
}

fn c1_m6__createlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_geographic_map_cell_history, l_path_finding_info, l_total_paths] = jargs
    let l_total_paths = jr.as_i(l_total_paths)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m7__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_path_finding_info, l_total_paths] = jargs
    let l_total_paths = jr.as_i(l_total_paths)
        let l_start_path_finding_node_list = jr.call(l_path_finding_info, "getStartPathFindingNodeList_0", [])
        let l_end_path_finding_node_list = jr.call(l_path_finding_info, "getEndPathFindingNodeList_0", [])
        let l_geographic_path_finder_interface = jr.call(l_path_finding_info, "getPathFinder_0", [])
        let l_geographic_map_cell_position_basic_array_list = jr.call(l_geographic_path_finder_interface, "searchTotalPath_3", [l_start_path_finding_node_list, l_end_path_finding_node_list, l_total_paths])
    l_geographic_map_cell_position_basic_array_list
}

fn c1_m8__createn(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_path_finding_info, l_total_paths, l_multipass_state] = jargs
    let l_total_paths = jr.as_i(l_total_paths)
        let l_start_path_finding_node_list = jr.call(l_path_finding_info, "getStartPathFindingNodeList_0", [])
        let l_end_path_finding_node_list = jr.call(l_path_finding_info, "getEndPathFindingNodeList_0", [])
        let l_geographic_path_finder_interface = jr.call(l_path_finding_info, "getPathFinder_0", [])
        let l_geographic_map_cell_position_basic_array_list = jr.call(l_geographic_path_finder_interface, "searchTotalPathN_4", [l_start_path_finding_node_list, l_end_path_finding_node_list, l_total_paths, l_multipass_state])
    l_geographic_map_cell_position_basic_array_list
}

fn c1_m9__isvalid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_list, l_geographic_map_cell_history] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PathGenerator",
        "org.allbinary.media.graphics.geography.pathfinding.PathGenerator",
        "Object",
        ["PathGeneratorInterface"],
        False,
        [],
        [#("SINGLETON", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_2", ["Object", "int"], False, c1_m4__init), 
            jr.Method("getInstanceNoCache_3", ["BasicGeographicMap", "PathFindingInfo", "int"], False, c1_m5__getinstancenocache), 
            jr.Method("createList_4", ["BasicGeographicMap", "GeographicMapCellHistory", "PathFindingInfo", "int"], False, c1_m6__createlist), 
            jr.Method("create_3", ["BasicGeographicMap", "PathFindingInfo", "int"], False, c1_m7__create), 
            jr.Method("createN_4", ["BasicGeographicMap", "PathFindingInfo", "int", "MultipassState"], False, c1_m8__createn), 
            jr.Method("isValid_2", ["BasicArrayList", "GeographicMapCellHistory"], False, c1_m9__isvalid), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

