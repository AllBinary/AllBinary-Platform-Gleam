// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PathFindingInfo

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "pathFinder", jr.get_static("GeographicPathFinderBase", "NULL_GEOGRAPHIC_PATH_FINDER_BASE"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("PathFindingInfo", "NULL_PATH_FINDING_INFO", jr.new("PathFindingInfo", [jr.get_static("PathFindingNodeCostInfoFactoryBase", "NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE"), jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getImmutableInstance_0", []), jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getImmutableInstance_0", [])]))
    jr.JNull
}

fn c1_m7__getstartpathfindingnodelist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "startPathFindingNodeList")
}

fn c1_m8__getendpathfindingnodelist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "endPathFindingNodeList")
}

fn c1_m9__getpathfinder(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "pathFinder")
}

fn c1_m10__addstartpathfindingnode(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start_path_finding_node] = jargs
        jr.call(jr.get_field(this, "startPathFindingNodeList"), "add_1", [l_start_path_finding_node])
    jr.JNull
}

fn c1_m11__addendpathfindingnode(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_end_path_finding_node] = jargs
        jr.call(jr.get_field(this, "endPathFindingNodeList"), "add_1", [l_end_path_finding_node])
    jr.JNull
}

fn c1_m12__setpathfinder(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finder] = jargs
        jr.set_field(this, "pathFinder", l_path_finder)
    jr.JNull
}

fn c1_m13__getpathfindingnodecostinfofactoryinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "pathFindingNodeCostInfoFactoryInterface")
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_node_cost_info_factory_interface, l_start_path_finding_node_list, l_end_path_finding_node_list] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "pathFindingNodeCostInfoFactoryInterface", l_path_finding_node_cost_info_factory_interface)
        jr.set_field(this, "startPathFindingNodeList", l_start_path_finding_node_list)
        jr.set_field(this, "endPathFindingNodeList", l_end_path_finding_node_list)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PathFindingInfo",
        "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo",
        "Object",
        ["PathFindingInfoInterface"],
        False,
        [#("pathFinder", jr.JNull), #("startPathFindingNodeList", jr.JNull), #("endPathFindingNodeList", jr.JNull), #("pathFindingNodeCostInfoFactoryInterface", jr.JNull)],
        [#("NULL_PATH_FINDING_INFO", jr.JNull)],
        [
            jr.Method("getStartPathFindingNodeList_0", [], False, c1_m7__getstartpathfindingnodelist), 
            jr.Method("getEndPathFindingNodeList_0", [], False, c1_m8__getendpathfindingnodelist), 
            jr.Method("getPathFinder_0", [], False, c1_m9__getpathfinder), 
            jr.Method("addStartPathFindingNode_1", ["PathFindingNode"], False, c1_m10__addstartpathfindingnode), 
            jr.Method("addEndPathFindingNode_1", ["PathFindingNode"], False, c1_m11__addendpathfindingnode), 
            jr.Method("setPathFinder_1", ["GeographicPathFinderBase"], False, c1_m12__setpathfinder), 
            jr.Method("getPathFindingNodeCostInfoFactoryInterface_0", [], False, c1_m13__getpathfindingnodecostinfofactoryinterface), 
            jr.Method("jinit_3", ["PathFindingNodeCostInfoFactoryBase", "BasicArrayList", "BasicArrayList"], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

