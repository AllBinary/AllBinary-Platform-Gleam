// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class AllBinaryTiledLayerFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_race_track_info, l_race_track_data] = jargs
        let l_allbinary_tiled_layer = jr.cell(jr.JNull)
        let l_tiled_layer = jr.call(jr.new("TiledLayerFactory", []), "getInstance_1", [l_race_track_data])
        jr.set(l_allbinary_tiled_layer, jr.new("AllBinaryJ2METiledLayer", [jr.call(l_race_track_data, "getId_0", []), l_tiled_layer, jr.call(l_race_track_data, "getMapArray_0", []), jr.call(jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "RED"), "intValue_0", [])]))
        jr.call(jr.get(l_allbinary_tiled_layer), "setCells_1", [jr.call(l_race_track_data, "getMapArray_0", [])])
    jr.get(l_allbinary_tiled_layer)
}

fn c1_m2__getminiinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_race_track_data] = jargs
        let l_small_integer_singleton_factory = jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", [])
        let l_tiled_layer = jr.call(jr.new("TiledLayerFactory", []), "getMiniInstance_1", [l_race_track_data])
        let l_allbinary_tiled_layer = jr.new("AllBinaryJ2METiledLayer", [jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.add(jr.add(jr.call(jr.call(l_race_track_data, "getId_0", []), "intValue_0", []), jr.JInt(100)), jr.JInt(1))]), l_tiled_layer, jr.call(l_race_track_data, "getMapArray_0", []), jr.call(jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "RED"), "intValue_0", [])])
        jr.call(l_allbinary_tiled_layer, "setCells_1", [jr.call(l_race_track_data, "getMapArray_0", [])])
    l_allbinary_tiled_layer
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "AllBinaryTiledLayerFactory",
        "org.allbinary.game.layer.AllBinaryTiledLayerFactory",
        "Object",
        ["AllBinaryTiledLayerFactoryInterface"],
        False,
        [],
        [],
        [
            jr.Method("getInstance_2", ["RaceTrackInfo", "RaceTrackData"], False, c1_m1__getinstance), 
            jr.Method("getMiniInstance_1", ["RaceTrackData"], False, c1_m2__getminiinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

