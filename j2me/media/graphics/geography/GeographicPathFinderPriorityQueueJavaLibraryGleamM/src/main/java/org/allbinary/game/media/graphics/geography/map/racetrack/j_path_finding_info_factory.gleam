// Generated Code Do Not Modify
// package org.allbinary.game.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PathFindingInfoFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("PathFindingInfoFactory", "instance", jr.new("PathFindingInfoFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("PathFindingInfoFactory", "instance")
}

fn c1_m4__initmax(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_max] = jargs
    let l_max = jr.as_i(l_max)
        jr.set_static("PathFindingInfoFactory", "MAX", jr.as_i(l_max))
    jr.JNull
}

fn c1_m8__getinstancepathfindinginfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_map_array] = jargs
        let l_path_finding_info = jr.new("PathFindingInfo", [jr.call(jr.get_field(this, "pathFindingInfo"), "getPathFindingNodeCostInfoFactoryInterface_0", []), jr.new("BasicArrayListS", [jr.JInt(1)]), jr.new("BasicArrayListS", [jr.JInt(1)])])
        jr.call(jr.call_static("RaceTrackRoadsGeographicMapCellHistoryFactory", "getInstance_0", []), "init_0", [])
        jr.call(this, "init_3", [l_geographic_map_interface, l_path_finding_info, l_map_array])
        jr.call(jr.get_field(this, "pathFinder"), "init_1", [l_geographic_map_interface])
        jr.call(l_path_finding_info, "setPathFinder_1", [jr.get_field(this, "pathFinder")])
    l_path_finding_info
}

fn c1_m9__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_path_finding_info, l_map_array] = jargs
        jr.call_super("BasePathFindingInfoFactory", this, "init_3", [l_geographic_map_interface, l_path_finding_info, l_map_array])
        jr.call(this, "buildPathFindingNodes_3", [l_geographic_map_interface, l_path_finding_info, l_map_array])
    jr.JNull
}

fn c1_m10__buildpathfindingnodesforcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_path_finding_info, l_map_array, l_cell_position] = jargs
    jr.JNull
}

fn c1_m11__buildpathfindingnodes(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_path_finding_info, l_map_array] = jargs
        let l_geographic_map_cell_position_factory = jr.call(l_geographic_map_interface, "getGeographicMapCellPositionFactory_0", [])
        let l_all_binary_tiled_layer = jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", [])
        let l_total_columns = jr.as_i(jr.call(l_all_binary_tiled_layer, "getColumns_0", []))
        let l_total_rows = jr.as_i(jr.call(l_all_binary_tiled_layer, "getRows_0", []))
        {
            let l_column = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_column), l_total_columns) }, fn() { jr.incr(fn() { jr.get(l_column) }, fn(jv) { jr.set(l_column, jv) }, 1, True) Nil }, fn() {
            {
                let l_row = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_row), l_total_rows) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                jr.call(this, "buildPathFindingNodesForCellPosition_4", [l_geographic_map_interface, l_path_finding_info, l_map_array, jr.call(l_geographic_map_cell_position_factory, "getAt_2", [jr.get(l_column), jr.get(l_row)])])
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BasePathFindingInfoFactory", this, [])
    c1_jfields(this)
        jr.set_field(this, "pathFindingInfo", jr.new("PathFindingInfo", [jr.new("PathFindingNodeCostInfoFactory", [jr.get_static("PathFindingInfoFactory", "MAX")]), jr.new("BasicArrayListS", [jr.JInt(1)]), jr.new("BasicArrayListS", [jr.JInt(1)])]))
        jr.set_field(this, "pathFinder", jr.new("PathFinder", []))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PathFindingInfoFactory",
        "org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory",
        "BasePathFindingInfoFactory",
        [],
        False,
        [#("pathFindingInfo", jr.JNull), #("pathFinder", jr.JNull)],
        [#("instance", jr.JNull), #("MAX", jr.as_i(jr.JInt(32768)))],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("initMax_1", ["int"], True, c1_m4__initmax), 
            jr.Method("getInstancePathFindingInfo_2", ["BasicGeographicMap", "intArrArr"], False, c1_m8__getinstancepathfindinginfo), 
            jr.Method("init_3", ["BasicGeographicMap", "PathFindingInfo", "intArrArr"], False, c1_m9__init), 
            jr.Method("buildPathFindingNodesForCellPosition_4", ["BasicGeographicMap", "PathFindingInfo", "intArrArr", "GeographicMapCellPosition"], False, c1_m10__buildpathfindingnodesforcellposition), 
            jr.Method("buildPathFindingNodes_3", ["BasicGeographicMap", "PathFindingInfo", "intArrArr"], False, c1_m11__buildpathfindingnodes), 
            jr.Method("jinit_0", [], False, c1_jinit7)],
        c1_jfields,
        c1_jclinit,
    )
}

