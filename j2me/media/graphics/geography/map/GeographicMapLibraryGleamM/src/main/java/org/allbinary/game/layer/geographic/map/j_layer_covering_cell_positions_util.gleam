// Generated Code Do Not Modify
// package org.allbinary.game.layer.geographic.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class LayerCoveringCellPositionsUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "cellPositionsUtil", jr.call_static("CellPositionsUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("LayerCoveringCellPositionsUtil", "instance", jr.new("LayerCoveringCellPositionsUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("LayerCoveringCellPositionsUtil", "instance")
}

fn c1_m4__getallxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_layer_interface, l_x, l_y, l_reusable_list] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_top_left_geographic_map_cell_position = jr.call(l_geographic_map_interface, "getCellPositionAtXY_2", [l_x, l_y])
    jr.call(this, "getAll_4", [l_geographic_map_interface, l_top_left_geographic_map_cell_position, l_layer_interface, l_reusable_list])
}

fn c1_m5__getall(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_top_left_geographic_map_cell_position, l_layer_interface, l_reusable_list] = jargs
        jr.call(l_reusable_list, "clear_0", [])
        let l_columns = jr.cell(jr.as_i(jr.div(jr.call(l_layer_interface, "getWidth_0", []), jr.call(jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", []), "getCellWidth_0", []))))
        let l_rows = jr.cell(jr.as_i(jr.div(jr.call(l_layer_interface, "getHeight_0", []), jr.call(jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", []), "getCellHeight_0", []))))
        case jr.truth(jr.eq(jr.get(l_columns), jr.JInt(0))) {
            True -> {
            jr.set(l_columns, jr.as_i(jr.JInt(1)))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.eq(jr.get(l_rows), jr.JInt(0))) {
            True -> {
            jr.set(l_rows, jr.as_i(jr.JInt(1)))
            Nil
        }
            False -> Nil
        }
    jr.call(jr.get_field(this, "cellPositionsUtil"), "getAll_5", [l_geographic_map_interface, l_top_left_geographic_map_cell_position, jr.get(l_columns), jr.get(l_rows), l_reusable_list])
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "LayerCoveringCellPositionsUtil",
        "org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil",
        "Object",
        [],
        False,
        [#("cellPositionsUtil", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("getAllXY_5", ["BasicGeographicMap", "AllBinaryLayer", "int", "int", "BasicArrayList"], False, c1_m4__getallxy), 
            jr.Method("getAll_4", ["BasicGeographicMap", "GeographicMapCellPosition", "AllBinaryLayer", "BasicArrayList"], False, c1_m5__getall), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

