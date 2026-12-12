// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PathFinder

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "basicArrayListUtil", jr.call_static("BasicArrayListUtil", "getInstance_0", []))
    jr.set_field(this, "mathUtil", jr.call_static("MathUtil", "getInstance_0", []))
    jr.set_field(this, "openPriorityQueue", jr.new("ABPriorityQueue", []))
    jr.set_field(this, "closedSet", jr.new("ABHashSet", []))
    jr.set_field(this, "geographicMapInterface", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.set_field(this, "costArray", jr.get_static("PathFindingNodeCost", "NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m8__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface] = jargs
        jr.set_field(this, "geographicMapInterface", l_geographic_map_interface)
        let l_tiled_layer = jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", [])
        jr.set_field(this, "costArray", jr.new_array("L", 2, [jr.call(l_tiled_layer, "getColumns_0", []), jr.call(l_tiled_layer, "getRows_0", [])]))
        let l_basic_geographic_map_cell_position_factory = jr.call(l_geographic_map_interface, "getGeographicMapCellPositionFactory_0", [])
        let l_node = jr.cell(jr.JNull)
        let l_size_x = jr.as_i(jr.alen(jr.get_field(this, "costArray")))
        let l_size_y = jr.as_i(jr.alen(jr.aget(jr.get_field(this, "costArray"), jr.JInt(0))))
        {
            let l_column = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_column), l_size_x) }, fn() { jr.incr(fn() { jr.get(l_column) }, fn(jv) { jr.set(l_column, jv) }, 1, True) Nil }, fn() {
            {
                let l_row = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_row), l_size_y) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                let l_geographic_map_cell_type = jr.call(l_geographic_map_interface, "getCellTypeAt_1", [jr.call(l_basic_geographic_map_cell_position_factory, "getAt_2", [jr.get(l_column), jr.get(l_row)])])
                let l_race_track_geographic_map_cell_type = l_geographic_map_cell_type
                jr.set(l_node, jr.new("PathFindingNodeCost", [jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"), jr.call(l_basic_geographic_map_cell_position_factory, "getAt_2", [jr.get(l_column), jr.get(l_row)]), jr.new("PathFindingNodeCostInfo", [jr.to_j(jr.call(l_race_track_geographic_map_cell_type, "getTravelCost_0", [])), jr.to_j(jr.JInt(-1))])]))
                jr.aset(jr.aget(jr.get_field(this, "costArray"), jr.get(l_column)), jr.get(l_row), jr.get(l_node))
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

fn c1_m9__searchtotalpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start_path_finding_node_list, l_end_path_finding_node_list, l_total_paths] = jargs
    let l_total_paths = jr.as_i(l_total_paths)
    jr.method(fn() {
            jr.try_catch(fn() {
            jr.ret(jr.call(this, "search_2", [jr.call(l_start_path_finding_node_list, "get_1", [jr.JInt(0)]), jr.call(l_end_path_finding_node_list, "get_1", [jr.JInt(0)])]))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.JStr("search"), l_e])
            jr.ret(jr.call(jr.get_field(this, "basicArrayListUtil"), "getImmutableInstance_0", []))
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_m10__searchtotalpathn(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start_path_finding_node_list, l_end_path_finding_node_list, l_total_paths, l_multipass_state] = jargs
    let l_total_paths = jr.as_i(l_total_paths)
    jr.method(fn() {
            case jr.truth(jr.eq(jr.get_field(l_multipass_state, "step"), jr.JInt(0))) {
            True -> {
            jr.incr(fn() { jr.get_field(l_multipass_state, "step") }, fn(jv) { jr.set_field(l_multipass_state, "step", jv) }, 1, True)
            Nil
        }
            False -> case jr.truth(jr.eq(jr.get_field(l_multipass_state, "step"), jr.JInt(1))) {
            True -> {
            jr.call(this, "searchStart_3", [jr.call(l_start_path_finding_node_list, "get_1", [jr.JInt(0)]), jr.call(l_end_path_finding_node_list, "get_1", [jr.JInt(0)]), l_multipass_state])
            Nil
        }
            False -> case jr.truth(jr.eq(jr.get_field(l_multipass_state, "step"), jr.JInt(2))) {
            True -> {
            jr.ret(jr.call(this, "searchN_3", [jr.call(l_start_path_finding_node_list, "get_1", [jr.JInt(0)]), jr.call(l_end_path_finding_node_list, "get_1", [jr.JInt(0)]), l_multipass_state]))
            Nil
        }
            False -> Nil
        }
        }
        }
            jr.ret(jr.call(jr.get_field(this, "basicArrayListUtil"), "getImmutableInstance_0", []))
        jr.JNull
    })
}

fn c1_m11__search(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start_path_finding_node, l_end_path_finding_node] = jargs
        let l_list = jr.call(this, "findPath_2", [jr.get_field(l_start_path_finding_node, "geographicMapCellPosition"), jr.get_field(l_end_path_finding_node, "geographicMapCellPosition")])
        let l_path_list = jr.new("BasicArrayListD", [])
        jr.call(l_path_list, "add_1", [l_list])
    l_path_list
}

fn c1_m12__searchstart(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start_path_finding_node, l_end_path_finding_node, l_multipass_state] = jargs
        jr.call(this, "findPathStart_3", [jr.get_field(l_start_path_finding_node, "geographicMapCellPosition"), jr.get_field(l_end_path_finding_node, "geographicMapCellPosition"), l_multipass_state])
    jr.JNull
}

fn c1_m13__searchn(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start_path_finding_node, l_end_path_finding_node, l_multipass_state] = jargs
    jr.method(fn() {
            let l_list = jr.call(this, "findPathEnd_3", [jr.get_field(l_start_path_finding_node, "geographicMapCellPosition"), jr.get_field(l_end_path_finding_node, "geographicMapCellPosition"), l_multipass_state])
            case jr.truth(jr.eq(l_list, jr.JNull)) {
            True -> {
            jr.ret(jr.call(jr.get_field(this, "basicArrayListUtil"), "getImmutableInstance_0", []))
            Nil
        }
            False -> Nil
        }
            let l_path_list = jr.new("BasicArrayListD", [])
            jr.call(l_path_list, "add_1", [l_list])
            jr.set_field(l_multipass_state, "iteration", jr.as_i(jr.JInt(0)))
            jr.set_field(l_multipass_state, "step", jr.as_i(jr.JInt(0)))
            jr.ret(l_path_list)
        jr.JNull
    })
}

fn c1_m14__findpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start, l_target] = jargs
    jr.method(fn() {
            jr.call(jr.get_field(this, "openPriorityQueue"), "clear_0", [])
            jr.call(jr.get_field(this, "closedSet"), "clear_0", [])
            let l_discovery_calculation = jr.cell(jr.as_j(jr.JLong(0)))
            let l_node = jr.cell(jr.JNull)
            let l_target_column = jr.as_i(jr.call(l_target, "getColumn_0", []))
            let l_target_row = jr.as_i(jr.call(l_target, "getRow_0", []))
            let l_size_x = jr.as_i(jr.alen(jr.get_field(this, "costArray")))
            let l_size_y = jr.as_i(jr.alen(jr.aget(jr.get_field(this, "costArray"), jr.JInt(0))))
            {
            let l_column = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_column), l_size_x) }, fn() { jr.incr(fn() { jr.get(l_column) }, fn(jv) { jr.set(l_column, jv) }, 1, True) Nil }, fn() {
            {
                let l_row = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_row), l_size_y) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                jr.set(l_discovery_calculation, jr.as_j(jr.add(jr.to_j(jr.call(jr.get_field(this, "mathUtil"), "abs_1", [jr.sub(jr.get(l_column), l_target_column)])), jr.to_j(jr.call(jr.get_field(this, "mathUtil"), "abs_1", [jr.sub(jr.get(l_row), l_target_row)])))))
                jr.set(l_node, jr.aget(jr.aget(jr.get_field(this, "costArray"), jr.get(l_column)), jr.get(l_row)))
                jr.set_field(jr.get_field(jr.get(l_node), "pathFindingNodeCostInfoP"), "totalCostP", jr.as_j(jr.JLong(0)))
                jr.set_field(jr.get_field(jr.get(l_node), "pathFindingNodeCostInfoP"), "costToEndP", jr.as_j(jr.get(l_discovery_calculation)))
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
            let l_start_node = jr.aget(jr.aget(jr.get_field(this, "costArray"), jr.call(l_start, "getColumn_0", [])), jr.call(l_start, "getRow_0", []))
            jr.call(jr.get_field(this, "openPriorityQueue"), "add_1", [l_start_node])
            let l_geographic_map_interface = jr.get_field(this, "geographicMapInterface")
            let l_basic_geographic_map_cell_position_factory = jr.call(l_geographic_map_interface, "getGeographicMapCellPositionFactory_0", [])
            let l_all_binary_tiled_layer = jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", [])
            let l_target_node = jr.aget(jr.aget(jr.get_field(this, "costArray"), jr.call(l_target, "getColumn_0", [])), jr.call(l_target, "getRow_0", []))
            let l_current = jr.cell(jr.JNull)
            jr.do_simple(fn() {
            jr.set(l_current, jr.call(jr.get_field(this, "openPriorityQueue"), "poll_0", []))
            jr.call(jr.get_field(this, "closedSet"), "add_1", [jr.get(l_current)])
            case jr.truth(jr.call(jr.get(l_current), "equals_1", [l_target_node])) {
                True -> {
                jr.ret(jr.call(this, "extractPath_2", [l_start, jr.get(l_current)]))
                Nil
            }
                False -> Nil
            }
            let l_neighbor = jr.cell(jr.JNull)
            let l_neighbor_info = jr.cell(jr.JNull)
            let l_calculated_cost = jr.cell(jr.as_j(jr.JLong(0)))
            {
                let l_column = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(jr.get(l_current), "geographicMapCellPosition"), "getColumn_0", []), jr.JInt(1))))
                jr.for_simple(fn() { jr.lt(jr.get(l_column), jr.add(jr.call(jr.get_field(jr.get(l_current), "geographicMapCellPosition"), "getColumn_0", []), jr.JInt(2))) }, fn() { jr.incr(fn() { jr.get(l_column) }, fn(jv) { jr.set(l_column, jv) }, 1, True) Nil }, fn() {
                {
                    let l_row = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(jr.get(l_current), "geographicMapCellPosition"), "getRow_0", []), jr.JInt(1))))
                    jr.for_loop("", fn() { jr.lt(jr.get(l_row), jr.add(jr.call(jr.get_field(jr.get(l_current), "geographicMapCellPosition"), "getRow_0", []), jr.JInt(2))) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                    case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.gt(jr.get(l_column), jr.JInt(0))) { True -> jr.gt(jr.get(l_row), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.lt(jr.get(l_column), jr.call(l_all_binary_tiled_layer, "getColumns_0", [])) False -> jr.JBool(False) }) { True -> jr.lt(jr.get(l_row), jr.call(l_all_binary_tiled_layer, "getRows_0", [])) False -> jr.JBool(False) }) { True -> jr.call(l_geographic_map_interface, "isOnMap_1", [jr.call(l_basic_geographic_map_cell_position_factory, "getAt_2", [jr.get(l_column), jr.get(l_row)])]) False -> jr.JBool(False) }) {
                        True -> {
                        jr.set(l_neighbor, jr.aget(jr.aget(jr.get_field(this, "costArray"), jr.get(l_column)), jr.get(l_row)))
                        case jr.truth(jr.call(jr.get_field(this, "closedSet"), "contains_1", [jr.get(l_neighbor)])) {
                            True -> {
                            jr.cont("")
                            Nil
                        }
                            False -> Nil
                        }
                        jr.set(l_neighbor_info, jr.get_field(jr.get(l_neighbor), "pathFindingNodeCostInfoP"))
                        jr.set(l_calculated_cost, jr.as_j(jr.add(jr.add(jr.get_field(jr.get(l_neighbor_info), "costToEndP"), jr.get_field(jr.get(l_neighbor_info), "costFromStartP")), jr.get_field(jr.get_field(jr.get(l_current), "pathFindingNodeCostInfoP"), "totalCostP"))))
                        case jr.truth(case jr.truth(jr.lt(jr.get(l_calculated_cost), jr.get_field(jr.get(l_neighbor_info), "totalCostP"))) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.get_field(this, "openPriorityQueue"), "contains_1", [jr.get(l_neighbor)])) }) {
                            True -> {
                            jr.set_field(jr.get(l_neighbor_info), "totalCostP", jr.as_j(jr.get(l_calculated_cost)))
                            jr.set_field(jr.get(l_neighbor), "parent", jr.get(l_current))
                            case jr.truth(jr.not(jr.call(jr.get_field(this, "openPriorityQueue"), "contains_1", [jr.get(l_neighbor)]))) {
                                True -> {
                                case jr.truth(jr.call(l_geographic_map_interface, "isOfFourDirections_2", [jr.get_field(jr.get(l_current), "geographicMapCellPosition"), jr.get_field(jr.get(l_neighbor), "geographicMapCellPosition")])) {
                                    True -> {
                                    jr.call(jr.get_field(this, "openPriorityQueue"), "add_1", [jr.get(l_neighbor)])
                                    Nil
                                }
                                    False -> Nil
                                }
                                Nil
                            }
                                False -> Nil
                            }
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
                Nil
            })
                Nil
            }
            Nil
        }, fn() { jr.not(jr.call(jr.get_field(this, "openPriorityQueue"), "isEmpty_0", [])) })
            jr.throw(jr.new("RuntimeException", []))
        jr.JNull
    })
}

fn c1_m15__findpathstart(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start, l_target, l_multipass_state] = jargs
        jr.call(jr.get_field(this, "openPriorityQueue"), "clear_0", [])
        jr.call(jr.get_field(this, "closedSet"), "clear_0", [])
        let l_discovery_calculation = jr.cell(jr.as_j(jr.JLong(0)))
        let l_node = jr.cell(jr.JNull)
        let l_target_column = jr.as_i(jr.call(l_target, "getColumn_0", []))
        let l_target_row = jr.as_i(jr.call(l_target, "getRow_0", []))
        let l_size_x = jr.as_i(jr.alen(jr.get_field(this, "costArray")))
        let l_size_y = jr.as_i(jr.alen(jr.aget(jr.get_field(this, "costArray"), jr.JInt(0))))
        {
            let l_column = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_column), l_size_x) }, fn() { jr.incr(fn() { jr.get(l_column) }, fn(jv) { jr.set(l_column, jv) }, 1, True) Nil }, fn() {
            {
                let l_row = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_row), l_size_y) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                jr.set(l_discovery_calculation, jr.as_j(jr.add(jr.to_j(jr.call(jr.get_field(this, "mathUtil"), "abs_1", [jr.sub(jr.get(l_column), l_target_column)])), jr.to_j(jr.call(jr.get_field(this, "mathUtil"), "abs_1", [jr.sub(jr.get(l_row), l_target_row)])))))
                jr.set(l_node, jr.aget(jr.aget(jr.get_field(this, "costArray"), jr.get(l_column)), jr.get(l_row)))
                jr.set_field(jr.get_field(jr.get(l_node), "pathFindingNodeCostInfoP"), "totalCostP", jr.as_j(jr.JLong(0)))
                jr.set_field(jr.get_field(jr.get(l_node), "pathFindingNodeCostInfoP"), "costToEndP", jr.as_j(jr.get(l_discovery_calculation)))
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
        let l_start_node = jr.aget(jr.aget(jr.get_field(this, "costArray"), jr.call(l_start, "getColumn_0", [])), jr.call(l_start, "getRow_0", []))
        jr.call(jr.get_field(this, "openPriorityQueue"), "add_1", [l_start_node])
        jr.incr(fn() { jr.get_field(l_multipass_state, "step") }, fn(jv) { jr.set_field(l_multipass_state, "step", jv) }, 1, True)
    jr.JNull
}

fn c1_m16__findpathend(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start, l_target, l_multipass_state] = jargs
    jr.method(fn() {
            let l_geographic_map_interface = jr.get_field(this, "geographicMapInterface")
            let l_basic_geographic_map_cell_position_factory = jr.call(l_geographic_map_interface, "getGeographicMapCellPositionFactory_0", [])
            let l_all_binary_tiled_layer = jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", [])
            let l_target_node = jr.aget(jr.aget(jr.get_field(this, "costArray"), jr.call(l_target, "getColumn_0", [])), jr.call(l_target, "getRow_0", []))
            let l_current = jr.cell(jr.JNull)
            let l_total = jr.cell(jr.as_i(jr.JInt(0)))
            jr.do_simple(fn() {
            jr.set(l_current, jr.call(jr.get_field(this, "openPriorityQueue"), "poll_0", []))
            jr.call(jr.get_field(this, "closedSet"), "add_1", [jr.get(l_current)])
            case jr.truth(jr.call(jr.get(l_current), "equals_1", [l_target_node])) {
                True -> {
                jr.ret(jr.call(this, "extractPath_2", [l_start, jr.get(l_current)]))
                Nil
            }
                False -> Nil
            }
            let l_neighbor = jr.cell(jr.JNull)
            let l_neighbor_info = jr.cell(jr.JNull)
            let l_calculated_cost = jr.cell(jr.as_j(jr.JLong(0)))
            {
                let l_column = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(jr.get(l_current), "geographicMapCellPosition"), "getColumn_0", []), jr.JInt(1))))
                jr.for_simple(fn() { jr.lt(jr.get(l_column), jr.add(jr.call(jr.get_field(jr.get(l_current), "geographicMapCellPosition"), "getColumn_0", []), jr.JInt(2))) }, fn() { jr.incr(fn() { jr.get(l_column) }, fn(jv) { jr.set(l_column, jv) }, 1, True) Nil }, fn() {
                {
                    let l_row = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(jr.get(l_current), "geographicMapCellPosition"), "getRow_0", []), jr.JInt(1))))
                    jr.for_loop("", fn() { jr.lt(jr.get(l_row), jr.add(jr.call(jr.get_field(jr.get(l_current), "geographicMapCellPosition"), "getRow_0", []), jr.JInt(2))) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                    case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.gt(jr.get(l_column), jr.JInt(0))) { True -> jr.gt(jr.get(l_row), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.lt(jr.get(l_column), jr.call(l_all_binary_tiled_layer, "getColumns_0", [])) False -> jr.JBool(False) }) { True -> jr.lt(jr.get(l_row), jr.call(l_all_binary_tiled_layer, "getRows_0", [])) False -> jr.JBool(False) }) { True -> jr.call(l_geographic_map_interface, "isOnMap_1", [jr.call(l_basic_geographic_map_cell_position_factory, "getAt_2", [jr.get(l_column), jr.get(l_row)])]) False -> jr.JBool(False) }) {
                        True -> {
                        jr.set(l_neighbor, jr.aget(jr.aget(jr.get_field(this, "costArray"), jr.get(l_column)), jr.get(l_row)))
                        case jr.truth(jr.call(jr.get_field(this, "closedSet"), "contains_1", [jr.get(l_neighbor)])) {
                            True -> {
                            jr.cont("")
                            Nil
                        }
                            False -> Nil
                        }
                        jr.set(l_neighbor_info, jr.get_field(jr.get(l_neighbor), "pathFindingNodeCostInfoP"))
                        jr.set(l_calculated_cost, jr.as_j(jr.add(jr.add(jr.get_field(jr.get(l_neighbor_info), "costToEndP"), jr.get_field(jr.get(l_neighbor_info), "costFromStartP")), jr.get_field(jr.get_field(jr.get(l_current), "pathFindingNodeCostInfoP"), "totalCostP"))))
                        case jr.truth(case jr.truth(jr.lt(jr.get(l_calculated_cost), jr.get_field(jr.get(l_neighbor_info), "totalCostP"))) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.get_field(this, "openPriorityQueue"), "contains_1", [jr.get(l_neighbor)])) }) {
                            True -> {
                            jr.set_field(jr.get(l_neighbor_info), "totalCostP", jr.as_j(jr.get(l_calculated_cost)))
                            jr.set_field(jr.get(l_neighbor), "parent", jr.get(l_current))
                            case jr.truth(jr.not(jr.call(jr.get_field(this, "openPriorityQueue"), "contains_1", [jr.get(l_neighbor)]))) {
                                True -> {
                                case jr.truth(jr.call(l_geographic_map_interface, "isOfFourDirections_2", [jr.get_field(jr.get(l_current), "geographicMapCellPosition"), jr.get_field(jr.get(l_neighbor), "geographicMapCellPosition")])) {
                                    True -> {
                                    jr.call(jr.get_field(this, "openPriorityQueue"), "add_1", [jr.get(l_neighbor)])
                                    Nil
                                }
                                    False -> Nil
                                }
                                Nil
                            }
                                False -> Nil
                            }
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
                Nil
            })
                Nil
            }
            jr.incr(fn() { jr.get(l_total) }, fn(jv) { jr.set(l_total, jv) }, 1, True)
            case jr.truth(jr.gt(jr.get(l_total), jr.JInt(10))) {
                True -> {
                jr.ret(jr.call(jr.get_field(this, "basicArrayListUtil"), "getImmutableInstance_0", []))
                Nil
            }
                False -> Nil
            }
            Nil
        }, fn() { jr.not(jr.call(jr.get_field(this, "openPriorityQueue"), "isEmpty_0", [])) })
            jr.throw(jr.new("RuntimeException", []))
        jr.JNull
    })
}

fn c1_m17__extractpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start, l_current] = jargs
    let l_current = jr.cell(l_current)
        let l_path = jr.new("BasicArrayListD", [])
        jr.while_simple(fn() { jr.ne(jr.get_field(jr.get(l_current), "parent"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT")) }, fn() {
            jr.call(l_path, "add_1", [jr.get_field(jr.get(l_current), "geographicMapCellPosition")])
            jr.set(l_current, jr.get_field(jr.get(l_current), "parent"))
            Nil
        })
        jr.call(l_path, "add_1", [l_start])
        jr.call(jr.get_field(this, "basicArrayListUtil"), "reverse_1", [l_path])
    l_path
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GeographicPathFinderBase", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PathFinder",
        "org.allbinary.media.graphics.geography.pathfinding.PathFinder",
        "GeographicPathFinderBase",
        [],
        False,
        [#("logUtil", jr.JNull), #("basicArrayListUtil", jr.JNull), #("mathUtil", jr.JNull), #("openPriorityQueue", jr.JNull), #("closedSet", jr.JNull), #("geographicMapInterface", jr.JNull), #("costArray", jr.JNull)],
        [],
        [
            jr.Method("init_1", ["BasicGeographicMap"], False, c1_m8__init), 
            jr.Method("searchTotalPath_3", ["BasicArrayList", "BasicArrayList", "int"], False, c1_m9__searchtotalpath), 
            jr.Method("searchTotalPathN_4", ["BasicArrayList", "BasicArrayList", "int", "MultipassState"], False, c1_m10__searchtotalpathn), 
            jr.Method("search_2", ["PathFindingNode", "PathFindingNode"], False, c1_m11__search), 
            jr.Method("searchStart_3", ["PathFindingNode", "PathFindingNode", "MultipassState"], False, c1_m12__searchstart), 
            jr.Method("searchN_3", ["PathFindingNode", "PathFindingNode", "MultipassState"], False, c1_m13__searchn), 
            jr.Method("findPath_2", ["GeographicMapCellPosition", "GeographicMapCellPosition"], False, c1_m14__findpath), 
            jr.Method("findPathStart_3", ["GeographicMapCellPosition", "GeographicMapCellPosition", "MultipassState"], False, c1_m15__findpathstart), 
            jr.Method("findPathEnd_3", ["GeographicMapCellPosition", "GeographicMapCellPosition", "MultipassState"], False, c1_m16__findpathend), 
            jr.Method("extractPath_2", ["GeographicMapCellPosition", "PathFindingNodeCost"], False, c1_m17__extractpath), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

