// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeographicMapCellPositionFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GeographicMapCellPositionFactory", "hashtable", jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface] = jargs
    jr.method(fn() {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            let l_all_binary_tiled_layer = jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", [])
            let l_geographic_map_cell_position_factory_can_be_null = jr.cell(jr.call(jr.get_static("GeographicMapCellPositionFactory", "hashtable"), "get_1", [jr.call(l_all_binary_tiled_layer, "getDataId_0", [])]))
            case jr.truth(jr.eq(jr.get(l_geographic_map_cell_position_factory_can_be_null), jr.JNull)) {
            True -> {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("Creating GeographicMapCellPositionFactory for TileLayer: ")]), "appendint_1", [jr.to_i(jr.call(jr.call(l_all_binary_tiled_layer, "getDataId_0", []), "intValue_0", []))]), "toString_0", []), this, jr.get_field(l_common_strings, "GET_INSTANCE")])
            jr.set(l_geographic_map_cell_position_factory_can_be_null, jr.new("BasicGeographicMapCellPositionFactory", [l_geographic_map_interface]))
            jr.call(jr.get_static("GeographicMapCellPositionFactory", "hashtable"), "put_2", [jr.call(l_all_binary_tiled_layer, "getDataId_0", []), jr.get(l_geographic_map_cell_position_factory_can_be_null)])
            jr.ret(jr.get(l_geographic_map_cell_position_factory_can_be_null))
            Nil
        }
            False -> {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("Reusing GeographicMapCellPositionFactory for TileLayer: ")]), "appendint_1", [jr.to_i(jr.call(jr.call(l_all_binary_tiled_layer, "getDataId_0", []), "intValue_0", []))]), "toString_0", []), this, jr.get_field(l_common_strings, "GET_INSTANCE")])
            jr.ret(jr.get(l_geographic_map_cell_position_factory_can_be_null))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m4__gethashtable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GeographicMapCellPositionFactory", "hashtable")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GeographicMapCellPositionBaseFactory", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeographicMapCellPositionFactory",
        "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactory",
        "GeographicMapCellPositionBaseFactory",
        [],
        False,
        [#("logUtil", jr.JNull)],
        [#("hashtable", jr.JNull)],
        [
            jr.Method("getInstance_1", ["BasicGeographicMap"], False, c1_m3__getinstance), 
            jr.Method("getHashtable_0", [], True, c1_m4__gethashtable), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

