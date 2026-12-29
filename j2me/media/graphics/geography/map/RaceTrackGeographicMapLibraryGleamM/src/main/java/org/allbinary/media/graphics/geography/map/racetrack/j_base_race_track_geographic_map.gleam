// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BaseRaceTrackGeographicMap

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m6__getracetrackinfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "raceTrackInfo")
}

fn c1_m7__setracetrackinfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_a_race_track_info] = jargs
        jr.set_field(this, "raceTrackInfo", l_a_race_track_info)
    jr.JNull
}

fn c1_m8__setminibasicgeographicmap(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_mini_basic_geographic_map] = jargs
        jr.set_field(this, "miniGeographicMap", l_mini_basic_geographic_map)
    jr.JNull
}

fn c1_m9__getminibasicgeographicmap(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "miniGeographicMap")
}

fn c1_m10__getracetrackdata(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "raceTrackData")
}

fn c1_m11__setracetrackdata(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_race_track_data] = jargs
        jr.set_field(this, "raceTrackData", l_race_track_data)
    jr.JNull
}

fn c1_m12__getid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call_super("BasicGeographicMap", this, "getId_0", [])
}

fn c1_m13__getname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call_super("BasicGeographicMap", this, "getName_0", [])
}

fn c1_m14__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_super("BasicGeographicMap", this, "reset_0", [])
    jr.JNull
}

fn c1_m15__getallbinarytiledlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call_super("BasicGeographicMap", this, "getAllBinaryTiledLayer_0", [])
}

fn c1_m16__getcelltypefrommapcelltypeint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell_type_id] = jargs
    let l_cell_type_id = jr.as_i(l_cell_type_id)
    jr.as_i(jr.call_super("BasicGeographicMap", this, "getCellTypeFromMapCellTypeInt_1", [l_cell_type_id]))
}

fn c1_m17__getcelltypeat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell_position] = jargs
    jr.call_super("BasicGeographicMap", this, "getCellTypeAt_1", [l_cell_position])
}

fn c1_m18__getforegroundbasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call_super("BasicGeographicMap", this, "getForegroundBasicColor_0", [])
}

fn c1_m19__getbackgroundbasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call_super("BasicGeographicMap", this, "getBackgroundBasicColor_0", [])
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_race_track_info, l_race_track_data, l_tiled_layer, l_mini_geographic_map, l_geographic_map_cell_position_factory_interface, l_geographic_map_cell_position_base_factory, l_geographic_map_cell_type_factory] = jargs
        jr.super_init("BasicGeographicMap", this, [jr.call(l_race_track_info, "getId_0", []), jr.call(l_race_track_info, "getName_0", []), jr.call(l_race_track_data, "getCellTypeIdToGeographicMapCellTypeArray_0", []), l_tiled_layer, jr.call(l_race_track_info, "getForegroundBasicColor_0", []), jr.call(l_race_track_info, "getBackgroundBasicColor_0", []), l_geographic_map_cell_position_factory_interface, l_geographic_map_cell_position_base_factory, l_geographic_map_cell_type_factory])
        c1_jfields(this)
        jr.set_field(this, "raceTrackInfo", l_race_track_info)
        jr.set_field(this, "raceTrackData", l_race_track_data)
        jr.set_field(this, "miniGeographicMap", l_mini_geographic_map)
        let l_mini_tiled_layer = jr.call(jr.get_field(this, "miniGeographicMap"), "getAllBinaryTiledLayer_0", [])
        case jr.truth(jr.ne(jr.call(l_mini_tiled_layer, "getColumns_0", []), jr.call(jr.call_inherited(this, "BaseRaceTrackGeographicMap", "getGeographicMapCellPositionFactory_0", []), "getColumns_0", []))) {
            True -> {
            let l_error = jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("RaceTrackMap has incorrect Mini Map columns: ")]), "appendint_1", [jr.to_i(jr.call(l_mini_tiled_layer, "getColumns_0", []))]), "append_1", [jr.JStr(" != ")]), "appendint_1", [jr.to_i(jr.call(jr.call_inherited(this, "BaseRaceTrackGeographicMap", "getGeographicMapCellPositionFactory_0", []), "getColumns_0", []))]), "toString_0", [])
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.get_field(l_common_strings, "CONSTRUCTOR")])
            jr.throw(jr.new("Exception", [l_error]))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.ne(jr.call(l_mini_tiled_layer, "getRows_0", []), jr.call(jr.call_inherited(this, "BaseRaceTrackGeographicMap", "getGeographicMapCellPositionFactory_0", []), "getRows_0", []))) {
            True -> {
            let l_error = jr.JStr("RaceTrackMap has incorrect Mini Map rows")
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.get_field(l_common_strings, "CONSTRUCTOR")])
            jr.throw(jr.new("Exception", [l_error]))
            Nil
        }
            False -> Nil
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BaseRaceTrackGeographicMap",
        "org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap",
        "BasicGeographicMap",
        ["RaceTrackGeographicMapInterface"],
        False,
        [#("logUtil", jr.JNull), #("raceTrackInfo", jr.JNull), #("raceTrackData", jr.JNull), #("miniGeographicMap", jr.JNull)],
        [],
        [
            jr.Method("getRaceTrackInfo_0", [], False, c1_m6__getracetrackinfo), 
            jr.Method("setRaceTrackInfo_1", ["RaceTrackInfo"], False, c1_m7__setracetrackinfo), 
            jr.Method("setMiniBasicGeographicMap_1", ["BasicGeographicMap"], False, c1_m8__setminibasicgeographicmap), 
            jr.Method("getMiniBasicGeographicMap_0", [], False, c1_m9__getminibasicgeographicmap), 
            jr.Method("getRaceTrackData_0", [], False, c1_m10__getracetrackdata), 
            jr.Method("setRaceTrackData_1", ["RaceTrackData"], False, c1_m11__setracetrackdata), 
            jr.Method("getId_0", [], False, c1_m12__getid), 
            jr.Method("getName_0", [], False, c1_m13__getname), 
            jr.Method("reset_0", [], False, c1_m14__reset), 
            jr.Method("getAllBinaryTiledLayer_0", [], False, c1_m15__getallbinarytiledlayer), 
            jr.Method("getCellTypeFromMapCellTypeInt_1", ["int"], False, c1_m16__getcelltypefrommapcelltypeint), 
            jr.Method("getCellTypeAt_1", ["GeographicMapCellPosition"], False, c1_m17__getcelltypeat), 
            jr.Method("getForegroundBasicColor_0", [], False, c1_m18__getforegroundbasiccolor), 
            jr.Method("getBackgroundBasicColor_0", [], False, c1_m19__getbackgroundbasiccolor), 
            jr.Method("jinit_7", ["RaceTrackInfo", "RaceTrackData", "AllBinaryTiledLayer", "BasicGeographicMap", "GeographicMapCellPositionFactoryInterface", "GeographicMapCellPositionBaseFactory", "GeographicMapCellTypeFactory"], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

