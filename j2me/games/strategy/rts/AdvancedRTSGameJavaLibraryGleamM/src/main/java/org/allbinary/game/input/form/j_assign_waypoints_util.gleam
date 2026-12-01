// Generated Code Do Not Modify
// package org.allbinary.game.input.form
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class AssignWaypointsUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "WAYPOINT_EVENT", jr.new("RTSLayerEvent", [jr.get_static("NullPathFindingLayer", "NULL_PATH_FINDING_LAYER")]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("AssignWaypointsUtil", "instance", jr.new("AssignWaypointsUtil", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("AssignWaypointsUtil", "instance")
}

fn c1_m5__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_unit_layer, l_owner_advanced_r_t_s_game_layer] = jargs
        jr.try_catch(fn() {
            let l_list = jr.call(jr.call(l_owner_advanced_r_t_s_game_layer, "getWaypointBehavior_0", []), "getOwnedWaypointList_0", [])
            let l_unit_waypoint_behavior = jr.call(l_unit_layer, "getWaypointBehavior_0", [])
            {
                let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_list, "size_0", []), jr.JInt(1))))
                jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
                let l_owned_waypoint_layer = jr.call(l_list, "get_1", [jr.get(l_index)])
                jr.call(jr.get_field(this, "WAYPOINT_EVENT"), "setRtsLayer_1", [l_owned_waypoint_layer])
                jr.call(l_unit_waypoint_behavior, "onWaypointEvent_1", [jr.get_field(this, "WAYPOINT_EVENT")])
                Nil
            })
                Nil
            }
            let l_waypoint_layer = jr.call(jr.call_static("PrimaryWaypointHelper", "getInstance_0", []), "getWaypointLayer_0", [])
            case jr.truth(jr.ne(l_waypoint_layer, jr.get_static("NullPathFindingLayer", "NULL_PATH_FINDING_LAYER"))) {
                True -> {
                jr.call(jr.get_field(this, "WAYPOINT_EVENT"), "setRtsLayer_1", [l_waypoint_layer])
                jr.call(l_unit_waypoint_behavior, "onWaypointEvent_1", [jr.get_field(this, "WAYPOINT_EVENT")])
                Nil
            }
                False -> Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.JStr("set"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "AssignWaypointsUtil",
        "org.allbinary.game.input.form.AssignWaypointsUtil",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("WAYPOINT_EVENT", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("set_2", ["UnitLayer", "AdvancedRTSGameLayer"], False, c1_m5__set), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

