// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class AllBinaryTiledLayer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m9__setcells(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_map_two_d_array] = jargs
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.JStr("Start: r: ")])
        jr.call(l_string_buffer, "appendint_1", [jr.alen(l_map_two_d_array)])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" c: ")])
        jr.call(l_string_buffer, "appendint_1", [jr.alen(jr.aget(l_map_two_d_array, jr.JInt(0)))])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" rows: ")])
        jr.call(l_string_buffer, "appendint_1", [jr.call(this, "getRows_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" columns: ")])
        jr.call(l_string_buffer, "appendint_1", [jr.call(this, "getColumns_0", [])])
        jr.call(jr.get_inherited(this, "AllBinaryTiledLayer", "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("setCells")])
        let l_rows = jr.as_i(jr.call(this, "getRows_0", []))
        let l_columns = jr.as_i(jr.call(this, "getColumns_0", []))
        {
            let l_col = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_col), l_columns) }, fn() { jr.incr(fn() { jr.get(l_col) }, fn(jv) { jr.set(l_col, jv) }, 1, True) Nil }, fn() {
            {
                let l_row = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_row), l_rows) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                jr.call(this, "setCell_3", [jr.get(l_col), jr.get(l_row), jr.aget(jr.aget(l_map_two_d_array, jr.get(l_row)), jr.get(l_col))])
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

fn c1_m10__updatecells(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_map_two_d_array, l_from_tile_id, l_to_tile_id] = jargs
    let l_from_tile_id = jr.as_i(l_from_tile_id)
    let l_to_tile_id = jr.as_i(l_to_tile_id)
        let l_rows = jr.as_i(jr.call(this, "getRows_0", []))
        let l_columns = jr.as_i(jr.call(this, "getColumns_0", []))
        {
            let l_col = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_col), l_columns) }, fn() { jr.incr(fn() { jr.get(l_col) }, fn(jv) { jr.set(l_col, jv) }, 1, True) Nil }, fn() {
            {
                let l_row = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_row), l_rows) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(l_from_tile_id, jr.aget(jr.aget(l_map_two_d_array, jr.get(l_row)), jr.get(l_col)))) {
                    True -> {
                    jr.aset(jr.aget(l_map_two_d_array, jr.get(l_row)), jr.get(l_col), l_to_tile_id)
                    jr.call(this, "setCell_3", [jr.get(l_col), jr.get(l_row), jr.aget(jr.aget(l_map_two_d_array, jr.get(l_row)), jr.get(l_col))])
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
    jr.JNull
}

fn c1_m11__getname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.call_inherited(this, "AllBinaryTiledLayer", "getClass_0", []), "getName_0", [])
}

fn c1_m12__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
    jr.JNull
}

fn c1_m13__paintthreed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
    jr.JNull
}

fn c1_m14__getx2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.add(jr.get_inherited(this, "AllBinaryTiledLayer", "x"), jr.call_inherited(this, "AllBinaryTiledLayer", "getWidth_0", [])))
}

fn c1_m15__gety2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.add(jr.get_inherited(this, "AllBinaryTiledLayer", "y"), jr.call_inherited(this, "AllBinaryTiledLayer", "getHeight_0", [])))
}

fn c1_m16__getz2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.to_i(jr.add(jr.get_inherited(this, "AllBinaryTiledLayer", "z"), jr.call_inherited(this, "AllBinaryTiledLayer", "getDepth_0", []))))
}

fn c1_m17__getcellwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "cellWidth"))
}

fn c1_m18__getcellheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "cellHeight"))
}

fn c1_m19__getcell(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_col, l_row] = jargs
    let l_col = jr.as_i(l_col)
    let l_row = jr.as_i(l_row)
    jr.as_i(jr.JInt(-1))
}

fn c1_m20__getcolumns(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(-1))
}

fn c1_m21__getrows(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(-1))
}

fn c1_m22__setcell(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_col, l_row, l_tile_index] = jargs
    let l_col = jr.as_i(l_col)
    let l_row = jr.as_i(l_row)
    let l_tile_index = jr.as_i(l_tile_index)
    jr.JNull
}

fn c1_m23__gethalfwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "halfWidth"))
}

fn c1_m24__gethalfheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "halfHeight"))
}

fn c1_m25__getdataid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "dataId")
}

fn c1_m26__gethalfcellwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "halfCellWidth"))
}

fn c1_m27__gethalfcellheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "halfCellHeight"))
}

fn c1_m28__isontilelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_column, l_row] = jargs
    let l_column = jr.as_i(l_column)
    let l_row = jr.as_i(l_row)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.gt(jr.call(this, "getColumns_0", []), l_column)) { True -> jr.gt(jr.call(this, "getRows_0", []), l_row) False -> jr.JBool(False) }) { True -> jr.ge(l_row, jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.ge(l_column, jr.JInt(0)) False -> jr.JBool(False) }) {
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

fn c1_m29__getanimatedtile(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation_tile_index] = jargs
    let l_animation_tile_index = jr.as_i(l_animation_tile_index)
    jr.as_i(l_animation_tile_index)
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data_id, l_width, l_height, l_cell_width, l_cell_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_cell_width = jr.as_i(l_cell_width)
    let l_cell_height = jr.as_i(l_cell_height)
        jr.super_init("Layer", this, [jr.JInt(0), jr.JInt(0)])
        c1_jfields(this)
        jr.set_field(this, "dataId", l_data_id)
        jr.call_inherited(this, "AllBinaryTiledLayer", "setLayerWidth_1", [l_width])
        jr.call_inherited(this, "AllBinaryTiledLayer", "setLayerHeight_1", [l_height])
        jr.call_super("Layer", this, "setPosition_3", [jr.JInt(0), jr.JInt(0), jr.JInt(0)])
        jr.set_field(this, "cellWidth", jr.as_i(l_cell_width))
        jr.set_field(this, "cellHeight", jr.as_i(l_cell_height))
        jr.set_field(this, "halfWidth", jr.as_i(jr.shr(jr.call_inherited(this, "AllBinaryTiledLayer", "getWidth_0", []), jr.JInt(1))))
        jr.set_field(this, "halfHeight", jr.as_i(jr.shr(jr.call_inherited(this, "AllBinaryTiledLayer", "getHeight_0", []), jr.JInt(1))))
        jr.set_field(this, "halfCellWidth", jr.as_i(jr.shr(l_cell_width, jr.JInt(1))))
        jr.set_field(this, "halfCellHeight", jr.as_i(jr.shr(l_cell_height, jr.JInt(1))))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "AllBinaryTiledLayer",
        "org.allbinary.game.layer.AllBinaryTiledLayer",
        "Layer",
        ["NamedInterface", "PaintableInterface"],
        False,
        [#("cellWidth", jr.JInt(0)), #("cellHeight", jr.JInt(0)), #("halfWidth", jr.JInt(0)), #("halfHeight", jr.JInt(0)), #("halfCellWidth", jr.JInt(0)), #("halfCellHeight", jr.JInt(0)), #("dataId", jr.JNull)],
        [],
        [
            jr.Method("setCells_1", ["intArrArr"], False, c1_m9__setcells), 
            jr.Method("updateCells_3", ["intArrArr", "int", "int"], False, c1_m10__updatecells), 
            jr.Method("getName_0", [], False, c1_m11__getname), 
            jr.Method("paint_1", ["Graphics"], False, c1_m12__paint), 
            jr.Method("paintThreed_1", ["Graphics"], False, c1_m13__paintthreed), 
            jr.Method("getX2_0", [], False, c1_m14__getx2), 
            jr.Method("getY2_0", [], False, c1_m15__gety2), 
            jr.Method("getZ2_0", [], False, c1_m16__getz2), 
            jr.Method("getCellWidth_0", [], False, c1_m17__getcellwidth), 
            jr.Method("getCellHeight_0", [], False, c1_m18__getcellheight), 
            jr.Method("getCell_2", ["int", "int"], False, c1_m19__getcell), 
            jr.Method("getColumns_0", [], False, c1_m20__getcolumns), 
            jr.Method("getRows_0", [], False, c1_m21__getrows), 
            jr.Method("setCell_3", ["int", "int", "int"], False, c1_m22__setcell), 
            jr.Method("getHalfWidth_0", [], False, c1_m23__gethalfwidth), 
            jr.Method("getHalfHeight_0", [], False, c1_m24__gethalfheight), 
            jr.Method("getDataId_0", [], False, c1_m25__getdataid), 
            jr.Method("getHalfCellWidth_0", [], False, c1_m26__gethalfcellwidth), 
            jr.Method("getHalfCellHeight_0", [], False, c1_m27__gethalfcellheight), 
            jr.Method("isOnTileLayer_2", ["int", "int"], False, c1_m28__isontilelayer), 
            jr.Method("getAnimatedTile_1", ["int"], False, c1_m29__getanimatedtile), 
            jr.Method("jinit_5", ["Integer", "int", "int", "int", "int"], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}

