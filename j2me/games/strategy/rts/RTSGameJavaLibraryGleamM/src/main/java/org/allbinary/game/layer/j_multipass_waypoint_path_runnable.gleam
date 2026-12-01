// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class(), c5_class()]
}

// class MultipassWaypointPathRunnable

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "basicArrayListUtil", jr.call_static("BasicArrayListUtil", "getInstance_0", []))
    jr.set_field(this, "multipassState", jr.new("MultipassState", []))
    jr.set_field(this, "done", jr.JBool(False))
    jr.set_field(this, "list", jr.call(jr.get_field(this, "basicArrayListUtil"), "getImmutableInstance_0", []))
    jr.set_field(this, "pathFindingInfo", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.set_field(this, "FIRST_RUNNABLE", jr.new_with("MultipassWaypointPathRunnable$FirstRunnable", this, [], [this]))
    jr.set_field(this, "SECOND_RUNNABLE", jr.new_with("MultipassWaypointPathRunnable$SecondRunnable", this, [], [this]))
    jr.set_field(this, "END_RUNNABLE", jr.new_with("MultipassWaypointPathRunnable$EndRunnable", this, [], [this]))
    jr.set_field(this, "ALREADY_ENDED_RUNNABLE", jr.new_with("MultipassWaypointPathRunnable$1", this, [], []))
    jr.set_field(this, "currentPassRunnable", jr.get_field(this, "FIRST_RUNNABLE"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m16__setrunning(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_is_running] = jargs
        jr.set_inherited(this, "MultipassWaypointPathRunnable", "runningP", l_is_running)
        case jr.truth(jr.get_inherited(this, "MultipassWaypointPathRunnable", "runningP")) {
            True -> {
            jr.call(this, "reset_0", [])
            jr.set_field(this, "done", jr.JBool(False))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m17__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_log_util = jr.call_static("LogUtil", "getInstance_0", [])
        jr.try_catch(fn() {
            jr.call(jr.get_field(this, "currentPassRunnable"), "run_0", [])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(l_log_util, "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.get_field(l_common_strings, "RUN"), l_e])
            jr.call(this, "setRunning_1", [jr.JBool(False)])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m18__reset2(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(jr.get_field(this, "multipassState"), "step", jr.JInt(0))
        jr.set_field(jr.get_field(this, "multipassState"), "iteration", jr.JInt(0))
        jr.set_field(jr.get_field(this, "multipassState"), "iteration2", jr.JInt(0))
        jr.set_field(this, "pathFindingInfo", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m19__finish(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "reset2_0", [])
        jr.set_field(this, "currentPassRunnable", jr.get_field(this, "ALREADY_ENDED_RUNNABLE"))
        jr.set_field(this, "done", jr.JBool(True))
    jr.JNull
}

fn c1_m20__isdone(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "done")
}

fn c1_m21__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "reset2_0", [])
        jr.set_field(this, "currentPassRunnable", jr.get_field(this, "FIRST_RUNNABLE"))
        jr.set_field(this, "done", jr.JBool(False))
    jr.JNull
}

fn c1_m22__processfirstrunnable(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.try_catch(fn() {
            jr.call(jr.call(jr.get_inherited(this, "MultipassWaypointPathRunnable", "pathFindingLayer"), "getWaypointRunnableLogHelper_0", []), "start_1", [jr.get_inherited(this, "MultipassWaypointPathRunnable", "pathFindingLayer")])
            jr.call(this, "reset2_0", [])
            let l_geographic_map_cell_position = jr.call(jr.get_inherited(this, "MultipassWaypointPathRunnable", "pathFindingLayer"), "getCurrentGeographicMapCellPosition_0", [])
            case jr.truth(jr.eq(l_geographic_map_cell_position, jr.JNull)) {
                True -> {
                jr.throw(jr.new("Exception", [jr.JStr("Should never be running here")]))
                Nil
            }
                False -> Nil
            }
            jr.set_field(this, "pathFindingInfo", jr.call(jr.call(jr.call(jr.get_inherited(this, "MultipassWaypointPathRunnable", "targetPathFindingLayer"), "getWaypointBehavior_0", []), "getWaypoint_0", []), "getPathFindingInfo_1", [l_geographic_map_cell_position]))
            let l_local_path_finding_info = jr.get_field(this, "pathFindingInfo")
            jr.set_field(this, "list", jr.call(jr.call(jr.call(jr.get_inherited(this, "MultipassWaypointPathRunnable", "targetPathFindingLayer"), "getWaypointBehavior_0", []), "getWaypoint_0", []), "getPathsList_3", [l_geographic_map_cell_position, l_local_path_finding_info, jr.get_field(this, "multipassState")]))
            case jr.truth(jr.ne(jr.get_field(this, "list"), jr.call(jr.get_field(this, "basicArrayListUtil"), "getImmutableInstance_0", []))) {
                True -> {
                jr.call(jr.get_field(this, "END_RUNNABLE"), "run_0", [])
                Nil
            }
                False -> {
                jr.set_field(this, "currentPassRunnable", jr.get_field(this, "SECOND_RUNNABLE"))
                Nil
            }
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.get_field(l_common_strings, "RUN"), l_e])
            jr.call(this, "setRunning_1", [jr.JBool(False)])
            jr.call(this, "finish_0", [])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m23__processsecondrunnable(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.try_catch(fn() {
            let l_geographic_map_cell_position = jr.call(jr.get_inherited(this, "MultipassWaypointPathRunnable", "pathFindingLayer"), "getCurrentGeographicMapCellPosition_0", [])
            let l_local_path_finding_info = jr.get_field(this, "pathFindingInfo")
            jr.set_field(this, "list", jr.call(jr.call(jr.call(jr.get_inherited(this, "MultipassWaypointPathRunnable", "targetPathFindingLayer"), "getWaypointBehavior_0", []), "getWaypoint_0", []), "getPathsList_3", [l_geographic_map_cell_position, l_local_path_finding_info, jr.get_field(this, "multipassState")]))
            case jr.truth(jr.ne(jr.get_field(this, "list"), jr.call(jr.get_field(this, "basicArrayListUtil"), "getImmutableInstance_0", []))) {
                True -> {
                jr.call(jr.get_field(this, "END_RUNNABLE"), "run_0", [])
                Nil
            }
                False -> Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.get_field(l_common_strings, "RUN"), l_e])
            jr.call(this, "setRunning_1", [jr.JBool(False)])
            jr.call(this, "finish_0", [])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m24__processendrunnable(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.try_catch(fn() {
            let l_waypoint_behavior = jr.call(jr.get_inherited(this, "MultipassWaypointPathRunnable", "pathFindingLayer"), "getWaypointBehavior_0", [])
            jr.call(l_waypoint_behavior, "setWaypointPathsList_1", [jr.get_field(this, "list")])
            jr.call(jr.call(jr.get_inherited(this, "MultipassWaypointPathRunnable", "pathFindingLayer"), "getWaypointRunnableLogHelper_0", []), "end_1", [jr.get_inherited(this, "MultipassWaypointPathRunnable", "pathFindingLayer")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.get_field(l_common_strings, "RUN"), l_e])
            jr.call(this, "setRunning_1", [jr.JBool(False)])
            Nil
        } })], fn() { Nil })
        jr.call(this, "finish_0", [])
    jr.JNull
}

fn c1_jinit15(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("WaypointPathRunnableBase", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "MultipassWaypointPathRunnable",
        "org.allbinary.game.layer.MultipassWaypointPathRunnable",
        "WaypointPathRunnableBase",
        [],
        False,
        [#("logUtil", jr.JNull), #("basicArrayListUtil", jr.JNull), #("multipassState", jr.JNull), #("done", jr.JBool(False)), #("list", jr.JNull), #("pathFindingInfo", jr.JNull), #("FIRST_RUNNABLE", jr.JNull), #("SECOND_RUNNABLE", jr.JNull), #("END_RUNNABLE", jr.JNull), #("ALREADY_ENDED_RUNNABLE", jr.JNull), #("currentPassRunnable", jr.JNull)],
        [],
        [
            jr.Method("setRunning_1", ["boolean"], False, c1_m16__setrunning), 
            jr.Method("run_0", [], False, c1_m17__run), 
            jr.Method("reset2_0", [], False, c1_m18__reset2), 
            jr.Method("finish_0", [], False, c1_m19__finish), 
            jr.Method("isDone_0", [], False, c1_m20__isdone), 
            jr.Method("reset_0", [], False, c1_m21__reset), 
            jr.Method("processFirstRunnable_0", [], False, c1_m22__processfirstrunnable), 
            jr.Method("processSecondRunnable_0", [], False, c1_m23__processsecondrunnable), 
            jr.Method("processEndRunnable_0", [], False, c1_m24__processendrunnable), 
            jr.Method("jinit_0", [], False, c1_jinit15)],
        c1_jfields,
        c1_jclinit,
    )
}

// class MultipassWaypointPathRunnable$FirstRunnable

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m3__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call(jr.get_field(this, "multipassWaypointPathRunnable"), "processFirstRunnable_0", [])
    jr.JNull
}

fn c2_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_multipass_waypoint_path_runnable] = jargs
    jr.super_init("ARunnable", this, [])
    c2_jfields(this)
            jr.set_field(this, "multipassWaypointPathRunnable", l_multipass_waypoint_path_runnable)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "MultipassWaypointPathRunnable$FirstRunnable",
        "org.allbinary.game.layer.MultipassWaypointPathRunnable$FirstRunnable",
        "ARunnable",
        [],
        False,
        [#("jouter", jr.JNull), #("multipassWaypointPathRunnable", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c2_m3__run), 
            jr.Method("jinit_1", ["MultipassWaypointPathRunnable"], False, c2_jinit2)],
        c2_jfields,
        c2_jclinit,
    )
}

// class MultipassWaypointPathRunnable$SecondRunnable

fn c3_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m3__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call(jr.get_field(this, "multipassWaypointPathRunnable"), "processSecondRunnable_0", [])
    jr.JNull
}

fn c3_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_multipass_waypoint_path_runnable] = jargs
    jr.super_init("ARunnable", this, [])
    c3_jfields(this)
            jr.set_field(this, "multipassWaypointPathRunnable", l_multipass_waypoint_path_runnable)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "MultipassWaypointPathRunnable$SecondRunnable",
        "org.allbinary.game.layer.MultipassWaypointPathRunnable$SecondRunnable",
        "ARunnable",
        [],
        False,
        [#("jouter", jr.JNull), #("multipassWaypointPathRunnable", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c3_m3__run), 
            jr.Method("jinit_1", ["MultipassWaypointPathRunnable"], False, c3_jinit2)],
        c3_jfields,
        c3_jclinit,
    )
}

// class MultipassWaypointPathRunnable$EndRunnable

fn c4_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_m3__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call(jr.get_field(this, "multipassWaypointPathRunnable"), "processEndRunnable_0", [])
    jr.JNull
}

fn c4_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_multipass_waypoint_path_runnable] = jargs
    jr.super_init("ARunnable", this, [])
    c4_jfields(this)
            jr.set_field(this, "multipassWaypointPathRunnable", l_multipass_waypoint_path_runnable)
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "MultipassWaypointPathRunnable$EndRunnable",
        "org.allbinary.game.layer.MultipassWaypointPathRunnable$EndRunnable",
        "ARunnable",
        [],
        False,
        [#("jouter", jr.JNull), #("multipassWaypointPathRunnable", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c4_m3__run), 
            jr.Method("jinit_1", ["MultipassWaypointPathRunnable"], False, c4_jinit2)],
        c4_jfields,
        c4_jclinit,
    )
}

// class MultipassWaypointPathRunnable$1

fn c5_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c5_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c5_m1__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c5_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("ARunnable", this, jargs)
    c5_jfields(this)
    this
}

fn c5_class() -> jr.Class {
    jr.Class(
        "MultipassWaypointPathRunnable$1",
        "org.allbinary.game.layer.MultipassWaypointPathRunnable$1",
        "ARunnable",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c5_m1__run), 
            jr.Method("jinit_0", [], False, c5_jinit)],
        c5_jfields,
        c5_jclinit,
    )
}

