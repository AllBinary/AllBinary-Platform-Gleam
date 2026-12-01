// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class CloseLoopRaceTrackGeographicMapCellTypeFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("CloseLoopRaceTrackGeographicMapCellTypeFactory", "instanceC", jr.new("CloseLoopRaceTrackGeographicMapCellTypeFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("CloseLoopRaceTrackGeographicMapCellTypeFactory", "instanceC")
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("RaceTrackGeographicMapCellTypeFactory", this, [])
    c1_jfields(this)
        jr.set_inherited(this, "CloseLoopRaceTrackGeographicMapCellTypeFactory", "EMPTY_CELL_TYPE", jr.get_field(jr.call_static("EmptyRaceRaceTrackGeographicMapCellTypeFactory", "getInstance_0", []), "EMPTY_CELL_TYPE"))
        jr.set_inherited(this, "CloseLoopRaceTrackGeographicMapCellTypeFactory", "EASY_CELL_TYPE", jr.get_inherited(this, "CloseLoopRaceTrackGeographicMapCellTypeFactory", "EMPTY_CELL_TYPE"))
        jr.set_inherited(this, "CloseLoopRaceTrackGeographicMapCellTypeFactory", "FINISH_LINE_ROAD_CELL_TYPE", jr.get_inherited(this, "CloseLoopRaceTrackGeographicMapCellTypeFactory", "START_LINE_ROAD_CELL_TYPE"))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "CloseLoopRaceTrackGeographicMapCellTypeFactory",
        "org.allbinary.media.graphics.geography.map.racetrack.CloseLoopRaceTrackGeographicMapCellTypeFactory",
        "RaceTrackGeographicMapCellTypeFactory",
        [],
        False,
        [],
        [#("instanceC", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

