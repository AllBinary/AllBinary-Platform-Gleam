// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class TopViewCharacterBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__terrainevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_direction, l_x, l_y, l_geographic_map_interface_array, l_geographic_map_cell_position] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.JNull
}

fn c1_m2__terrainmove(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_geographic_map_interface_array, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.JNull
}

fn c1_m3__hassolidblock(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array] = jargs
    jr.method(fn() {
            let l_size = jr.as_i(jr.alen(l_geographic_map_interface_array))
            let l_basic_top_view_geographic_map_cell_type_factory = jr.cell(jr.JNull)
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_basic_top_view_geographic_map_cell_type_factory, jr.call(jr.aget(l_geographic_map_interface_array, jr.get(l_index)), "getGeographicMapCellTypeFactory_0", []))
            case jr.truth(jr.call(jr.get_field(jr.get(l_basic_top_view_geographic_map_cell_type_factory), "BLOCK_CELL_TYPE"), "isType_1", [jr.aget(l_geographic_map_cell_type_array, jr.get(l_index))])) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "TopViewCharacterBehavior",
        "org.allbinary.game.behavior.topview.TopViewCharacterBehavior",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("terrainEvent_6", ["AllBinaryLayer", "Direction", "int", "int", "BasicGeographicMapArr", "GeographicMapCellPosition"], False, c1_m1__terrainevent), 
            jr.Method("terrainMove_4", ["AllBinaryLayer", "BasicGeographicMapArr", "int", "int"], False, c1_m2__terrainmove), 
            jr.Method("hasSolidBlock_2", ["BasicGeographicMapArr", "GeographicMapCellTypeArr"], False, c1_m3__hassolidblock), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

