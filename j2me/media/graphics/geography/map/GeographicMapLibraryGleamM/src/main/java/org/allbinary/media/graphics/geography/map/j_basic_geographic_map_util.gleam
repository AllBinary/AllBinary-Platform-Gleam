// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BasicGeographicMapUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("BasicGeographicMapUtil", "instance", jr.new("BasicGeographicMapUtil", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("BasicGeographicMapUtil", "instance")
}

fn c1_m4__getborderingrow(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_direction, l_old_geographic_map_cell_position] = jargs
    let l_direction = jr.as_i(l_direction)
    jr.method(fn() {
            let l__l_o_c_a_t_i_o_n___c_h_a_n_g_e = jr.as_i(jr.JInt(1))
            {
        jr.switch(l_direction, [
        #(False, [jr.JInt(0)], fn() {
                jr.ret(jr.as_i(jr.call(l_old_geographic_map_cell_position, "getRow_0", [])))
            Nil
        }),
        #(False, [jr.JInt(1)], fn() {
                jr.ret(jr.as_i(jr.call(l_old_geographic_map_cell_position, "getRow_0", [])))
            Nil
        }),
        #(False, [jr.JInt(2)], fn() {
                jr.ret(jr.as_i(jr.add(jr.call(l_old_geographic_map_cell_position, "getRow_0", []), l__l_o_c_a_t_i_o_n___c_h_a_n_g_e)))
            Nil
        }),
        #(False, [jr.JInt(3)], fn() {
                jr.ret(jr.as_i(jr.sub(jr.call(l_old_geographic_map_cell_position, "getRow_0", []), l__l_o_c_a_t_i_o_n___c_h_a_n_g_e)))
            Nil
        }),
        #(True, [], fn() {
                jr.throw(jr.new("Exception", [jr.JStr("Only Four Directions")]))
            Nil
        })])
        Nil
        }
        jr.JNull
    })
}

fn c1_m5__getborderingcolumn(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_direction, l_old_geographic_map_cell_position] = jargs
    let l_direction = jr.as_i(l_direction)
    jr.method(fn() {
            let l__l_o_c_a_t_i_o_n___c_h_a_n_g_e = jr.as_i(jr.JInt(1))
            {
        jr.switch(l_direction, [
        #(False, [jr.JInt(0)], fn() {
                jr.ret(jr.as_i(jr.sub(jr.call(l_old_geographic_map_cell_position, "getColumn_0", []), l__l_o_c_a_t_i_o_n___c_h_a_n_g_e)))
            Nil
        }),
        #(False, [jr.JInt(1)], fn() {
                jr.ret(jr.as_i(jr.add(jr.call(l_old_geographic_map_cell_position, "getColumn_0", []), l__l_o_c_a_t_i_o_n___c_h_a_n_g_e)))
            Nil
        }),
        #(False, [jr.JInt(2)], fn() {
                jr.ret(jr.as_i(jr.call(l_old_geographic_map_cell_position, "getColumn_0", [])))
            Nil
        }),
        #(False, [jr.JInt(3)], fn() {
                jr.ret(jr.as_i(jr.call(l_old_geographic_map_cell_position, "getColumn_0", [])))
            Nil
        }),
        #(True, [], fn() {
                jr.throw(jr.new("Exception", [jr.JStr("Only Four Directions")]))
            Nil
        })])
        Nil
        }
        jr.JNull
    })
}

fn c1_m6__issamecellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_from_geographic_map_cell_position, l_to_geographic_map_cell_position] = jargs
    jr.method(fn() {
            let l_from_column = jr.as_i(jr.call(l_from_geographic_map_cell_position, "getColumn_0", []))
            let l_from_row = jr.as_i(jr.call(l_from_geographic_map_cell_position, "getRow_0", []))
            let l_go_column = jr.as_i(jr.call(l_to_geographic_map_cell_position, "getColumn_0", []))
            let l_go_row = jr.as_i(jr.call(l_to_geographic_map_cell_position, "getRow_0", []))
            case jr.truth(case jr.truth(jr.eq(l_from_column, l_go_column)) { True -> jr.eq(l_from_row, l_go_row) False -> jr.JBool(False) }) {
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

fn c1_m7__createallbinarytiledlayerarray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array] = jargs
        let l_tiled_layer_array = jr.new_array("L", 1, [jr.alen(l_geographic_map_interface_array)])
    jr.call(this, "getAllBinaryTiledLayerArray_3", [l_geographic_map_interface_array, l_tiled_layer_array, jr.JInt(0)])
}

fn c1_m8__getallbinarytiledlayerarray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_tiled_layer_array, l_start_index] = jargs
    let l_start_index = jr.as_i(l_start_index)
        let l_geographic_map_interface = jr.cell(jr.JNull)
        let l_size = jr.as_i(jr.alen(l_geographic_map_interface_array))
        let l_count = jr.cell(jr.as_i(jr.JInt(0)))
        {
            let l_index = jr.cell(jr.as_i(jr.add(l_size, l_start_index)))
            jr.for_loop("", fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), l_start_index) }, fn() { Nil }, fn() {
            jr.set(l_geographic_map_interface, jr.aget(l_geographic_map_interface_array, jr.get(l_index)))
            jr.aset(l_tiled_layer_array, jr.incr(fn() { jr.get(l_count) }, fn(jv) { jr.set(l_count, jv) }, 1, True), jr.call(jr.get(l_geographic_map_interface), "getAllBinaryTiledLayer_0", []))
            Nil
        })
            Nil
        }
    l_tiled_layer_array
}

fn c1_m9__move(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_dx, l_dy] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
        let l_geographic_map_interface = jr.cell(jr.JNull)
        let l_size = jr.as_i(jr.alen(l_geographic_map_interface_array))
        {
            let l_index = jr.cell(jr.as_i(l_size))
            jr.for_loop("", fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.set(l_geographic_map_interface, jr.aget(l_geographic_map_interface_array, jr.get(l_index)))
            jr.call(jr.call(jr.get(l_geographic_map_interface), "getAllBinaryTiledLayer_0", []), "moveDXY_2", [l_dx, l_dy])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m10__setposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_geographic_map_interface = jr.cell(jr.JNull)
        let l_size = jr.as_i(jr.alen(l_geographic_map_interface_array))
        {
            let l_index = jr.cell(jr.as_i(l_size))
            jr.for_loop("", fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.set(l_geographic_map_interface, jr.aget(l_geographic_map_interface_array, jr.get(l_index)))
            jr.call(jr.call(jr.get(l_geographic_map_interface), "getAllBinaryTiledLayer_0", []), "setPosition_3", [l_x, l_y, jr.call(jr.call(jr.get(l_geographic_map_interface), "getAllBinaryTiledLayer_0", []), "getZP_0", [])])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BasicGeographicMapUtil",
        "org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("getBorderingRow_2", ["int", "GeographicMapCellPosition"], False, c1_m4__getborderingrow), 
            jr.Method("getBorderingColumn_2", ["int", "GeographicMapCellPosition"], False, c1_m5__getborderingcolumn), 
            jr.Method("isSameCellPosition_2", ["GeographicMapCellPosition", "GeographicMapCellPosition"], False, c1_m6__issamecellposition), 
            jr.Method("createAllBinaryTiledLayerArray_1", ["BasicGeographicMapArr"], False, c1_m7__createallbinarytiledlayerarray), 
            jr.Method("getAllBinaryTiledLayerArray_3", ["BasicGeographicMapArr", "LayerArr", "int"], False, c1_m8__getallbinarytiledlayerarray), 
            jr.Method("move_3", ["BasicGeographicMapArr", "int", "int"], False, c1_m9__move), 
            jr.Method("setPosition_3", ["BasicGeographicMapArr", "int", "int"], False, c1_m10__setposition), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

