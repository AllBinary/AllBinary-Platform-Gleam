// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class AdvancedRTSLayerUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("AdvancedRTSLayerUtil", "instance", jr.new("AdvancedRTSLayerUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("AdvancedRTSLayerUtil", "instance")
}

fn c1_m3__createfakertslayerhashtable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_base_race_track_geographic_map] = jargs
        let l_hashtable = jr.call(jr.call_static("RTSLayerUtil", "getInstance_0", []), "createFakeRTSLayerHashtable_1", [l_base_race_track_geographic_map])
        jr.call(l_hashtable, "put_2", [jr.get_static("WorkWaypoint", "ID"), jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.JInt(50)])])
    l_hashtable
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "AdvancedRTSLayerUtil",
        "org.allbinary.game.layer.AdvancedRTSLayerUtil",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("createFakeRTSLayerHashtable_1", ["BaseRaceTrackGeographicMap"], False, c1_m3__createfakertslayerhashtable), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

