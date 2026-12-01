// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class TiledLayerFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_race_track_data] = jargs
        let l_map_array = jr.call(l_race_track_data, "getMapArray_0", [])
    jr.new("TiledLayer", [jr.alen(jr.aget(l_map_array, jr.JInt(0))), jr.alen(l_map_array), jr.call(l_race_track_data, "getTileSetImage_0", []), jr.call(l_race_track_data, "getCellWidth_0", []), jr.call(l_race_track_data, "getCellHeight_0", [])])
}

fn c1_m2__getminiinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_race_track_data] = jargs
        let l_map_array = jr.call(l_race_track_data, "getMapArray_0", [])
    jr.new("TiledLayer", [jr.alen(jr.aget(l_map_array, jr.JInt(0))), jr.alen(l_map_array), jr.call(l_race_track_data, "getMiniTileSetImage_0", []), jr.call(l_race_track_data, "getMiniCellWidth_0", []), jr.call(l_race_track_data, "getMiniCellHeight_0", [])])
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "TiledLayerFactory",
        "org.allbinary.media.graphics.geography.map.racetrack.TiledLayerFactory",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("getInstance_1", ["RaceTrackData"], False, c1_m1__getinstance), 
            jr.Method("getMiniInstance_1", ["RaceTrackData"], False, c1_m2__getminiinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

