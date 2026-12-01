// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeographicMapCellPathHistoryInfo

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "previousGeographicMapCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
    jr.set_field(this, "previousOnPathGeographicMapCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
    jr.set_field(this, "nextUnvisitedOnPathGeographicMapCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
    jr.set_field(this, "nextOnPathGeographicMapCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
    jr.set_field(this, "nextChosenOnPathGeographicMapCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m6__getpreviousgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "previousGeographicMapCellPosition")
}

fn c1_m7__setpreviousgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_previous_geographic_map_cell_position] = jargs
        jr.set_field(this, "previousGeographicMapCellPosition", l_previous_geographic_map_cell_position)
    jr.JNull
}

fn c1_m8__getpreviousonpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "previousOnPathGeographicMapCellPosition")
}

fn c1_m9__setpreviousonpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_previous_on_path_geographic_map_cell_position] = jargs
        jr.set_field(this, "previousOnPathGeographicMapCellPosition", l_previous_on_path_geographic_map_cell_position)
    jr.JNull
}

fn c1_m10__getnextunvisitedonpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "nextUnvisitedOnPathGeographicMapCellPosition")
}

fn c1_m11__setnextunvisitedonpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_next_unvisited_on_path_geographic_map_cell_position] = jargs
        jr.set_field(this, "nextUnvisitedOnPathGeographicMapCellPosition", l_next_unvisited_on_path_geographic_map_cell_position)
    jr.JNull
}

fn c1_m12__getnextonpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "nextOnPathGeographicMapCellPosition")
}

fn c1_m13__setnextonpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_next_on_path_geographic_map_cell_position] = jargs
        jr.set_field(this, "nextOnPathGeographicMapCellPosition", l_next_on_path_geographic_map_cell_position)
    jr.JNull
}

fn c1_m14__getnextchosenonpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "nextChosenOnPathGeographicMapCellPosition")
}

fn c1_m15__setnextchosenonpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_next_chosen_on_path_geographic_map_cell_position] = jargs
        jr.set_field(this, "nextChosenOnPathGeographicMapCellPosition", l_next_chosen_on_path_geographic_map_cell_position)
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeographicMapCellPathHistoryInfo",
        "org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo",
        "Object",
        [],
        False,
        [#("previousGeographicMapCellPosition", jr.JNull), #("previousOnPathGeographicMapCellPosition", jr.JNull), #("nextUnvisitedOnPathGeographicMapCellPosition", jr.JNull), #("nextOnPathGeographicMapCellPosition", jr.JNull), #("nextChosenOnPathGeographicMapCellPosition", jr.JNull)],
        [],
        [
            jr.Method("getPreviousGeographicMapCellPosition_0", [], False, c1_m6__getpreviousgeographicmapcellposition), 
            jr.Method("setPreviousGeographicMapCellPosition_1", ["GeographicMapCellPosition"], False, c1_m7__setpreviousgeographicmapcellposition), 
            jr.Method("getPreviousOnPathGeographicMapCellPosition_0", [], False, c1_m8__getpreviousonpathgeographicmapcellposition), 
            jr.Method("setPreviousOnPathGeographicMapCellPosition_1", ["GeographicMapCellPosition"], False, c1_m9__setpreviousonpathgeographicmapcellposition), 
            jr.Method("getNextUnvisitedOnPathGeographicMapCellPosition_0", [], False, c1_m10__getnextunvisitedonpathgeographicmapcellposition), 
            jr.Method("setNextUnvisitedOnPathGeographicMapCellPosition_1", ["GeographicMapCellPosition"], False, c1_m11__setnextunvisitedonpathgeographicmapcellposition), 
            jr.Method("getNextOnPathGeographicMapCellPosition_0", [], False, c1_m12__getnextonpathgeographicmapcellposition), 
            jr.Method("setNextOnPathGeographicMapCellPosition_1", ["GeographicMapCellPosition"], False, c1_m13__setnextonpathgeographicmapcellposition), 
            jr.Method("getNextChosenOnPathGeographicMapCellPosition_0", [], False, c1_m14__getnextchosenonpathgeographicmapcellposition), 
            jr.Method("setNextChosenOnPathGeographicMapCellPosition_1", ["GeographicMapCellPosition"], False, c1_m15__setnextchosenonpathgeographicmapcellposition), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

