// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class NullRaceTrackGeographicMap

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("NullRaceTrackGeographicMap", "NULL_RACE_TRACK_GEOGRAPHIC_MAP", jr.new("NullRaceTrackGeographicMap", []))
    jr.JNull
}

fn c1_m2__getid(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m3__getname(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m4__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m5__getallbinarytiledlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m6__getcellpositionsat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_current_cell_position_array, l_cell_position_array] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m7__getcellpositionatxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m8__getcellpositionatxynothrow(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m9__getcelltypefrommapcelltypeint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell_type_id] = jargs
    let l_cell_type_id = jr.as_i(l_cell_type_id)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m10__getcelltypeatxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m11__getcelltypeat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m12__getgeographicmapcellpositionfactory(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m13__getgeographicmapcellpositionfactoryinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m14__getforegroundbasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m15__getbackgroundbasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m16__getracetrackinfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m17__setracetrackinfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_a_race_track_info] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m18__getracetrackdata(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m19__setracetrackdata(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_race_track_data] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "NullRaceTrackGeographicMap",
        "org.allbinary.media.graphics.geography.map.racetrack.NullRaceTrackGeographicMap",
        "Object",
        ["RaceTrackGeographicMapInterface"],
        False,
        [],
        [#("NULL_RACE_TRACK_GEOGRAPHIC_MAP", jr.JNull)],
        [
            jr.Method("getId_0", [], False, c1_m2__getid), 
            jr.Method("getName_0", [], False, c1_m3__getname), 
            jr.Method("reset_0", [], False, c1_m4__reset), 
            jr.Method("getAllBinaryTiledLayer_0", [], False, c1_m5__getallbinarytiledlayer), 
            jr.Method("getCellPositionsAt_3", ["Layer", "GeographicMapCellPositionArrArr", "GeographicMapCellPositionArrArr"], False, c1_m6__getcellpositionsat), 
            jr.Method("getCellPositionAtXY_2", ["int", "int"], False, c1_m7__getcellpositionatxy), 
            jr.Method("getCellPositionAtXYNoThrow_2", ["int", "int"], False, c1_m8__getcellpositionatxynothrow), 
            jr.Method("getCellTypeFromMapCellTypeInt_1", ["int"], False, c1_m9__getcelltypefrommapcelltypeint), 
            jr.Method("getCellTypeAtXY_2", ["int", "int"], False, c1_m10__getcelltypeatxy), 
            jr.Method("getCellTypeAt_1", ["GeographicMapCellPosition"], False, c1_m11__getcelltypeat), 
            jr.Method("getGeographicMapCellPositionFactory_0", [], False, c1_m12__getgeographicmapcellpositionfactory), 
            jr.Method("getGeographicMapCellPositionFactoryInterface_0", [], False, c1_m13__getgeographicmapcellpositionfactoryinterface), 
            jr.Method("getForegroundBasicColor_0", [], False, c1_m14__getforegroundbasiccolor), 
            jr.Method("getBackgroundBasicColor_0", [], False, c1_m15__getbackgroundbasiccolor), 
            jr.Method("getRaceTrackInfo_0", [], False, c1_m16__getracetrackinfo), 
            jr.Method("setRaceTrackInfo_1", ["RaceTrackInfo"], False, c1_m17__setracetrackinfo), 
            jr.Method("getRaceTrackData_0", [], False, c1_m18__getracetrackdata), 
            jr.Method("setRaceTrackData_1", ["RaceTrackData"], False, c1_m19__setracetrackdata), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

