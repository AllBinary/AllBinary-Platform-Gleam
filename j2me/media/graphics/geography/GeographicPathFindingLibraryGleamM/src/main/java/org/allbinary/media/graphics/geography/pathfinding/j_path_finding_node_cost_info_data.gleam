// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PathFindingNodeCostInfoData

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "MAX_TOTAL_COST", jr.as_i(jr.get_static("Integer", "MAX_VALUE")))
    jr.set_field(this, "MAX_NODE_COST", jr.as_i(jr.div(jr.get_static("Integer", "MAX_VALUE"), jr.JInt(10000))))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("PathFindingNodeCostInfoData", "instance", jr.new("PathFindingNodeCostInfoData", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("PathFindingNodeCostInfoData", "instance")
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PathFindingNodeCostInfoData",
        "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoData",
        "Object",
        [],
        False,
        [#("MAX_TOTAL_COST", jr.JInt(0)), #("MAX_NODE_COST", jr.JInt(0))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

