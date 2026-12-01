// Generated Code Do Not Modify
// package org.allbinary.game.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PathFindingInfoFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "MAX_DIRECTIONS", jr.as_i(jr.JInt(4)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("PathFindingInfoFactory", "instance")
}

fn c1_m3__initmax(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_max] = jargs
    let l_max = jr.as_i(l_max)
        jr.set_static("PathFindingInfoFactory", "instance", jr.new("PathFindingInfoFactory", [jr.new("SimplePathFinderGraphVisitorFactory", [jr.JInt(1), jr.JInt(1), jr.get_static("Integer", "MAX_VALUE")]), l_max]))
    jr.JNull
}

fn c1_m10__getinstancepathfindinginfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_map_array] = jargs
        let l_path_finding_info = jr.new("PathFindingInfo", [jr.call(jr.get_field(this, "pathFindingInfo"), "getPathFindingNodeCostInfoFactoryInterface_0", []), jr.new("BasicArrayListS", [jr.JInt(1)]), jr.new("BasicArrayListS", [jr.JInt(1)])])
        jr.call(jr.call_static("RaceTrackRoadsGeographicMapCellHistoryFactory", "getInstance_0", []), "init_0", [])
        jr.call(this, "init_3", [l_geographic_map_interface, l_path_finding_info, l_map_array])
        jr.call(jr.get_field(this, "basicGeographicMapPathFinder"), "init_3", [l_geographic_map_interface, jr.get_field(this, "basicGeographicMapGraph"), jr.call(jr.get_field(this, "pathFinderGraphVisitorFactoryInterface"), "getInstance_1", [l_geographic_map_interface])])
        jr.call(l_path_finding_info, "setPathFinder_1", [jr.get_field(this, "basicGeographicMapPathFinder")])
    l_path_finding_info
}

fn c1_m11__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_path_finding_info, l_map_array] = jargs
        jr.call_super("BasePathFindingInfoFactory", this, "init_3", [l_geographic_map_interface, l_path_finding_info, l_map_array])
        jr.call(this, "buildPathFindingNodes_3", [l_geographic_map_interface, l_path_finding_info, l_map_array])
    jr.JNull
}

fn c1_m12__buildpathfindingnodesforcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_path_finding_info, l_map_array, l_cell_position] = jargs
        let l_geographic_map_cell_position_factory = jr.call(l_geographic_map_interface, "getGeographicMapCellPositionFactory_0", [])
        let l_cell_type_id = jr.as_i(jr.aget(jr.aget(l_map_array, jr.call(l_cell_position, "getRow_0", [])), jr.call(l_cell_position, "getColumn_0", [])))
        let l_geographic_map_cell_type = jr.call(jr.call_static("GeographicMapCellTypeFactory", "getInstance_0", []), "get_1", [jr.call(l_geographic_map_interface, "getCellTypeFromMapCellTypeInt_1", [l_cell_type_id])])
        let l_race_track_geographic_map_cell_type = l_geographic_map_cell_type
        let l_all_binary_tiled_layer = jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", [])
        let l_path_finding_node_cost_info_factory_interface = jr.call(l_path_finding_info, "getPathFindingNodeCostInfoFactoryInterface_0", [])
        let l_basic_geographic_map_util = jr.call_static("BasicGeographicMapUtil", "getInstance_0", [])
        let l_row = jr.cell(jr.as_i(jr.JInt(0)))
        let l_column = jr.cell(jr.as_i(jr.JInt(0)))
        let l_going_to_geographic_map_cell_position = jr.cell(jr.JNull)
        let l_cost_from_start = jr.cell(jr.as_i(jr.JInt(0)))
        let l_cost_to_end = jr.cell(jr.as_i(jr.JInt(0)))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), jr.get_field(this, "MAX_DIRECTIONS")) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_row, jr.as_i(jr.call(l_basic_geographic_map_util, "getBorderingRow_2", [jr.get(l_index), l_cell_position])))
            jr.set(l_column, jr.as_i(jr.call(l_basic_geographic_map_util, "getBorderingColumn_2", [jr.get(l_index), l_cell_position])))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(jr.get(l_row), jr.call(l_all_binary_tiled_layer, "getRows_0", []))) { True -> jr.lt(jr.get(l_column), jr.call(l_all_binary_tiled_layer, "getColumns_0", [])) False -> jr.JBool(False) }) { True -> jr.ge(jr.get(l_row), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.ge(jr.get(l_column), jr.JInt(0)) False -> jr.JBool(False) }) {
                True -> {
                jr.set(l_going_to_geographic_map_cell_position, jr.call(l_geographic_map_cell_position_factory, "getAt_2", [jr.get(l_column), jr.get(l_row)]))
                jr.set(l_cost_from_start, jr.as_i(jr.call(l_race_track_geographic_map_cell_type, "getTravelCost_0", [])))
                jr.set(l_cost_to_end, jr.as_i(jr.get(l_cost_from_start)))
                jr.call(l_path_finding_node_cost_info_factory_interface, "create_5", [l_geographic_map_interface, jr.get(l_going_to_geographic_map_cell_position), l_cell_position, jr.get(l_cost_from_start), jr.get(l_cost_to_end)])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m13__buildpathfindingnodes(this: jr.V, jargs: List(jr.V)) -> jr.V {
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

fn c1_jinit9(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finder_graph_visitor_factory_interface, l_max] = jargs
    let l_max = jr.as_i(l_max)
    jr.super_init("BasePathFindingInfoFactory", this, [])
    c1_jfields(this)
        let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
        jr.call_static("PreLogUtil", "put_3", [jr.JStr("Using Dynamic Path Finding"), this, jr.get_field(l_common_strings, "GET_INSTANCE")])
        jr.set_field(this, "basicGeographicMapPathFinder", jr.new("BasicGeographicMapPathFinder", [l_max]))
        jr.set_field(this, "pathFindingInfo", jr.new("PathFindingInfo", [jr.new("PathFindingNodeCostInfoFactory", [l_max]), jr.new("BasicArrayListS", [jr.JInt(1)]), jr.new("BasicArrayListS", [jr.JInt(1)])]))
        jr.set_field(this, "basicGeographicMapGraph", jr.new("BasicGeographicMapGraph", [jr.call(jr.get_field(this, "pathFindingInfo"), "getPathFindingNodeCostInfoFactoryInterface_0", [])]))
        jr.set_field(this, "pathFinderGraphVisitorFactoryInterface", l_path_finder_graph_visitor_factory_interface)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PathFindingInfoFactory",
        "org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory",
        "BasePathFindingInfoFactory",
        [],
        False,
        [#("MAX_DIRECTIONS", jr.JInt(0)), #("pathFindingInfo", jr.JNull), #("basicGeographicMapGraph", jr.JNull), #("basicGeographicMapPathFinder", jr.JNull), #("pathFinderGraphVisitorFactoryInterface", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("initMax_1", ["int"], True, c1_m3__initmax), 
            jr.Method("getInstancePathFindingInfo_2", ["BasicGeographicMap", "intArrArr"], False, c1_m10__getinstancepathfindinginfo), 
            jr.Method("init_3", ["BasicGeographicMap", "PathFindingInfo", "intArrArr"], False, c1_m11__init), 
            jr.Method("buildPathFindingNodesForCellPosition_4", ["BasicGeographicMap", "PathFindingInfo", "intArrArr", "GeographicMapCellPosition"], False, c1_m12__buildpathfindingnodesforcellposition), 
            jr.Method("buildPathFindingNodes_3", ["BasicGeographicMap", "PathFindingInfo", "intArrArr"], False, c1_m13__buildpathfindingnodes), 
            jr.Method("jinit_2", ["PathFinderGraphVisitorFactoryBase", "int"], False, c1_jinit9)],
        c1_jfields,
        c1_jclinit,
    )
}

