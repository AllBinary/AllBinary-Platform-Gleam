// Generated Code Do Not Modify
// package org.allbinary.game.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PathFinderGraphHackVisitor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__visit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graph, l_start_path_finding_node_list, l_end_path_finding_node_list] = jargs
        jr.call(this, "fixStart_2", [l_graph, l_start_path_finding_node_list])
        jr.call(this, "fixEnd_2", [l_graph, l_end_path_finding_node_list])
        jr.call(this, "fixOverPassEdges_1", [l_graph])
    jr.JNull
}

fn c1_m4__fixstart(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graph, l_start_path_finding_node_list] = jargs
        let l_geographic_map_cell_position_factory = jr.call(jr.get_inherited(this, "PathFinderGraphHackVisitor", "geographicMapInterface"), "getGeographicMapCellPositionFactory_0", [])
        let l_tiled_layer = jr.call(jr.get_inherited(this, "PathFinderGraphHackVisitor", "geographicMapInterface"), "getAllBinaryTiledLayer_0", [])
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_start_path_finding_node_list, "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_start_path_finding_node = jr.call(l_start_path_finding_node_list, "get_1", [jr.get(l_index)])
            let l_geographic_map_cell_position = jr.get_field(l_start_path_finding_node, "geographicMapCellPosition")
            let l_column = jr.as_i(jr.call(l_geographic_map_cell_position, "getColumn_0", []))
            let l_row = jr.as_i(jr.call(l_geographic_map_cell_position, "getRow_0", []))
            let l_next_row = jr.as_i(jr.add(l_row, jr.JInt(1)))
            case jr.truth(jr.call(l_tiled_layer, "isOnTileLayer_2", [l_column, l_next_row])) {
                True -> {
                let l_geographic_map_cell_position_neighbor = jr.call(l_geographic_map_cell_position_factory, "getAt_2", [l_column, l_next_row])
                jr.call(l_graph, "removeEdge_2", [l_geographic_map_cell_position, l_geographic_map_cell_position_neighbor])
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

fn c1_m5__fixend(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graph, l_end_path_finding_node_list] = jargs
        let l_geographic_map_cell_position_factory = jr.call(jr.get_inherited(this, "PathFinderGraphHackVisitor", "geographicMapInterface"), "getGeographicMapCellPositionFactory_0", [])
        let l_tiled_layer = jr.call(jr.get_inherited(this, "PathFinderGraphHackVisitor", "geographicMapInterface"), "getAllBinaryTiledLayer_0", [])
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_end_path_finding_node_list, "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_end_path_finding_node = jr.call(l_end_path_finding_node_list, "get_1", [jr.get(l_index)])
            let l_geographic_map_cell_position = jr.get_field(l_end_path_finding_node, "geographicMapCellPosition")
            jr.call(l_graph, "addVertex_1", [l_geographic_map_cell_position])
            let l_column = jr.as_i(jr.call(l_geographic_map_cell_position, "getColumn_0", []))
            let l_row = jr.as_i(jr.call(l_geographic_map_cell_position, "getRow_0", []))
            let l_next_row = jr.as_i(jr.add(l_row, jr.JInt(1)))
            case jr.truth(jr.call(l_tiled_layer, "isOnTileLayer_2", [l_column, l_next_row])) {
                True -> {
                let l_geographic_map_cell_position_neighbor = jr.call(l_geographic_map_cell_position_factory, "getAt_2", [l_column, l_next_row])
                jr.call(l_graph, "addEdge_2", [l_geographic_map_cell_position, l_geographic_map_cell_position_neighbor])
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

fn c1_m6__fixoverpassedges(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graph] = jargs
        let l_geographic_map_cell_position_factory = jr.call(jr.get_inherited(this, "PathFinderGraphHackVisitor", "geographicMapInterface"), "getGeographicMapCellPositionFactory_0", [])
        let l_race_track_geographic_map = jr.get_inherited(this, "PathFinderGraphHackVisitor", "geographicMapInterface")
        let l__cell_position_array = jr.call(jr.call(l_race_track_geographic_map, "getRaceTrackData_0", []), "getOverPassGeographicMapCellPositionArray_0", [])
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.alen(l__cell_position_array), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_over_pass_geographic_map_cell_position = jr.aget(l__cell_position_array, jr.get(l_index))
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.concat(jr.concat(jr.concat(jr.JStr("Fixing Over Pass: "), jr.call(l_over_pass_geographic_map_cell_position, "getColumn_0", [])), jr.JStr(", ")), jr.call(l_over_pass_geographic_map_cell_position, "getRow_0", [])), this, jr.JStr("fixOverPassEdges")])
            let l_under_pass_geographic_map_cell_position = jr.call(l_geographic_map_cell_position_factory, "getAt_2", [jr.call(l_over_pass_geographic_map_cell_position, "getColumn_0", []), jr.call(l_over_pass_geographic_map_cell_position, "getRow_0", [])])
            let l_right_under_pass_geographic_map_cell_position = jr.call(l_geographic_map_cell_position_factory, "getAt_2", [jr.add(jr.call(l_over_pass_geographic_map_cell_position, "getColumn_0", []), jr.JInt(1)), jr.call(l_over_pass_geographic_map_cell_position, "getRow_0", [])])
            let l_left_under_pass_geographic_map_cell_position = jr.call(l_geographic_map_cell_position_factory, "getAt_2", [jr.sub(jr.call(l_over_pass_geographic_map_cell_position, "getColumn_0", []), jr.JInt(1)), jr.call(l_over_pass_geographic_map_cell_position, "getRow_0", [])])
            jr.call(l_graph, "removeEdge_2", [l_under_pass_geographic_map_cell_position, l_right_under_pass_geographic_map_cell_position])
            jr.call(l_graph, "removeEdge_2", [l_under_pass_geographic_map_cell_position, l_left_under_pass_geographic_map_cell_position])
            jr.call(l_graph, "addVertex_1", [l_over_pass_geographic_map_cell_position])
            jr.call(l_graph, "addEdge_2", [l_over_pass_geographic_map_cell_position, l_right_under_pass_geographic_map_cell_position])
            jr.call(l_graph, "addEdge_2", [l_over_pass_geographic_map_cell_position, l_left_under_pass_geographic_map_cell_position])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m7__fixpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start_path_finding_node_list, l_end_path_finding_node_list, l_path_list] = jargs
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_start_path_finding_node_list, "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_end_path_finding_node = jr.call(l_end_path_finding_node_list, "get_1", [jr.get(l_index)])
            let l_start_path_finding_node = jr.call(l_start_path_finding_node_list, "get_1", [jr.get(l_index)])
            case jr.truth(jr.call(jr.call_static("BasicGeographicMapUtil", "getInstance_0", []), "isSameCellPosition_2", [jr.get_field(l_start_path_finding_node, "geographicMapCellPosition"), jr.get_field(l_end_path_finding_node, "geographicMapCellPosition")])) {
                True -> {
                case jr.truth(jr.call(l_path_list, "remove_1", [jr.get_field(l_end_path_finding_node, "geographicMapCellPosition")])) {
                    True -> {
                    jr.call(l_path_list, "remove_1", [jr.get_field(l_start_path_finding_node, "geographicMapCellPosition")])
                    jr.call(l_path_list, "addAt_2", [jr.JInt(0), jr.get_field(l_start_path_finding_node, "geographicMapCellPosition")])
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
        jr.call(this, "removeOverPassEdges_1", [l_path_list])
    jr.JNull
}

fn c1_m8__removeoverpassedges(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_list] = jargs
        let l_geographic_map_cell_position_factory = jr.call(jr.get_inherited(this, "PathFinderGraphHackVisitor", "geographicMapInterface"), "getGeographicMapCellPositionFactory_0", [])
        let l_race_track_geographic_map = jr.get_inherited(this, "PathFinderGraphHackVisitor", "geographicMapInterface")
        let l__cell_position_array = jr.call(jr.call(l_race_track_geographic_map, "getRaceTrackData_0", []), "getOverPassGeographicMapCellPositionArray_0", [])
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.alen(l__cell_position_array), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_over_pass_geographic_map_cell_position = jr.aget(l__cell_position_array, jr.get(l_index))
            let l_under_pass_geographic_map_cell_position = jr.call(l_geographic_map_cell_position_factory, "getAt_2", [jr.call(l_over_pass_geographic_map_cell_position, "getColumn_0", []), jr.call(l_over_pass_geographic_map_cell_position, "getRow_0", [])])
            let l_index_of = jr.as_i(jr.call(l_path_list, "indexOf_1", [l_over_pass_geographic_map_cell_position]))
            case jr.truth(jr.ne(l_index_of, jr.JInt(-1))) {
                True -> {
                jr.call(l_path_list, "set_2", [l_index_of, l_under_pass_geographic_map_cell_position])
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

fn c1_m9__isvalid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graph_path] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(jr.gt(jr.call(jr.call(l_graph_path, "getEdgeList_0", []), "size_0", []), jr.get_inherited(this, "PathFinderGraphHackVisitor", "edgeMinimum"))) { True -> jr.lt(jr.call(l_graph_path, "getWeight_0", []), jr.get_inherited(this, "PathFinderGraphHackVisitor", "maxPathWeight")) False -> jr.JBool(False) }) { True -> jr.gt(jr.call(l_graph_path, "getWeight_0", []), jr.get_inherited(this, "PathFinderGraphHackVisitor", "minPathWeight")) False -> jr.JBool(False) }) {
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

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_edge_minimum, l_min_path_weight, l_max_path_weight] = jargs
    let l_edge_minimum = jr.as_i(l_edge_minimum)
    let l_min_path_weight = jr.as_i(l_min_path_weight)
    let l_max_path_weight = jr.as_i(l_max_path_weight)
        jr.super_init("BasePathFinderGraphVisitor", this, [l_geographic_map_interface, l_edge_minimum, l_min_path_weight, l_max_path_weight])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PathFinderGraphHackVisitor",
        "org.allbinary.game.media.graphics.geography.map.racetrack.PathFinderGraphHackVisitor",
        "BasePathFinderGraphVisitor",
        [],
        False,
        [#("logUtil", jr.JNull)],
        [],
        [
            jr.Method("visit_3", ["SimpleWeightedGraph", "BasicArrayList", "BasicArrayList"], False, c1_m3__visit), 
            jr.Method("fixStart_2", ["SimpleWeightedGraph", "BasicArrayList"], False, c1_m4__fixstart), 
            jr.Method("fixEnd_2", ["SimpleWeightedGraph", "BasicArrayList"], False, c1_m5__fixend), 
            jr.Method("fixOverPassEdges_1", ["SimpleWeightedGraph"], False, c1_m6__fixoverpassedges), 
            jr.Method("fixPath_3", ["BasicArrayList", "BasicArrayList", "BasicArrayList"], False, c1_m7__fixpath), 
            jr.Method("removeOverPassEdges_1", ["BasicArrayList"], False, c1_m8__removeoverpassedges), 
            jr.Method("isValid_1", ["GraphPath"], False, c1_m9__isvalid), 
            jr.Method("jinit_4", ["BasicGeographicMap", "int", "int", "int"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

