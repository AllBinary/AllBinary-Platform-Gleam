// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class AllBinaryJ2METiledLayer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "font2", jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_PLAIN"), jr.JInt(4)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call(jr.get_field(this, "tiledLayerP"), "paint_1", [l_graphics])
    jr.JNull
}

fn c1_m6__paintdebug(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        let l_font = jr.call(l_graphics, "getFont_0", [])
        jr.call(l_graphics, "setFont_1", [jr.get_field(this, "font2")])
        jr.call(l_graphics, "setColor_1", [jr.get_field(this, "debugColor")])
        let l_x = jr.cell(jr.as_i(jr.call(jr.get_field(this, "tiledLayerP"), "getX_0", [])))
        let l_y = jr.cell(jr.as_i(jr.call(jr.get_field(this, "tiledLayerP"), "getY_0", [])))
        let l_first_column = jr.as_i(jr.JInt(0))
        let l_first_row = jr.as_i(jr.JInt(0))
        let l_total_columns = jr.as_i(jr.call(jr.get_field(this, "tiledLayerP"), "getColumns_0", []))
        let l_total_rows = jr.as_i(jr.call(jr.get_field(this, "tiledLayerP"), "getRows_0", []))
        let l_x0 = jr.as_i(jr.get(l_x))
        let l_tile = jr.cell(jr.as_i(jr.JInt(0)))
        let l_tile_height = jr.as_i(jr.call(jr.get_field(this, "tiledLayerP"), "getCellHeight_0", []))
        let l_tile_width = jr.as_i(jr.call(jr.get_field(this, "tiledLayerP"), "getCellWidth_0", []))
        let l_common_seps = jr.call_static("CommonSeps", "getInstance_0", [])
        let l_string_maker = jr.new("StringMaker", [])
        {
            let l_row_index = jr.cell(jr.as_i(l_first_row))
            jr.for_simple(fn() { jr.lt(jr.get(l_row_index), l_total_rows) }, fn() { jr.incr(fn() { jr.get(l_row_index) }, fn(jv) { jr.set(l_row_index, jv) }, 1, True) jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, l_tile_height) }, fn(jv) { jr.set(l_y, jv) }) Nil }, fn() {
            jr.set(l_x, jr.as_i(l_x0))
            {
                let l_column_index = jr.cell(jr.as_i(l_first_column))
                jr.for_loop("", fn() { jr.lt(jr.get(l_column_index), l_total_columns) }, fn() { jr.incr(fn() { jr.get(l_column_index) }, fn(jv) { jr.set(l_column_index, jv) }, 1, True) jr.compound(fn() { jr.get(l_x) }, fn(jv) { jr.add(jv, l_tile_width) }, fn(jv) { jr.set(l_x, jv) }) Nil }, fn() {
                jr.set(l_tile, jr.as_i(jr.call(jr.get_field(this, "tiledLayerP"), "getCell_2", [jr.get(l_column_index), jr.get(l_row_index)])))
                case jr.truth(jr.lt(jr.get(l_tile), jr.JInt(0))) {
                    True -> {
                    jr.set(l_tile, jr.as_i(jr.call(jr.get_field(this, "tiledLayerP"), "getAnimatedTile_1", [jr.get(l_tile)])))
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.eq(jr.get(l_tile), jr.JInt(0))) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                jr.incr(fn() { jr.get(l_tile) }, fn(jv) { jr.set(l_tile, jv) }, -1, True)
                jr.call(l_string_maker, "delete_2", [jr.JInt(0), jr.call(l_string_maker, "length_0", [])])
                jr.call(l_graphics, "drawString_4", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(l_string_maker, "appendint_1", [jr.get(l_column_index)]), "append_1", [jr.get_field(l_common_seps, "COMMA")]), "appendint_1", [jr.get(l_row_index)]), "append_1", [jr.get_field(l_common_seps, "COLON")]), "appendint_1", [jr.get(l_tile)]), "toString_0", []), jr.add(jr.get(l_x), jr.JInt(5)), jr.add(jr.get(l_y), jr.JInt(10)), jr.JInt(0)])
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
        jr.call(l_graphics, "setFont_1", [l_font])
    jr.JNull
}

fn c1_m7__movedxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_dx, l_dy] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
        jr.call(jr.get_field(this, "tiledLayerP"), "move_2", [l_dx, l_dy])
        jr.call_super("AllBinaryTiledLayer", this, "moveDXY_2", [jr.neg(l_dx), jr.neg(l_dy)])
    jr.JNull
}

fn c1_m8__setposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_z] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_z = jr.as_i(l_z)
        jr.call(jr.get_field(this, "tiledLayerP"), "setPosition_2", [l_x, l_y])
        jr.call_super("AllBinaryTiledLayer", this, "setPosition_3", [jr.neg(l_x), jr.neg(l_y), l_z])
    jr.JNull
}

fn c1_m9__gettiledlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "tiledLayerP")
}

fn c1_m10__getcellwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "tiledLayerP"), "getCellWidth_0", []))
}

fn c1_m11__getcellheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "tiledLayerP"), "getCellHeight_0", []))
}

fn c1_m12__getcell(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_col, l_row] = jargs
    let l_col = jr.as_i(l_col)
    let l_row = jr.as_i(l_row)
    jr.as_i(jr.call(jr.get_field(this, "tiledLayerP"), "getCell_2", [l_col, l_row]))
}

fn c1_m13__getcolumns(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "tiledLayerP"), "getColumns_0", []))
}

fn c1_m14__getrows(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "tiledLayerP"), "getRows_0", []))
}

fn c1_m15__setcell(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_col, l_row, l_index] = jargs
    let l_col = jr.as_i(l_col)
    let l_row = jr.as_i(l_row)
    let l_index = jr.as_i(l_index)
        jr.call(jr.get_field(this, "tiledLayerP"), "setCell_3", [l_col, l_row, l_index])
    jr.JNull
}

fn c1_m16__getanimatedtile(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation_tile_index] = jargs
    let l_animation_tile_index = jr.as_i(l_animation_tile_index)
    jr.as_i(jr.call(jr.get_field(this, "tiledLayerP"), "getAnimatedTile_1", [l_animation_tile_index]))
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data_id, l_tiled_layer, l_map_two_d_array, l_debug_color] = jargs
    let l_debug_color = jr.as_i(l_debug_color)
        jr.super_init("AllBinaryTiledLayer", this, [l_data_id, jr.call(l_tiled_layer, "getWidth_0", []), jr.call(l_tiled_layer, "getHeight_0", []), jr.call(l_tiled_layer, "getCellWidth_0", []), jr.call(l_tiled_layer, "getCellHeight_0", [])])
        c1_jfields(this)
        jr.set_field(this, "tiledLayerP", l_tiled_layer)
        jr.set_field(this, "debugColor", jr.as_i(l_debug_color))
        jr.call_inherited(this, "AllBinaryJ2METiledLayer", "setCells_1", [l_map_two_d_array])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "AllBinaryJ2METiledLayer",
        "org.allbinary.game.layer.AllBinaryJ2METiledLayer",
        "AllBinaryTiledLayer",
        [],
        False,
        [#("tiledLayerP", jr.JNull), #("debugColor", jr.JInt(0)), #("font2", jr.JNull)],
        [],
        [
            jr.Method("paint_1", ["Graphics"], False, c1_m4__paint), 
            jr.Method("paintDebug_1", ["Graphics"], False, c1_m6__paintdebug), 
            jr.Method("moveDXY_2", ["int", "int"], False, c1_m7__movedxy), 
            jr.Method("setPosition_3", ["int", "int", "int"], False, c1_m8__setposition), 
            jr.Method("getTiledLayer_0", [], False, c1_m9__gettiledlayer), 
            jr.Method("getCellWidth_0", [], False, c1_m10__getcellwidth), 
            jr.Method("getCellHeight_0", [], False, c1_m11__getcellheight), 
            jr.Method("getCell_2", ["int", "int"], False, c1_m12__getcell), 
            jr.Method("getColumns_0", [], False, c1_m13__getcolumns), 
            jr.Method("getRows_0", [], False, c1_m14__getrows), 
            jr.Method("setCell_3", ["int", "int", "int"], False, c1_m15__setcell), 
            jr.Method("getAnimatedTile_1", ["int"], False, c1_m16__getanimatedtile), 
            jr.Method("jinit_4", ["Integer", "TiledLayer", "intArrArr", "int"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

