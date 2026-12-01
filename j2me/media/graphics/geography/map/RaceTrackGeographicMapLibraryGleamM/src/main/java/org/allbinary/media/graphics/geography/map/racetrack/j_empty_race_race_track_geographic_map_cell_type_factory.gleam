// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class EmptyRaceRaceTrackGeographicMapCellTypeFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("EmptyRaceRaceTrackGeographicMapCellTypeFactory", "instanceC", jr.new("EmptyRaceRaceTrackGeographicMapCellTypeFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("EmptyRaceRaceTrackGeographicMapCellTypeFactory", "instanceC")
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("RaceTrackGeographicMapCellTypeFactory", this, [])
    c1_jfields(this)
        let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
        jr.set_inherited(this, "EmptyRaceRaceTrackGeographicMapCellTypeFactory", "EMPTY_CELL_TYPE", jr.new("RaceTrackGeographicMapCellType", [jr.get_field(l_common_strings, "EMPTY"), jr.JInt(0), jr.get_field(jr.call_static("PathFindingNodeCostInfoData", "getInstance_0", []), "MAX_NODE_COST"), jr.JInt(1)]))
        jr.set_inherited(this, "EmptyRaceRaceTrackGeographicMapCellTypeFactory", "EASY_CELL_TYPE", jr.new("RaceTrackGeographicMapCellType", [jr.JStr("Easy"), jr.JInt(19), jr.JInt(1), jr.JInt(0)]))
        jr.set_inherited(this, "EmptyRaceRaceTrackGeographicMapCellTypeFactory", "FINISH_LINE_ROAD_CELL_TYPE", jr.get_inherited(this, "EmptyRaceRaceTrackGeographicMapCellTypeFactory", "DEFAULT_FINISH_LINE_ROAD_CELL_TYPE"))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "EmptyRaceRaceTrackGeographicMapCellTypeFactory",
        "org.allbinary.media.graphics.geography.map.racetrack.EmptyRaceRaceTrackGeographicMapCellTypeFactory",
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

