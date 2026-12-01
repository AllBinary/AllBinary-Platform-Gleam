// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BasicGeographicMapCellPositionFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m9__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_tiled_layer = jr.get_field(this, "tiledLayer")
        let l_columns = jr.as_i(jr.call(this, "getColumns_0", []))
        let l_rows = jr.as_i(jr.call(this, "getRows_0", []))
        let l_width = jr.as_i(jr.call(l_tiled_layer, "getCellWidth_0", []))
        let l_height = jr.as_i(jr.call(l_tiled_layer, "getCellHeight_0", []))
        {
            let l_column = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_column), l_columns) }, fn() { jr.incr(fn() { jr.get(l_column) }, fn(jv) { jr.set(l_column, jv) }, 1, True) Nil }, fn() {
            {
                let l_row = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_row), l_rows) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                jr.call(this, "createInstance_4", [jr.get(l_column), jr.get(l_row), l_width, l_height])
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

fn c1_m10__visit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cel_position_factory_init_visitor_interface] = jargs
        let l_tiled_layer = jr.get_field(this, "tiledLayer")
        let l_columns = jr.as_i(jr.call(this, "getColumns_0", []))
        let l_rows = jr.as_i(jr.call(this, "getRows_0", []))
        jr.try_catch(fn() {
            let l_cell_position = jr.cell(jr.JNull)
            {
                let l_column = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_column), l_columns) }, fn() { jr.incr(fn() { jr.get(l_column) }, fn(jv) { jr.set(l_column, jv) }, 1, True) Nil }, fn() {
                {
                    let l_row = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_loop("", fn() { jr.lt(jr.get(l_row), l_rows) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                    jr.set(l_cell_position, jr.call(this, "getAt_2", [jr.get(l_column), jr.get(l_row)]))
                    jr.call(l_geographic_map_cel_position_factory_init_visitor_interface, "visit_2", [l_tiled_layer, jr.get(l_cell_position)])
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_seps = jr.call_static("CommonSeps", "getInstance_0", [])
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.get_field(l_common_seps, "BRACKET_OPEN")]), "appendint_1", [l_rows]), "append_1", [jr.get_field(l_common_seps, "BRACKET_CLOSE")]), "append_1", [jr.get_field(l_common_seps, "BRACKET_OPEN")]), "appendint_1", [l_columns]), "append_1", [jr.get_field(l_common_seps, "BRACKET_CLOSE")]), "toString_0", []), this, jr.JStr("visit"), l_e])
            jr.throw(l_e)
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m11__getat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_i__column, l_i__row] = jargs
    let l_i__column = jr.as_i(l_i__column)
    let l_i__row = jr.as_i(l_i__row)
    jr.aget(jr.aget(jr.get_field(this, "geographicMapCellPositionArray"), l_i__row), l_i__column)
}

fn c1_m12__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_another_map_geographic_map_cell_position] = jargs
    jr.call(this, "getAt_2", [jr.call(l_another_map_geographic_map_cell_position, "getColumn_0", []), jr.call(l_another_map_geographic_map_cell_position, "getRow_0", [])])
}

fn c1_m13__createinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_i__column, l_i__row, l_width, l_height] = jargs
    let l_i__column = jr.as_i(l_i__column)
    let l_i__row = jr.as_i(l_i__row)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        let l_cell_position_can_be_null = jr.cell(jr.aget(jr.aget(jr.get_field(this, "geographicMapCellPositionArray"), l_i__row), l_i__column))
        case jr.truth(jr.eq(jr.get(l_cell_position_can_be_null), jr.JNull)) {
            True -> {
            jr.set(l_cell_position_can_be_null, jr.call(jr.get_field(this, "geographicMapCellPositionFactoryInterface"), "getInstance_7", [jr.get_field(this, "geographicMapInterface"), l_i__column, l_i__row, jr.get_field(this, "columns"), jr.get_field(this, "rows"), l_width, l_height]))
            jr.aset(jr.aget(jr.get_field(this, "geographicMapCellPositionArray"), l_i__row), l_i__column, jr.get(l_cell_position_can_be_null))
            Nil
        }
            False -> Nil
        }
    jr.get(l_cell_position_can_be_null)
}

fn c1_m14__getcolumns(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "columns"))
}

fn c1_m15__getrows(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "rows"))
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "geographicMapInterface", l_geographic_map_interface)
        jr.set_field(this, "geographicMapCellPositionFactoryInterface", jr.call(jr.get_field(this, "geographicMapInterface"), "getGeographicMapCellPositionFactoryInterface_0", []))
        jr.set_field(this, "tiledLayer", jr.call(jr.get_field(this, "geographicMapInterface"), "getAllBinaryTiledLayer_0", []))
        jr.set_field(this, "columns", jr.as_i(jr.call(jr.get_field(this, "tiledLayer"), "getColumns_0", [])))
        jr.set_field(this, "rows", jr.as_i(jr.call(jr.get_field(this, "tiledLayer"), "getRows_0", [])))
        jr.set_field(this, "geographicMapCellPositionArray", jr.new_array("L", 2, [jr.get_field(this, "rows"), jr.get_field(this, "columns")]))
        jr.call(this, "init_0", [])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BasicGeographicMapCellPositionFactory",
        "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("geographicMapCellPositionArray", jr.JNull), #("geographicMapInterface", jr.JNull), #("geographicMapCellPositionFactoryInterface", jr.JNull), #("columns", jr.JInt(0)), #("rows", jr.JInt(0)), #("tiledLayer", jr.JNull)],
        [],
        [
            jr.Method("init_0", [], False, c1_m9__init), 
            jr.Method("visit_1", ["GeographicMapCellPositionFactoryInitVisitorInterface"], False, c1_m10__visit), 
            jr.Method("getAt_2", ["int", "int"], False, c1_m11__getat), 
            jr.Method("getInstance_1", ["GeographicMapCellPosition"], False, c1_m12__getinstance), 
            jr.Method("createInstance_4", ["int", "int", "int", "int"], False, c1_m13__createinstance), 
            jr.Method("getColumns_0", [], False, c1_m14__getcolumns), 
            jr.Method("getRows_0", [], False, c1_m15__getrows), 
            jr.Method("jinit_1", ["BasicGeographicMap"], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}

