// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeographicMapCellPositionTracking

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "currentGeographicMapCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
    jr.set_field(this, "previousGeographicMapCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
    jr.set_field(this, "newGeographicMapCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
    jr.set_field(this, "currentCellType", jr.get_static("GeographicMapCellType", "NULL_GEOGRAPHIC_MAP_CELL_TYPE"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m6__getcurrentovercelltype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map] = jargs
        let l_geographic_map_cell_position = jr.get_field(this, "currentGeographicMapCellPosition")
        case jr.truth(jr.ne(l_geographic_map_cell_position, jr.get_field(this, "previousGeographicMapCellPosition"))) {
            True -> {
            jr.set_field(this, "currentCellType", jr.call(l_geographic_map, "getCellTypeAt_1", [l_geographic_map_cell_position]))
            Nil
        }
            False -> Nil
        }
    jr.get_field(this, "currentCellType")
}

fn c1_m7__updatestart(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_canvas_interface, l_layer] = jargs
    jr.method(fn() {
            case jr.truth(jr.ne(l_game_canvas_interface, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) {
            True -> {
            let l_geographic_map_composite_interface = jr.call(l_game_canvas_interface, "getLayerManager_0", [])
            let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
            jr.set_field(this, "newGeographicMapCellPosition", jr.call(l_geographic_map_interface, "getCellPositionAtXY_2", [jr.add(jr.call(l_layer, "getXP_0", []), jr.call(l_layer, "getHalfWidth_0", [])), jr.add(jr.call(l_layer, "getYP_0", []), jr.call(l_layer, "getHalfHeight_0", []))]))
            case jr.truth(jr.ne(jr.get_field(this, "newGeographicMapCellPosition"), jr.get_field(this, "currentGeographicMapCellPosition"))) {
                True -> {
                jr.set_field(this, "currentGeographicMapCellPosition", jr.get_field(this, "newGeographicMapCellPosition"))
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m8__updateend(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.ne(jr.get_field(this, "currentGeographicMapCellPosition"), jr.get_field(this, "previousGeographicMapCellPosition"))) {
            True -> {
            jr.set_field(this, "previousGeographicMapCellPosition", jr.get_field(this, "currentGeographicMapCellPosition"))
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m9__getpreviousgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "previousGeographicMapCellPosition")
}

fn c1_m10__getcurrentgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "currentGeographicMapCellPosition")
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeographicMapCellPositionTracking",
        "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking",
        "Object",
        [],
        False,
        [#("currentGeographicMapCellPosition", jr.JNull), #("previousGeographicMapCellPosition", jr.JNull), #("newGeographicMapCellPosition", jr.JNull), #("currentCellType", jr.JNull)],
        [],
        [
            jr.Method("getCurrentOverCellType_1", ["BasicGeographicMap"], False, c1_m6__getcurrentovercelltype), 
            jr.Method("updateStart_2", ["AllBinaryGameCanvasInterface", "AllBinaryLayer"], False, c1_m7__updatestart), 
            jr.Method("updateEnd_0", [], False, c1_m8__updateend), 
            jr.Method("getPreviousGeographicMapCellPosition_0", [], False, c1_m9__getpreviousgeographicmapcellposition), 
            jr.Method("getCurrentGeographicMapCellPosition_0", [], False, c1_m10__getcurrentgeographicmapcellposition), 
            jr.Method("jinit_0", [], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

