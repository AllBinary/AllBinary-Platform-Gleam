// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RaceTrackGeographicMapCellTypes

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("RaceTrackGeographicMapCellTypes", "instance", jr.new("RaceTrackGeographicMapCellTypes", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("RaceTrackGeographicMapCellTypes", "instance")
}

fn c1_jinit11(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "BOTTOM_LEFT_TURN_ROAD_CELL_TYPE", jr.new("RaceTrackGeographicMapCellType", [jr.JStr("Bottom Left Turn"), jr.JInt(1), jr.JInt(1), jr.JInt(0)]))
        jr.set_field(this, "BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE", jr.new("RaceTrackGeographicMapCellType", [jr.JStr("Bottom Right Turn"), jr.JInt(2), jr.JInt(1), jr.JInt(0)]))
        jr.set_field(this, "TOP_LEFT_TURN_ROAD_CELL_TYPE", jr.new("RaceTrackGeographicMapCellType", [jr.JStr("Top Left Turn"), jr.JInt(3), jr.JInt(1), jr.JInt(0)]))
        jr.set_field(this, "TOP_RIGHT_TURN_ROAD_CELL_TYPE", jr.new("RaceTrackGeographicMapCellType", [jr.JStr("Top Right Turne"), jr.JInt(4), jr.JInt(1), jr.JInt(0)]))
        jr.set_field(this, "HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE", jr.new("RaceTrackGeographicMapCellType", [jr.JStr("Horizontal Straight"), jr.JInt(5), jr.JInt(1), jr.JInt(0)]))
        jr.set_field(this, "VERTICAL_STRAIGHT_ROAD_CELL_TYPE", jr.new("RaceTrackGeographicMapCellType", [jr.JStr("Vertical Straight"), jr.JInt(6), jr.JInt(1), jr.JInt(0)]))
        jr.set_field(this, "START_LINE_ROAD_CELL_TYPE", jr.new("RaceTrackGeographicMapCellType", [jr.JStr("Start Line"), jr.JInt(7), jr.JInt(1), jr.JInt(0)]))
        jr.set_field(this, "DEFAULT_FINISH_LINE_ROAD_CELL_TYPE", jr.new("RaceTrackGeographicMapCellType", [jr.JStr("Finish Line"), jr.JInt(8), jr.JInt(1), jr.JInt(0)]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RaceTrackGeographicMapCellTypes",
        "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypes",
        "Object",
        [],
        False,
        [#("BOTTOM_LEFT_TURN_ROAD_CELL_TYPE", jr.JNull), #("BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE", jr.JNull), #("TOP_LEFT_TURN_ROAD_CELL_TYPE", jr.JNull), #("TOP_RIGHT_TURN_ROAD_CELL_TYPE", jr.JNull), #("HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE", jr.JNull), #("VERTICAL_STRAIGHT_ROAD_CELL_TYPE", jr.JNull), #("START_LINE_ROAD_CELL_TYPE", jr.JNull), #("DEFAULT_FINISH_LINE_ROAD_CELL_TYPE", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit11)],
        c1_jfields,
        c1_jclinit,
    )
}

