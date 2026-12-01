// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class WaypointBase

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "connectedWaypointList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "allBinaryGameLayerManagerP", jr.call_static("AllBinaryGameLayerManager", "getNullInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("WaypointBase", "NULL_WAYPOINT_BASE", jr.new("WaypointBase", [jr.call_static("NoSound", "getInstance_0", [])]))
    jr.JNull
}

fn c1_m6__getsound(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "sound")
}

fn c1_m7__setallbinarygamelayermanager(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager] = jargs
        jr.set_field(this, "allBinaryGameLayerManagerP", l_all_binary_game_layer_manager)
    jr.JNull
}

fn c1_m8__getconnectedwaypointlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "connectedWaypointList")
}

fn c1_m9__onevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object] = jargs
        jr.call_static("ForcedLogUtil", "log_2", [jr.get_field(jr.call_static("EventStrings", "getInstance_0", []), "PERFORMANCE_MESSAGE"), this])
    jr.JNull
}

fn c1_m10__getpathfindinginfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m11__getpathslist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position, l_path_finding_info, l_multipass_state] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m12__getpathslistrunnable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m13__getpathslistfromcacheonly(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m14__visit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_unit_layer] = jargs
    jr.JNull
}

fn c1_m15__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m16__gettype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_sound] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "sound", l_sound)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "WaypointBase",
        "org.allbinary.game.layer.waypoint.WaypointBase",
        "Object",
        ["EventListenerInterface"],
        False,
        [#("connectedWaypointList", jr.JNull), #("sound", jr.JNull), #("allBinaryGameLayerManagerP", jr.JNull)],
        [#("NULL_WAYPOINT_BASE", jr.JNull)],
        [
            jr.Method("getSound_0", [], False, c1_m6__getsound), 
            jr.Method("setAllBinaryGameLayerManager_1", ["AllBinaryGameLayerManager"], False, c1_m7__setallbinarygamelayermanager), 
            jr.Method("getConnectedWaypointList_0", [], False, c1_m8__getconnectedwaypointlist), 
            jr.Method("onEvent_1", ["AllBinaryEventObject"], False, c1_m9__onevent), 
            jr.Method("getPathFindingInfo_1", ["GeographicMapCellPosition"], False, c1_m10__getpathfindinginfo), 
            jr.Method("getPathsList_3", ["GeographicMapCellPosition", "PathFindingInfo", "MultipassState"], False, c1_m11__getpathslist), 
            jr.Method("getPathsListRunnable_1", ["GeographicMapCellPosition"], False, c1_m12__getpathslistrunnable), 
            jr.Method("getPathsListFromCacheOnly_1", ["GeographicMapCellPosition"], False, c1_m13__getpathslistfromcacheonly), 
            jr.Method("visit_1", ["PathFindingLayerInterface"], False, c1_m14__visit), 
            jr.Method("reset_0", [], False, c1_m15__reset), 
            jr.Method("getType_0", [], False, c1_m16__gettype), 
            jr.Method("jinit_1", ["Sound"], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

