// Generated Code Do Not Modify
// package org.allbinary.game.view
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class TileLayerPositionIntoViewPositionUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_canvas_interface, l_view_position] = jargs
        let l_geographic_map_composite_interface = jr.call(l_game_canvas_interface, "getLayerManager_0", [])
        let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
        let l_tiled_layer = jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", [])
        jr.call(l_view_position, "setTiledLayer_1", [l_tiled_layer])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "TileLayerPositionIntoViewPositionUtil",
        "org.allbinary.game.view.TileLayerPositionIntoViewPositionUtil",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("init_2", ["AllBinaryGameCanvas", "TileLayerPositionIntoViewPosition"], True, c1_m1__init), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

