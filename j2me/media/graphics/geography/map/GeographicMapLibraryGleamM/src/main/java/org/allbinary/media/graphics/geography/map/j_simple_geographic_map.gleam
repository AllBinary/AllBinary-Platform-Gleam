// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class SimpleGeographicMap

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "foregroundBasicColor", jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "NULL_COLOR"))
    jr.set_field(this, "backgroundBasicColor", jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "NULL_COLOR"))
    jr.set_field(this, "geographicMapCellTypeFactory", jr.call_static("GeographicMapCellTypeFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m9__getid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "id")
}

fn c1_m10__getname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "name")
}

fn c1_m11__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m12__getallbinarytiledlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "tiledLayer")
}

fn c1_m14__getcelltypeat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell_position] = jargs
        let l_i__column = jr.as_i(jr.call(l_cell_position, "getColumn_0", []))
        let l_i__row = jr.as_i(jr.call(l_cell_position, "getRow_0", []))
        let l_cell_type_id = jr.cell(jr.as_i(jr.call(jr.get_field(this, "tiledLayer"), "getCell_2", [l_i__column, l_i__row])))
        case jr.truth(jr.lt(jr.get(l_cell_type_id), jr.JInt(0))) {
            True -> {
            jr.set(l_cell_type_id, jr.as_i(jr.call(jr.get_field(this, "tiledLayer"), "getAnimatedTile_1", [jr.get(l_cell_type_id)])))
            Nil
        }
            False -> Nil
        }
    jr.call(jr.get_field(this, "geographicMapCellTypeFactory"), "get_1", [jr.aget(jr.get_field(this, "cellTypeIdToGeographicMapCellType"), jr.get(l_cell_type_id))])
}

fn c1_m15__getcelltypefrommapcelltypeint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell_type_id] = jargs
    let l_cell_type_id = jr.as_i(l_cell_type_id)
    jr.as_i(jr.aget(jr.get_field(this, "cellTypeIdToGeographicMapCellType"), l_cell_type_id))
}

fn c1_m16__getforegroundbasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "foregroundBasicColor")
}

fn c1_m17__setforegroundbasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_foreground_basic_color] = jargs
        jr.set_field(this, "foregroundBasicColor", l_foreground_basic_color)
    jr.JNull
}

fn c1_m18__getbackgroundbasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "backgroundBasicColor")
}

fn c1_m19__setbackgroundbasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_background_basic_color] = jargs
        jr.set_field(this, "backgroundBasicColor", l_background_basic_color)
    jr.JNull
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_name, l_cell_type_id_to_geographic_map_cell_type, l_tiled_layer, l_foreground_basic_color, l_background_basic_color] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "id", l_id)
        jr.set_field(this, "name", l_name)
        jr.set_field(this, "cellTypeIdToGeographicMapCellType", l_cell_type_id_to_geographic_map_cell_type)
        jr.set_field(this, "tiledLayer", l_tiled_layer)
        jr.call(this, "setBackgroundBasicColor_1", [l_background_basic_color])
        jr.call(this, "setForegroundBasicColor_1", [l_foreground_basic_color])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "SimpleGeographicMap",
        "org.allbinary.media.graphics.geography.map.SimpleGeographicMap",
        "Object",
        [],
        False,
        [#("commonStrings", jr.JNull), #("id", jr.JNull), #("name", jr.JNull), #("cellTypeIdToGeographicMapCellType", jr.JNull), #("tiledLayer", jr.JNull), #("foregroundBasicColor", jr.JNull), #("backgroundBasicColor", jr.JNull), #("geographicMapCellTypeFactory", jr.JNull)],
        [],
        [
            jr.Method("getId_0", [], False, c1_m9__getid), 
            jr.Method("getName_0", [], False, c1_m10__getname), 
            jr.Method("reset_0", [], False, c1_m11__reset), 
            jr.Method("getAllBinaryTiledLayer_0", [], False, c1_m12__getallbinarytiledlayer), 
            jr.Method("getCellTypeAt_1", ["GeographicMapCellPosition"], False, c1_m14__getcelltypeat), 
            jr.Method("getCellTypeFromMapCellTypeInt_1", ["int"], False, c1_m15__getcelltypefrommapcelltypeint), 
            jr.Method("getForegroundBasicColor_0", [], False, c1_m16__getforegroundbasiccolor), 
            jr.Method("setForegroundBasicColor_1", ["BasicColor"], False, c1_m17__setforegroundbasiccolor), 
            jr.Method("getBackgroundBasicColor_0", [], False, c1_m18__getbackgroundbasiccolor), 
            jr.Method("setBackgroundBasicColor_1", ["BasicColor"], False, c1_m19__setbackgroundbasiccolor), 
            jr.Method("jinit_6", ["Integer", "String", "intArr", "AllBinaryTiledLayer", "BasicColor", "BasicColor"], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}

