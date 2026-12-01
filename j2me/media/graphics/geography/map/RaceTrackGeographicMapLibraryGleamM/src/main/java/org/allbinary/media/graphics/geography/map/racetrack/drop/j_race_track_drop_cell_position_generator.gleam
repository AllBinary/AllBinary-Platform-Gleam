// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack.drop
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RaceTrackDropCellPositionGenerator

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "list", jr.new("BasicArrayListD", []))
    jr.set_field(this, "STRAIGHTAWAY", jr.as_i(jr.JInt(4)))
    jr.set_field(this, "raceTrackGeographicMap", jr.get_static("NullRaceTrackGeographicMap", "NULL_RACE_TRACK_GEOGRAPHIC_MAP"))
    jr.set_field(this, "raceTrackGeographicMapCellTypeFactory", jr.call_static("GeographicMapCellTypeFactory", "getInstance_0", []))
    jr.set_field(this, "basicArrayListUtil", jr.call_static("BasicArrayListUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m7__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "list"), "clear_0", [])
    jr.JNull
}

fn c1_m8__isdropallowedat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
    jr.method(fn() {
            let l_race_track_geographic_map_cell_type = jr.call(jr.get_field(this, "raceTrackGeographicMap"), "getCellTypeAt_1", [l_geographic_map_cell_position])
            let l_race_track_geographic_map_cell_type_factory = jr.get_field(this, "raceTrackGeographicMapCellTypeFactory")
            case jr.truth(case jr.truth(jr.eq(l_race_track_geographic_map_cell_type, jr.get_field(l_race_track_geographic_map_cell_type_factory, "HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE"))) { True -> jr.JBool(True) False -> jr.eq(l_race_track_geographic_map_cell_type, jr.get_field(l_race_track_geographic_map_cell_type_factory, "VERTICAL_STRAIGHT_ROAD_CELL_TYPE")) }) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m9__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager, l_geographic_map_interface] = jargs
        jr.call(this, "init_0", [])
        let l_base_race_track_geographic_map = l_geographic_map_interface
        jr.set_field(this, "raceTrackGeographicMap", l_base_race_track_geographic_map)
        jr.set_field(this, "raceTrackGeographicMapCellTypeFactory", jr.call(l_base_race_track_geographic_map, "getGeographicMapCellTypeFactory_0", []))
        let l_road_geographic_map_cell_history = jr.call_static("RaceTrackRoadsGeographicMapCellHistoryFactory", "getInstance_0", [])
        let l_tracked_list = jr.call(l_road_geographic_map_cell_history, "getTracked_0", [])
        let l_geographic_map_cell_position = jr.cell(jr.JNull)
        let l_last_index = jr.as_i(jr.sub(jr.call(l_tracked_list, "size_0", []), jr.JInt(1)))
        let l_total = jr.cell(jr.as_i(jr.JInt(0)))
        let l_ahead = jr.cell(jr.as_i(jr.JInt(0)))
        {
            let l_index = jr.cell(jr.as_i(l_last_index))
            jr.for_loop("", fn() { jr.gt(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            jr.set(l_geographic_map_cell_position, jr.call(l_tracked_list, "get_1", [jr.get(l_index)]))
            jr.set(l_total, jr.as_i(jr.JInt(0)))
            jr.set(l_ahead, jr.as_i(jr.get(l_index)))
            jr.while_loop("", fn() { jr.call(this, "isDropAllowedAt_1", [jr.call(l_tracked_list, "get_1", [jr.get(l_ahead)])]) }, fn() {
                jr.incr(fn() { jr.get(l_total) }, fn(jv) { jr.set(l_total, jv) }, 1, True)
                case jr.truth(jr.gt(jr.get(l_total), jr.get_field(this, "STRAIGHTAWAY"))) {
                    True -> {
                    jr.call(jr.get_field(this, "list"), "add_1", [jr.get(l_geographic_map_cell_position)])
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                jr.incr(fn() { jr.get(l_ahead) }, fn(jv) { jr.set(l_ahead, jv) }, 1, True)
                case jr.truth(jr.gt(jr.get(l_ahead), l_last_index)) {
                    True -> {
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
            Nil
        })
            Nil
        }
        let l_size = jr.as_i(jr.call(jr.get_field(this, "list"), "size_0", []))
        {
            let l_index = jr.cell(jr.as_i(jr.sub(l_size, jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            jr.call(this, "drop_2", [l_all_binary_game_layer_manager, jr.get(l_index)])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m11__processtick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_layer_manager] = jargs
        case jr.truth(jr.call(jr.get_field(this, "timeDelayHelper"), "isTime_1", [jr.get_field(jr.call_static("GameTickTimeDelayHelperFactory", "getInstance_0", []), "startTime")])) {
            True -> {
            let l_index = jr.as_i(jr.call(jr.get_field(this, "basicArrayListUtil"), "getRandomIndex_1", [jr.get_field(this, "list")]))
            jr.call(this, "drop_2", [l_all_binary_layer_manager, l_index])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m12__drop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_layer_manager, l_index] = jargs
    let l_index = jr.as_i(l_index)
        jr.throw(jr.new("Exception", [jr.get_field(jr.call_static("CommonStrings", "getInstance_0", []), "NOT_IMPLEMENTED")]))
    jr.JNull
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BaseDropCellPositionGenerator", this, [])
    c1_jfields(this)
        jr.set_field(this, "timeDelayHelper", jr.new("TimeDelayHelper", [jr.JInt(10000)]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RaceTrackDropCellPositionGenerator",
        "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackDropCellPositionGenerator",
        "BaseDropCellPositionGenerator",
        [],
        False,
        [#("list", jr.JNull), #("timeDelayHelper", jr.JNull), #("STRAIGHTAWAY", jr.JInt(0)), #("raceTrackGeographicMap", jr.JNull), #("raceTrackGeographicMapCellTypeFactory", jr.JNull), #("basicArrayListUtil", jr.JNull)],
        [],
        [
            jr.Method("init_0", [], False, c1_m7__init), 
            jr.Method("isDropAllowedAt_1", ["GeographicMapCellPosition"], False, c1_m8__isdropallowedat), 
            jr.Method("update_2", ["AllBinaryGameLayerManager", "BasicGeographicMap"], False, c1_m9__update), 
            jr.Method("processTick_1", ["AllBinaryLayerManager"], False, c1_m11__processtick), 
            jr.Method("drop_2", ["AllBinaryLayerManager", "int"], False, c1_m12__drop), 
            jr.Method("jinit_0", [], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

