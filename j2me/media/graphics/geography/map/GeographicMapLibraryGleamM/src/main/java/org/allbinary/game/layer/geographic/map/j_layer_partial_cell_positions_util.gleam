// Generated Code Do Not Modify
// package org.allbinary.game.layer.geographic.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class LayerPartialCellPositionsUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("LayerPartialCellPositionsUtil", "instance", jr.new("LayerPartialCellPositionsUtil", []))
    jr.JNull
}

fn c1_m2__getall(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_layer_interface, l_reusable_list] = jargs
        jr.call(l_reusable_list, "clear_0", [])
        let l_top_left_geographic_map_cell_position = jr.call(l_geographic_map_interface, "getCellPositionAtXYNoThrow_2", [jr.call(l_layer_interface, "getXP_0", []), jr.call(l_layer_interface, "getYP_0", [])])
        let l_top_right_geographic_map_cell_position = jr.call(l_geographic_map_interface, "getCellPositionAtXYNoThrow_2", [jr.add(jr.call(l_layer_interface, "getXP_0", []), jr.call(l_layer_interface, "getWidth_0", [])), jr.call(l_layer_interface, "getYP_0", [])])
        let l_bottom_left_geographic_map_cell_position = jr.call(l_geographic_map_interface, "getCellPositionAtXYNoThrow_2", [jr.call(l_layer_interface, "getXP_0", []), jr.add(jr.call(l_layer_interface, "getYP_0", []), jr.call(l_layer_interface, "getHeight_0", []))])
        let l_bottom_right_geographic_map_cell_position = jr.call(l_geographic_map_interface, "getCellPositionAtXYNoThrow_2", [jr.add(jr.call(l_layer_interface, "getXP_0", []), jr.call(l_layer_interface, "getWidth_0", [])), jr.add(jr.call(l_layer_interface, "getYP_0", []), jr.call(l_layer_interface, "getHeight_0", []))])
        case jr.truth(jr.ne(l_top_left_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) {
            True -> {
            jr.call(l_reusable_list, "add_1", [l_top_left_geographic_map_cell_position])
            Nil
        }
            False -> Nil
        }
        case jr.truth(case jr.truth(jr.ne(l_top_right_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) { True -> jr.ne(l_top_left_geographic_map_cell_position, l_top_right_geographic_map_cell_position) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_reusable_list, "add_1", [l_top_right_geographic_map_cell_position])
            Nil
        }
            False -> Nil
        }
        case jr.truth(case jr.truth(jr.ne(l_bottom_left_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) { True -> jr.not(jr.call(l_reusable_list, "contains_1", [l_bottom_left_geographic_map_cell_position])) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_reusable_list, "add_1", [l_bottom_left_geographic_map_cell_position])
            Nil
        }
            False -> Nil
        }
        case jr.truth(case jr.truth(jr.ne(l_bottom_right_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) { True -> jr.not(jr.call(l_reusable_list, "contains_1", [l_bottom_right_geographic_map_cell_position])) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_reusable_list, "add_1", [l_bottom_right_geographic_map_cell_position])
            Nil
        }
            False -> Nil
        }
    l_reusable_list
}

fn c1_m3__getalldxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_layer_interface, l_dx, l_dy, l_reusable_list] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
        jr.call(l_reusable_list, "clear_0", [])
        let l_top_left_geographic_map_cell_position = jr.call(l_geographic_map_interface, "getCellPositionAtXYNoThrow_2", [jr.add(jr.call(l_layer_interface, "getXP_0", []), l_dx), jr.add(jr.call(l_layer_interface, "getYP_0", []), l_dy)])
        let l_top_right_geographic_map_cell_position = jr.call(l_geographic_map_interface, "getCellPositionAtXYNoThrow_2", [jr.add(jr.add(jr.call(l_layer_interface, "getXP_0", []), jr.call(l_layer_interface, "getWidth_0", [])), l_dx), jr.add(jr.call(l_layer_interface, "getYP_0", []), l_dy)])
        let l_bottom_left_geographic_map_cell_position = jr.call(l_geographic_map_interface, "getCellPositionAtXYNoThrow_2", [jr.add(jr.call(l_layer_interface, "getXP_0", []), l_dx), jr.add(jr.add(jr.call(l_layer_interface, "getYP_0", []), jr.call(l_layer_interface, "getHeight_0", [])), l_dy)])
        let l_bottom_right_geographic_map_cell_position = jr.call(l_geographic_map_interface, "getCellPositionAtXYNoThrow_2", [jr.add(jr.add(jr.call(l_layer_interface, "getXP_0", []), jr.call(l_layer_interface, "getWidth_0", [])), l_dx), jr.add(jr.add(jr.call(l_layer_interface, "getYP_0", []), jr.call(l_layer_interface, "getHeight_0", [])), l_dy)])
        case jr.truth(jr.ne(l_top_left_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) {
            True -> {
            jr.call(l_reusable_list, "add_1", [l_top_left_geographic_map_cell_position])
            Nil
        }
            False -> Nil
        }
        case jr.truth(case jr.truth(jr.ne(l_top_right_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) { True -> jr.ne(l_top_left_geographic_map_cell_position, l_top_right_geographic_map_cell_position) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_reusable_list, "add_1", [l_top_right_geographic_map_cell_position])
            Nil
        }
            False -> Nil
        }
        case jr.truth(case jr.truth(jr.ne(l_bottom_left_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) { True -> jr.not(jr.call(l_reusable_list, "contains_1", [l_bottom_left_geographic_map_cell_position])) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_reusable_list, "add_1", [l_bottom_left_geographic_map_cell_position])
            Nil
        }
            False -> Nil
        }
        case jr.truth(case jr.truth(jr.ne(l_bottom_right_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) { True -> jr.not(jr.call(l_reusable_list, "contains_1", [l_bottom_right_geographic_map_cell_position])) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_reusable_list, "add_1", [l_bottom_right_geographic_map_cell_position])
            Nil
        }
            False -> Nil
        }
    l_reusable_list
}

fn c1_m4__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("LayerPartialCellPositionsUtil", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "LayerPartialCellPositionsUtil",
        "org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getAll_3", ["BasicGeographicMap", "AllBinaryLayer", "BasicArrayList"], False, c1_m2__getall), 
            jr.Method("getAllDXY_5", ["BasicGeographicMap", "AllBinaryLayer", "int", "int", "BasicArrayList"], False, c1_m3__getalldxy), 
            jr.Method("getInstance_0", [], True, c1_m4__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

