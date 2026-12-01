// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RTSGameStrings

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "DRAG_TO_SPOT", jr.JStr("Please Drag"))
    jr.set_field(this, "NOT_YOURS", jr.JStr("Not Yours"))
    jr.set_field(this, "NEW_UNIT", jr.JStr("New Unit"))
    jr.set_field(this, "NEW_WAYPOINT", jr.JStr("New Waypoint"))
    jr.set_field(this, "BUILDING", jr.JStr("Building"))
    jr.set_field(this, "UPGRADE", jr.JStr("Upgrading"))
    jr.set_field(this, "DOWNGRADE", jr.JStr("Downgrading"))
    jr.set_field(this, "NO_MONEY", jr.JStr("Not Enough Money"))
    jr.set_field(this, "SPOT_TAKEN", jr.JStr("Spot Taken"))
    jr.set_field(this, "BUILDING_COLLISION", jr.JStr("Building Collision"))
    jr.set_field(this, "STRUCTURE_TO_CLOSE", jr.JStr("Building To Close"))
    jr.set_field(this, "MAP_EDGE", jr.JStr("Map Edge"))
    jr.set_field(this, "ROAD_COLLISION", jr.JStr("Road Collision"))
    jr.set_field(this, "SELECT_BUILD_SPOT", jr.JStr("Select Build Spot"))
    jr.set_field(this, "BUILD_ON_PATH", jr.JStr("Not On Path"))
    jr.set_field(this, "DRAGGABLE", jr.JStr("Draggable"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("RTSGameStrings", "instance", jr.new("RTSGameStrings", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("RTSGameStrings", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RTSGameStrings",
        "org.allbinary.game.layer.RTSGameStrings",
        "Object",
        [],
        False,
        [#("DRAG_TO_SPOT", jr.JNull), #("NOT_YOURS", jr.JNull), #("NEW_UNIT", jr.JNull), #("NEW_WAYPOINT", jr.JNull), #("BUILDING", jr.JNull), #("UPGRADE", jr.JNull), #("DOWNGRADE", jr.JNull), #("NO_MONEY", jr.JNull), #("SPOT_TAKEN", jr.JNull), #("BUILDING_COLLISION", jr.JNull), #("STRUCTURE_TO_CLOSE", jr.JNull), #("MAP_EDGE", jr.JNull), #("ROAD_COLLISION", jr.JNull), #("SELECT_BUILD_SPOT", jr.JNull), #("BUILD_ON_PATH", jr.JNull), #("DRAGGABLE", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

