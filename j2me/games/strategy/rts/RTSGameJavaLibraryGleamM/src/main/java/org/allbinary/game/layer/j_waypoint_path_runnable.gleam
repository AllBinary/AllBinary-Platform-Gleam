// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class WaypointPathRunnable

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.try_catch(fn() {
            jr.call(jr.call(jr.get_inherited(this, "WaypointPathRunnable", "pathFindingLayer"), "getWaypointRunnableLogHelper_0", []), "start_1", [jr.get_inherited(this, "WaypointPathRunnable", "pathFindingLayer")])
            let l_waypoint_behavior = jr.call(jr.get_inherited(this, "WaypointPathRunnable", "pathFindingLayer"), "getWaypointBehavior_0", [])
            let l_geographic_map_cell_position = jr.call(jr.get_inherited(this, "WaypointPathRunnable", "pathFindingLayer"), "getCurrentGeographicMapCellPosition_0", [])
            case jr.truth(jr.eq(l_geographic_map_cell_position, jr.JNull)) {
                True -> {
                jr.throw(jr.new("Exception", [jr.JStr("Should never be running here")]))
                Nil
            }
                False -> Nil
            }
            jr.call(l_waypoint_behavior, "setWaypointPathsList_1", [jr.call(jr.call(jr.call(jr.get_inherited(this, "WaypointPathRunnable", "targetPathFindingLayer"), "getWaypointBehavior_0", []), "getWaypoint_0", []), "getPathsListRunnable_1", [l_geographic_map_cell_position])])
            jr.call(jr.call(jr.get_inherited(this, "WaypointPathRunnable", "pathFindingLayer"), "getWaypointRunnableLogHelper_0", []), "end_1", [jr.get_inherited(this, "WaypointPathRunnable", "pathFindingLayer")])
            jr.call_static("Thread", "sleep_1", [jr.add(jr.JLong(15), jr.mul(jr.get_inherited(this, "WaypointPathRunnable", "priorityP"), jr.JInt(2)))])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.get_field(l_common_strings, "RUN"), l_e])
            jr.call_inherited(this, "WaypointPathRunnable", "setRunning_1", [jr.JBool(False)])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m4__isdone(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(True)
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("WaypointPathRunnableBase", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "WaypointPathRunnable",
        "org.allbinary.game.layer.WaypointPathRunnable",
        "WaypointPathRunnableBase",
        [],
        False,
        [#("logUtil", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c1_m3__run), 
            jr.Method("isDone_0", [], False, c1_m4__isdone), 
            jr.Method("jinit_0", [], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

