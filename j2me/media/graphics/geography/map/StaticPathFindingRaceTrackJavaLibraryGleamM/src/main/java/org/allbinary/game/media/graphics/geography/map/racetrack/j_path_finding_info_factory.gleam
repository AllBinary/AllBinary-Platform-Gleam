// Generated Code Do Not Modify
// package org.allbinary.game.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PathFindingInfoFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("PathFindingInfoFactory", "instance", jr.new("PathFindingInfoFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("PathFindingInfoFactory", "instance")
}

fn c1_m4__getinstancepathfindinginfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_graph_array] = jargs
        let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
        jr.call_static("PreLogUtil", "put_3", [jr.get_field(l_common_strings, "START"), this, jr.get_field(l_common_strings, "GET_INSTANCE")])
        let l_path_finding_info = jr.new("PathFindingInfo", [jr.new("PathFindingNodeCostInfoFactoryBase", []), jr.new("BasicArrayListS", [jr.JInt(1)]), jr.new("BasicArrayListS", [jr.JInt(1)])])
        jr.call(jr.call_static("RaceTrackRoadsGeographicMapCellHistoryFactory", "getInstance_0", []), "init_0", [])
        jr.call_inherited(this, "PathFindingInfoFactory", "init_3", [l_geographic_map_interface, l_path_finding_info, l_graph_array])
    l_path_finding_info
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BasePathFindingInfoFactory", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PathFindingInfoFactory",
        "org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory",
        "BasePathFindingInfoFactory",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("getInstancePathFindingInfo_2", ["BasicGeographicMap", "intArrArr"], False, c1_m4__getinstancepathfindinginfo), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

