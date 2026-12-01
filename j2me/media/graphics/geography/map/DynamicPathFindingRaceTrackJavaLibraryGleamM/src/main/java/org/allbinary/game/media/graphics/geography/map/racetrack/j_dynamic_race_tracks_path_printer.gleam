// Generated Code Do Not Modify
// package org.allbinary.game.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class DynamicRaceTracksPathPrinter

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__printallpaths(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_race_track_geographic_map_interface_factory_interface, l_path_finding_info, l_size] = jargs
    let l_size = jr.as_i(l_size)
        jr.try_catch(fn() {
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                let l_geographic_map_interface = jr.call(l_race_track_geographic_map_interface_factory_interface, "getTrackInstance_1", [jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.get(l_index)])])
                let l_list = jr.call(jr.call_static("PathGenerator", "getInstance_0", []), "createList_4", [l_geographic_map_interface, jr.call_static("RaceTrackRoadsGeographicMapCellHistoryFactory", "getInstance_0", []), l_path_finding_info, jr.JInt(10)])
                jr.call(jr.get_static("System", "out"), "println_1", [jr.concat(jr.JStr("Track "), jr.get(l_index))])
                jr.call_inherited(this, "DynamicRaceTracksPathPrinter", "printPaths_1", [l_list])
                Nil
            })
                Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.get_field(l_common_strings, "PROCESS"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("RaceTracksPathPrinter", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "DynamicRaceTracksPathPrinter",
        "org.allbinary.game.media.graphics.geography.map.racetrack.DynamicRaceTracksPathPrinter",
        "RaceTracksPathPrinter",
        [],
        False,
        [#("logUtil", jr.JNull)],
        [],
        [
            jr.Method("printAllPaths_3", ["RaceTrackGeographicMapInterfaceFactoryInterface", "PathFindingInfo", "int"], False, c1_m2__printallpaths), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

