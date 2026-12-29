// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RaceTrackData

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "tileSetImage", jr.get_static("NullImage", "NULL_IMAGE"))
    jr.set_field(this, "miniTileSetImage", jr.get_static("NullImage", "NULL_IMAGE"))
    jr.set_field(this, "cellWidth", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "cellHeight", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "miniCellWidth", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "miniCellHeight", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "mapArray", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_INT_ARRAY_ARRAY"))
    jr.set_field(this, "cellTypeIdToGeographicMapCellTypeArray", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_INT_ARRAY"))
    jr.set_field(this, "NO_OVER_PASSES_ARRAY", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.set_field(this, "overPassGeographicMapCellPositionArray", jr.get_field(this, "NO_OVER_PASSES_ARRAY"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m13__setmaparray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_map_array] = jargs
        jr.set_field(this, "mapArray", l_map_array)
    jr.JNull
}

fn c1_m14__getmaparray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "mapArray")
}

fn c1_m15__setcelltypeidtogeographicmapcelltypearray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell_type_id_to_geographic_map_cell_type_array] = jargs
        jr.set_field(this, "cellTypeIdToGeographicMapCellTypeArray", l_cell_type_id_to_geographic_map_cell_type_array)
    jr.JNull
}

fn c1_m16__getcelltypeidtogeographicmapcelltypearray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "cellTypeIdToGeographicMapCellTypeArray")
}

fn c1_m17__setcellwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell_width] = jargs
    let l_cell_width = jr.as_i(l_cell_width)
        jr.set_field(this, "cellWidth", jr.as_i(l_cell_width))
    jr.JNull
}

fn c1_m18__getcellwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "cellWidth"))
}

fn c1_m19__setcellheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell_height] = jargs
    let l_cell_height = jr.as_i(l_cell_height)
        jr.set_field(this, "cellHeight", jr.as_i(l_cell_height))
    jr.JNull
}

fn c1_m20__getcellheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "cellHeight"))
}

fn c1_m21__getoverpassgeographicmapcellpositionarray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "overPassGeographicMapCellPositionArray")
}

fn c1_m22__setoverpassgeographicmapcellpositionarray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_over_pass_geographic_map_cell_position_array] = jargs
        jr.set_field(this, "overPassGeographicMapCellPositionArray", l_over_pass_geographic_map_cell_position_array)
    jr.JNull
}

fn c1_m23__gettilesetimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "tileSetImage")
}

fn c1_m24__settilesetimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tile_set_image] = jargs
        jr.set_field(this, "tileSetImage", l_tile_set_image)
    jr.JNull
}

fn c1_m25__getminitilesetimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "miniTileSetImage")
}

fn c1_m26__setminitilesetimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_mini_tile_set_image] = jargs
        jr.set_field(this, "miniTileSetImage", l_mini_tile_set_image)
    jr.JNull
}

fn c1_m27__getminicellwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "miniCellWidth"))
}

fn c1_m28__setminicellwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_mini_cell_width] = jargs
    let l_mini_cell_width = jr.as_i(l_mini_cell_width)
        jr.set_field(this, "miniCellWidth", jr.as_i(l_mini_cell_width))
    jr.JNull
}

fn c1_m29__getminicellheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "miniCellHeight"))
}

fn c1_m30__setminicellheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_mini_cell_height] = jargs
    let l_mini_cell_height = jr.as_i(l_mini_cell_height)
        jr.set_field(this, "miniCellHeight", jr.as_i(l_mini_cell_height))
    jr.JNull
}

fn c1_m31__setid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
        jr.set_field(this, "id", l_id)
    jr.JNull
}

fn c1_m32__getid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "id")
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_cell_width, l_cell_height, l_mini_cell_width, l_mini_cell_height, l_cell_type_id_to_geographic_map_cell_type_array, l_map_array] = jargs
    let l_cell_width = jr.as_i(l_cell_width)
    let l_cell_height = jr.as_i(l_cell_height)
    let l_mini_cell_width = jr.as_i(l_mini_cell_width)
    let l_mini_cell_height = jr.as_i(l_mini_cell_height)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "id", l_id)
        jr.set_field(this, "cellWidth", jr.as_i(l_cell_width))
        jr.set_field(this, "cellHeight", jr.as_i(l_cell_height))
        jr.set_field(this, "miniCellWidth", jr.as_i(l_mini_cell_width))
        jr.set_field(this, "miniCellHeight", jr.as_i(l_mini_cell_height))
        jr.set_field(this, "mapArray", l_map_array)
        jr.set_field(this, "cellTypeIdToGeographicMapCellTypeArray", l_cell_type_id_to_geographic_map_cell_type_array)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RaceTrackData",
        "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData",
        "Object",
        [],
        False,
        [#("tileSetImage", jr.JNull), #("miniTileSetImage", jr.JNull), #("cellWidth", jr.JInt(0)), #("cellHeight", jr.JInt(0)), #("miniCellWidth", jr.JInt(0)), #("miniCellHeight", jr.JInt(0)), #("mapArray", jr.JNull), #("cellTypeIdToGeographicMapCellTypeArray", jr.JNull), #("NO_OVER_PASSES_ARRAY", jr.JNull), #("overPassGeographicMapCellPositionArray", jr.JNull), #("id", jr.JNull)],
        [],
        [
            jr.Method("setMapArray_1", ["intArrArr"], False, c1_m13__setmaparray), 
            jr.Method("getMapArray_0", [], False, c1_m14__getmaparray), 
            jr.Method("setCellTypeIdToGeographicMapCellTypeArray_1", ["intArr"], False, c1_m15__setcelltypeidtogeographicmapcelltypearray), 
            jr.Method("getCellTypeIdToGeographicMapCellTypeArray_0", [], False, c1_m16__getcelltypeidtogeographicmapcelltypearray), 
            jr.Method("setCellWidth_1", ["int"], False, c1_m17__setcellwidth), 
            jr.Method("getCellWidth_0", [], False, c1_m18__getcellwidth), 
            jr.Method("setCellHeight_1", ["int"], False, c1_m19__setcellheight), 
            jr.Method("getCellHeight_0", [], False, c1_m20__getcellheight), 
            jr.Method("getOverPassGeographicMapCellPositionArray_0", [], False, c1_m21__getoverpassgeographicmapcellpositionarray), 
            jr.Method("setOverPassGeographicMapCellPositionArray_1", ["CellPositionArr"], False, c1_m22__setoverpassgeographicmapcellpositionarray), 
            jr.Method("getTileSetImage_0", [], False, c1_m23__gettilesetimage), 
            jr.Method("setTileSetImage_1", ["MidpImage"], False, c1_m24__settilesetimage), 
            jr.Method("getMiniTileSetImage_0", [], False, c1_m25__getminitilesetimage), 
            jr.Method("setMiniTileSetImage_1", ["MidpImage"], False, c1_m26__setminitilesetimage), 
            jr.Method("getMiniCellWidth_0", [], False, c1_m27__getminicellwidth), 
            jr.Method("setMiniCellWidth_1", ["int"], False, c1_m28__setminicellwidth), 
            jr.Method("getMiniCellHeight_0", [], False, c1_m29__getminicellheight), 
            jr.Method("setMiniCellHeight_1", ["int"], False, c1_m30__setminicellheight), 
            jr.Method("setId_1", ["Integer"], False, c1_m31__setid), 
            jr.Method("getId_0", [], False, c1_m32__getid), 
            jr.Method("jinit_7", ["Integer", "int", "int", "int", "int", "intArr", "intArrArr"], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

