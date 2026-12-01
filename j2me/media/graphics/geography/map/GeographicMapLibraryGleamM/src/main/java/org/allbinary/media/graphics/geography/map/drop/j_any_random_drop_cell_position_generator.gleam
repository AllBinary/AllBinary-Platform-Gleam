// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.drop
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class AnyRandomDropCellPositionGenerator

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "list", jr.new("BasicArrayListD", []))
    jr.set_field(this, "geographicMapInterface", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager, l_geographic_map_interface] = jargs
        jr.set_field(this, "geographicMapInterface", l_geographic_map_interface)
        let l_basic_geographic_map_cell_position_factory = jr.call(l_geographic_map_interface, "getGeographicMapCellPositionFactory_0", [])
        let l_random_factory = jr.call_static("MyRandomFactory", "getInstance_0", [])
        let l_tiled_layer = jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", [])
        let l_total = jr.as_i(jr.mul(jr.call(l_tiled_layer, "getColumns_0", []), jr.call(l_tiled_layer, "getRows_0", [])))
        let l_random_column = jr.cell(jr.as_i(jr.JInt(0)))
        let l_random_row = jr.cell(jr.as_i(jr.JInt(0)))
        let l_geographic_map_cell_position = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(l_total))
            jr.for_loop("", fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.set(l_random_column, jr.as_i(jr.call(l_random_factory, "getAbsoluteNextInt_1", [jr.call(l_tiled_layer, "getColumns_0", [])])))
            jr.set(l_random_row, jr.as_i(jr.call(l_random_factory, "getAbsoluteNextInt_1", [jr.call(l_tiled_layer, "getRows_0", [])])))
            jr.set(l_geographic_map_cell_position, jr.call(l_basic_geographic_map_cell_position_factory, "getAt_2", [jr.get(l_random_column), jr.get(l_random_row)]))
            case jr.truth(jr.call_inherited(this, "AnyRandomDropCellPositionGenerator", "isDropAllowedAt_1", [jr.get(l_geographic_map_cell_position)])) {
                True -> {
                jr.call(jr.get_field(this, "list"), "add_1", [jr.get(l_geographic_map_cell_position)])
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

fn c1_m4__processtick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_layer_manager] = jargs
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BaseDropCellPositionGenerator", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "AnyRandomDropCellPositionGenerator",
        "org.allbinary.media.graphics.geography.map.drop.AnyRandomDropCellPositionGenerator",
        "BaseDropCellPositionGenerator",
        [],
        False,
        [#("list", jr.JNull), #("geographicMapInterface", jr.JNull)],
        [],
        [
            jr.Method("update_2", ["AllBinaryGameLayerManager", "BasicGeographicMap"], False, c1_m3__update), 
            jr.Method("processTick_1", ["AllBinaryLayerManager"], False, c1_m4__processtick), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

