// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BasicGeographicMapFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_race_track_info, l_race_track_data, l_tiled_layer_factory_interface, l_geographic_map_cell_position_factory_interface, l_geographic_map_cell_type_factory] = jargs
    jr.new("BasicGeographicMap", [jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.add(jr.add(jr.call(jr.call(l_race_track_info, "getId_0", []), "intValue_0", []), jr.JInt(100)), jr.JInt(1))]), jr.call(l_race_track_info, "getName_0", []), jr.call(l_race_track_data, "getCellTypeIdToGeographicMapCellTypeArray_0", []), jr.call(l_tiled_layer_factory_interface, "getMiniInstance_1", [l_race_track_data]), jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "CLEAR_COLOR"), jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "CLEAR_COLOR"), l_geographic_map_cell_position_factory_interface, jr.new("GeographicMapCellPositionBaseFactory", []), l_geographic_map_cell_type_factory])
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BasicGeographicMapFactory",
        "org.allbinary.media.graphics.geography.map.racetrack.BasicGeographicMapFactory",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("getInstance_5", ["RaceTrackInfo", "RaceTrackData", "AllBinaryTiledLayerFactoryInterface", "GeographicMapCellPositionFactoryInterface", "GeographicMapCellTypeFactory"], False, c1_m1__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

