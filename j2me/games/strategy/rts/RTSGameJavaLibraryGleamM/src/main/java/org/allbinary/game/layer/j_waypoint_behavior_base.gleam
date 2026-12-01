// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class WaypointBehaviorBase

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "waypointOverridesAttacking", jr.JBool(True))
    jr.set_field(this, "waypoint", jr.get_static("WaypointBase", "NULL_WAYPOINT_BASE"))
    jr.set_field(this, "steeringVisitorList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__getname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.call_inherited(this, "WaypointBehaviorBase", "getClass_0", []), "getName_0", [])
}

fn c1_m6__isrunning(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(False)
}

fn c1_m7__processtick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_layer_manager] = jargs
    jr.JNull
}

fn c1_m8__getownedwaypointlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "ownedWaypointList")
}

fn c1_m9__getwaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "waypoint")
}

fn c1_m10__setwaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_waypoint] = jargs
        jr.set_field(this, "waypoint", l_waypoint)
    jr.JNull
}

fn c1_m11__getsteeringvisitorlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "steeringVisitorList")
}

fn c1_m12__getmovementlogicasstring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m13__iswaypointlistemptyoronlytargets(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m14__isinsensorrange(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_interface, l_target_distance] = jargs
    let l_target_distance = jr.as_i(l_target_distance)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m15__getcurrenttargetlayerinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m16__getcurrenttargetingstatestring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m17__istrackingwaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m18__getcurrentpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m19__getcurrentgeographicmapcellhistory(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m20__iswaypointoverridesattacking(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "waypointOverridesAttacking")
}

fn c1_m21__getnextunvisitedpathgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m22__needtomove(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m23__setwaypointpathslist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_waypoint_paths_list] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m24__getwaypointpathslist(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m25__settarget(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_interface] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m26__settargetwithdistance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_interface, l_another_target_distance] = jargs
    let l_another_target_distance = jr.as_i(l_another_target_distance)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m27__cleartarget(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m28__updatepathontargetmove(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_reason] = jargs
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "ownedWaypointList", jr.new("BasicArrayListS", [jr.JInt(1)]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "WaypointBehaviorBase",
        "org.allbinary.game.layer.WaypointBehaviorBase",
        "Object",
        ["TickableInterface"],
        False,
        [#("ownedWaypointList", jr.JNull), #("waypointOverridesAttacking", jr.JBool(False)), #("waypoint", jr.JNull), #("steeringVisitorList", jr.JNull)],
        [],
        [
            jr.Method("getName_0", [], False, c1_m5__getname), 
            jr.Method("isRunning_0", [], False, c1_m6__isrunning), 
            jr.Method("processTick_1", ["AllBinaryLayerManager"], False, c1_m7__processtick), 
            jr.Method("getOwnedWaypointList_0", [], False, c1_m8__getownedwaypointlist), 
            jr.Method("getWaypoint_0", [], False, c1_m9__getwaypoint), 
            jr.Method("setWaypoint_1", ["WaypointBase"], False, c1_m10__setwaypoint), 
            jr.Method("getSteeringVisitorList_0", [], False, c1_m11__getsteeringvisitorlist), 
            jr.Method("getMovementLogicAsString_0", [], False, c1_m12__getmovementlogicasstring), 
            jr.Method("isWaypointListEmptyOrOnlyTargets_0", [], False, c1_m13__iswaypointlistemptyoronlytargets), 
            jr.Method("isInSensorRange_2", ["CollidableDestroyableDamageableLayer", "int"], False, c1_m14__isinsensorrange), 
            jr.Method("getCurrentTargetLayerInterface_0", [], False, c1_m15__getcurrenttargetlayerinterface), 
            jr.Method("getCurrentTargetingStateString_0", [], False, c1_m16__getcurrenttargetingstatestring), 
            jr.Method("isTrackingWaypoint_0", [], False, c1_m17__istrackingwaypoint), 
            jr.Method("getCurrentPathGeographicMapCellPosition_0", [], False, c1_m18__getcurrentpathgeographicmapcellposition), 
            jr.Method("getCurrentGeographicMapCellHistory_0", [], False, c1_m19__getcurrentgeographicmapcellhistory), 
            jr.Method("isWaypointOverridesAttacking_0", [], False, c1_m20__iswaypointoverridesattacking), 
            jr.Method("getNextUnvisitedPathGeographicMapCellPosition_0", [], False, c1_m21__getnextunvisitedpathgeographicmapcellposition), 
            jr.Method("needToMove_0", [], False, c1_m22__needtomove), 
            jr.Method("setWaypointPathsList_1", ["BasicArrayList"], False, c1_m23__setwaypointpathslist), 
            jr.Method("getWaypointPathsList_0", [], False, c1_m24__getwaypointpathslist), 
            jr.Method("setTarget_1", ["PathFindingLayerInterface"], False, c1_m25__settarget), 
            jr.Method("setTargetWithDistance_2", ["PathFindingLayerInterface", "int"], False, c1_m26__settargetwithdistance), 
            jr.Method("clearTarget_0", [], False, c1_m27__cleartarget), 
            jr.Method("updatePathOnTargetMove_1", ["String"], False, c1_m28__updatepathontargetmove), 
            jr.Method("jinit_0", [], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

