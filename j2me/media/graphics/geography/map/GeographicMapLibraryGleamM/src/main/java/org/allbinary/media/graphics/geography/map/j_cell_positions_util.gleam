// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class CellPositionsUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "reusableSingleThreadedSurroundingList", jr.new("BasicArrayListS", [jr.JInt(8)]))
    jr.set_field(this, "surroundArray", jr.array_of("L", [jr.array_of("I", [jr.JInt(-1), jr.JInt(-1)]), jr.array_of("I", [jr.JInt(0), jr.JInt(-1)]), jr.array_of("I", [jr.JInt(1), jr.JInt(-1)]), jr.array_of("I", [jr.JInt(-1), jr.JInt(1)]), jr.array_of("I", [jr.JInt(0), jr.JInt(1)]), jr.array_of("I", [jr.JInt(1), jr.JInt(1)]), jr.array_of("I", [jr.JInt(1), jr.JInt(0)]), jr.array_of("I", [jr.JInt(-1), jr.JInt(0)])]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("CellPositionsUtil", "instance", jr.new("CellPositionsUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("CellPositionsUtil", "instance")
}

fn c1_m3__getall(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_top_right_geographic_map_cell_position, l_columns, l_rows, l_reusable_list] = jargs
    let l_columns = jr.as_i(l_columns)
    let l_rows = jr.as_i(l_rows)
    jr.method(fn() {
            jr.call(l_reusable_list, "clear_0", [])
            let l_geographic_map_cell_position_factory = jr.call(l_geographic_map_interface, "getGeographicMapCellPositionFactory_0", [])
            let l_last_column = jr.as_i(jr.add(jr.call(l_top_right_geographic_map_cell_position, "getColumn_0", []), l_columns))
            let l_last_row = jr.as_i(jr.add(jr.call(l_top_right_geographic_map_cell_position, "getRow_0", []), l_rows))
            case jr.truth(case jr.truth(case jr.truth(jr.gt(l_columns, jr.JInt(1))) { True -> jr.gt(l_last_column, jr.call(jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", []), "getColumns_0", [])) False -> jr.JBool(False) }) { True -> jr.JBool(True) False -> case jr.truth(jr.gt(l_rows, jr.JInt(1))) { True -> jr.gt(l_last_row, jr.call(jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", []), "getRows_0", [])) False -> jr.JBool(False) } }) {
            True -> {
            jr.ret(l_reusable_list)
            Nil
        }
            False -> Nil
        }
            {
            let l_row_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_row_index), l_rows) }, fn() { jr.incr(fn() { jr.get(l_row_index) }, fn(jv) { jr.set(l_row_index, jv) }, 1, True) Nil }, fn() {
            {
                let l_column_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_column_index), l_columns) }, fn() { jr.incr(fn() { jr.get(l_column_index) }, fn(jv) { jr.set(l_column_index, jv) }, 1, True) Nil }, fn() {
                let l_geographic_map_cell_position = jr.call(l_geographic_map_cell_position_factory, "getAt_2", [jr.add(jr.call(l_top_right_geographic_map_cell_position, "getColumn_0", []), jr.get(l_column_index)), jr.add(jr.call(l_top_right_geographic_map_cell_position, "getRow_0", []), jr.get(l_row_index))])
                jr.call(l_reusable_list, "add_1", [l_geographic_map_cell_position])
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(l_reusable_list)
        jr.JNull
    })
}

fn c1_m5__getallsurrounding(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_occupy_list, l_reusable_list] = jargs
        jr.call(l_reusable_list, "clear_0", [])
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_occupy_list, "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_layer_geographic_map_cell_position = jr.call(l_occupy_list, "get_1", [jr.get(l_index)])
            let l_surrounding_geographic_map_cell_position_list = jr.call(this, "getAllSurroundingAt_3", [l_geographic_map_interface, l_layer_geographic_map_cell_position, jr.get_field(this, "reusableSingleThreadedSurroundingList")])
            {
                let l_index2 = jr.cell(jr.as_i(jr.sub(jr.call(l_surrounding_geographic_map_cell_position_list, "size_0", []), jr.JInt(1))))
                jr.for_loop("", fn() { jr.ge(jr.get(l_index2), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, -1, True) Nil }, fn() {
                let l_geographic_map_cell_position = jr.call(l_surrounding_geographic_map_cell_position_list, "get_1", [jr.get(l_index2)])
                case jr.truth(case jr.truth(jr.not(jr.call(l_reusable_list, "contains_1", [l_geographic_map_cell_position]))) { True -> jr.not(jr.call(l_occupy_list, "contains_1", [l_geographic_map_cell_position])) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(l_reusable_list, "add_1", [l_geographic_map_cell_position])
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
    l_reusable_list
}

fn c1_m7__getallsurroundingat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_layer_geographic_map_cell_position, l_reusable_surrounding_list] = jargs
        jr.call(l_reusable_surrounding_list, "clear_0", [])
        let l_geographic_map_cell_position_factory = jr.call(l_geographic_map_interface, "getGeographicMapCellPositionFactory_0", [])
        let l_tiled_layer = jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", [])
        let l_row = jr.cell(jr.as_i(jr.JInt(0)))
        let l_column = jr.cell(jr.as_i(jr.JInt(0)))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), jr.JInt(8)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_column, jr.as_i(jr.add(jr.call(l_layer_geographic_map_cell_position, "getColumn_0", []), jr.aget(jr.aget(jr.get_field(this, "surroundArray"), jr.get(l_index)), jr.JInt(0)))))
            jr.set(l_row, jr.as_i(jr.add(jr.call(l_layer_geographic_map_cell_position, "getRow_0", []), jr.aget(jr.aget(jr.get_field(this, "surroundArray"), jr.get(l_index)), jr.JInt(1)))))
            case jr.truth(jr.call(l_tiled_layer, "isOnTileLayer_2", [jr.get(l_column), jr.get(l_row)])) {
                True -> {
                let l_geographic_map_cell_position = jr.call(l_geographic_map_cell_position_factory, "getAt_2", [jr.get(l_column), jr.get(l_row)])
                jr.call(l_reusable_surrounding_list, "add_1", [l_geographic_map_cell_position])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    l_reusable_surrounding_list
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "CellPositionsUtil",
        "org.allbinary.media.graphics.geography.map.CellPositionsUtil",
        "Object",
        [],
        False,
        [#("reusableSingleThreadedSurroundingList", jr.JNull), #("surroundArray", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("getAll_5", ["BasicGeographicMap", "GeographicMapCellPosition", "int", "int", "BasicArrayList"], False, c1_m3__getall), 
            jr.Method("getAllSurrounding_3", ["BasicGeographicMap", "BasicArrayList", "BasicArrayList"], False, c1_m5__getallsurrounding), 
            jr.Method("getAllSurroundingAt_3", ["BasicGeographicMap", "GeographicMapCellPosition", "BasicArrayList"], False, c1_m7__getallsurroundingat), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

