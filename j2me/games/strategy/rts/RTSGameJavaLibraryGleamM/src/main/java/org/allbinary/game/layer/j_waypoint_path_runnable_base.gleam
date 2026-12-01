// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class WaypointPathRunnableBase

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "layerDistanceUtil", jr.call_static("LayerDistanceUtil", "getInstance_0", []))
    jr.set_field(this, "pathFindingLayer", jr.get_static("NullPathFindingLayer", "NULL_PATH_FINDING_LAYER"))
    jr.set_field(this, "targetPathFindingLayer", jr.get_static("NullPathFindingLayer", "NULL_PATH_FINDING_LAYER"))
    jr.set_field(this, "priorityP", jr.as_i(jr.get_static("Integer", "MAX_VALUE")))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m6__isrunning(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "runningP")
}

fn c1_m7__setrunning(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_is_running] = jargs
        jr.set_field(this, "runningP", l_is_running)
    jr.JNull
}

fn c1_m8__setthread(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_thread] = jargs
    jr.JNull
}

fn c1_m9__settargetlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_waypoint_layer] = jargs
        jr.set_field(this, "targetPathFindingLayer", l_waypoint_layer)
        jr.call(this, "setPriority_0", [])
    jr.JNull
}

fn c1_m10__setpriority(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_path_finding_layer = jr.get_field(this, "pathFindingLayer")
        let l_target_layer = jr.get_field(this, "targetPathFindingLayer")
        case jr.truth(jr.ne(l_target_layer, jr.JNull)) {
            True -> {
            let l_distance = jr.as_i(jr.call(jr.get_field(this, "layerDistanceUtil"), "getDistance_2", [l_target_layer, l_path_finding_layer]))
            let l_distance_category = jr.as_i(jr.div(l_distance, jr.JInt(70)))
            jr.set_field(this, "priorityP", jr.as_i(l_distance_category))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m11__gettargetlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "targetPathFindingLayer")
}

fn c1_m12__setunitlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_unit_layer] = jargs
        jr.set_field(this, "pathFindingLayer", l_unit_layer)
    jr.JNull
}

fn c1_m13__getpriority(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "priorityP"))
}

fn c1_m14__isdone(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(True)
}

fn c1_m15__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m16__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "WaypointPathRunnableBase",
        "org.allbinary.game.layer.WaypointPathRunnableBase",
        "Object",
        ["RunnableInterface", "PriorityRunnable"],
        False,
        [#("layerDistanceUtil", jr.JNull), #("pathFindingLayer", jr.JNull), #("targetPathFindingLayer", jr.JNull), #("priorityP", jr.JInt(0)), #("runningP", jr.JBool(False))],
        [],
        [
            jr.Method("isRunning_0", [], False, c1_m6__isrunning), 
            jr.Method("setRunning_1", ["boolean"], False, c1_m7__setrunning), 
            jr.Method("setThread_1", ["Thread"], False, c1_m8__setthread), 
            jr.Method("setTargetLayer_1", ["PathFindingLayerInterface"], False, c1_m9__settargetlayer), 
            jr.Method("setPriority_0", [], False, c1_m10__setpriority), 
            jr.Method("getTargetLayer_0", [], False, c1_m11__gettargetlayer), 
            jr.Method("setUnitLayer_1", ["PathFindingLayerInterface"], False, c1_m12__setunitlayer), 
            jr.Method("getPriority_0", [], False, c1_m13__getpriority), 
            jr.Method("isDone_0", [], False, c1_m14__isdone), 
            jr.Method("run_0", [], False, c1_m15__run), 
            jr.Method("reset_0", [], False, c1_m16__reset), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

