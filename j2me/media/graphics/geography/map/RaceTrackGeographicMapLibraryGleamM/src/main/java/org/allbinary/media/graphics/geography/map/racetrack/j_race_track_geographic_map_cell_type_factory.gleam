// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RaceTrackGeographicMapCellTypeFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "EMPTY_CELL_TYPE", jr.new("GeographicMapCellType", [jr.JInt(0), jr.JInt(-1)]))
    jr.set_field(this, "EASY_CELL_TYPE", jr.get_field(this, "EMPTY_CELL_TYPE"))
    jr.set_field(this, "FINISH_LINE_ROAD_CELL_TYPE", jr.get_static("GeographicMapCellType", "NULL_GEOGRAPHIC_MAP_CELL_TYPE"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("RaceTrackGeographicMapCellTypeFactory", "instanceC", jr.new("RaceTrackGeographicMapCellTypeFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("RaceTrackGeographicMapCellTypeFactory", "instanceC")
}

fn c1_m15__getstarttype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "START_LINE_ROAD_CELL_TYPE"), "getType_0", []))
}

fn c1_m16__getendtype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "FINISH_LINE_ROAD_CELL_TYPE"), "getType_0", []))
}

fn c1_m17__getemptytype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "EMPTY_CELL_TYPE"), "getType_0", []))
}

fn c1_m18__ispath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell_type] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.ne(l_cell_type, jr.get_field(this, "EMPTY_CELL_TYPE"))) { True -> jr.ne(l_cell_type, jr.get_field(this, "EASY_CELL_TYPE")) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_jinit14(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GeographicMapCellTypeFactory", this, [])
    c1_jfields(this)
        let l_race_track_geographic_map_cell_types = jr.call_static("RaceTrackGeographicMapCellTypes", "getInstance_0", [])
        jr.set_field(this, "BOTTOM_LEFT_TURN_ROAD_CELL_TYPE", jr.get_field(l_race_track_geographic_map_cell_types, "BOTTOM_LEFT_TURN_ROAD_CELL_TYPE"))
        jr.set_field(this, "BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE", jr.get_field(l_race_track_geographic_map_cell_types, "BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE"))
        jr.set_field(this, "TOP_LEFT_TURN_ROAD_CELL_TYPE", jr.get_field(l_race_track_geographic_map_cell_types, "TOP_LEFT_TURN_ROAD_CELL_TYPE"))
        jr.set_field(this, "TOP_RIGHT_TURN_ROAD_CELL_TYPE", jr.get_field(l_race_track_geographic_map_cell_types, "TOP_RIGHT_TURN_ROAD_CELL_TYPE"))
        jr.set_field(this, "HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE", jr.get_field(l_race_track_geographic_map_cell_types, "HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE"))
        jr.set_field(this, "VERTICAL_STRAIGHT_ROAD_CELL_TYPE", jr.get_field(l_race_track_geographic_map_cell_types, "VERTICAL_STRAIGHT_ROAD_CELL_TYPE"))
        jr.set_field(this, "START_LINE_ROAD_CELL_TYPE", jr.get_field(l_race_track_geographic_map_cell_types, "START_LINE_ROAD_CELL_TYPE"))
        jr.set_field(this, "DEFAULT_FINISH_LINE_ROAD_CELL_TYPE", jr.get_field(l_race_track_geographic_map_cell_types, "DEFAULT_FINISH_LINE_ROAD_CELL_TYPE"))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RaceTrackGeographicMapCellTypeFactory",
        "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory",
        "GeographicMapCellTypeFactory",
        [],
        False,
        [#("EMPTY_CELL_TYPE", jr.JNull), #("EASY_CELL_TYPE", jr.JNull), #("BOTTOM_LEFT_TURN_ROAD_CELL_TYPE", jr.JNull), #("BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE", jr.JNull), #("TOP_LEFT_TURN_ROAD_CELL_TYPE", jr.JNull), #("TOP_RIGHT_TURN_ROAD_CELL_TYPE", jr.JNull), #("HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE", jr.JNull), #("VERTICAL_STRAIGHT_ROAD_CELL_TYPE", jr.JNull), #("START_LINE_ROAD_CELL_TYPE", jr.JNull), #("DEFAULT_FINISH_LINE_ROAD_CELL_TYPE", jr.JNull), #("FINISH_LINE_ROAD_CELL_TYPE", jr.JNull)],
        [#("instanceC", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("getStartType_0", [], False, c1_m15__getstarttype), 
            jr.Method("getEndType_0", [], False, c1_m16__getendtype), 
            jr.Method("getEmptyType_0", [], False, c1_m17__getemptytype), 
            jr.Method("isPath_1", ["GeographicMapCellType"], False, c1_m18__ispath), 
            jr.Method("jinit_0", [], False, c1_jinit14)],
        c1_jfields,
        c1_jclinit,
    )
}

