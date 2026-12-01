// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class CustomMapGenerator

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "dropCellPositionHistory", jr.call_static("DropCellPositionHistory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__copymapintocustommap(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_map_array = jr.call(jr.call(jr.get_field(this, "raceTrackGeographicMap"), "getRaceTrackData_0", []), "getMapArray_0", [])
        let l_start_index2 = jr.as_i(jr.sub(jr.alen(jr.aget(l_map_array, jr.JInt(0))), jr.JInt(1)))
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.alen(l_map_array), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            {
                let l_index2 = jr.cell(jr.as_i(l_start_index2))
                jr.for_loop("", fn() { jr.ge(jr.get(l_index2), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, -1, True) Nil }, fn() {
                jr.aset(jr.aget(jr.get_field(this, "customMapArray"), jr.get(l_index)), jr.get(l_index2), jr.call(this, "getCustomType_3", [jr.get(l_index2), jr.get(l_index), jr.aget(jr.aget(l_map_array, jr.get(l_index)), jr.get(l_index2))]))
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m7__getcustomtype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_column, l_row, l_current_type] = jargs
    let l_column = jr.as_i(l_column)
    let l_row = jr.as_i(l_row)
    let l_current_type = jr.as_i(l_current_type)
    jr.method(fn() {
            let l_empty_type = jr.as_i(jr.call(jr.get_field(this, "geographicMapCellTypeFactory"), "getEmptyType_0", []))
            let l_geographic_map_cell_position_factory = jr.call(jr.get_field(this, "raceTrackGeographicMap"), "getGeographicMapCellPositionFactory_0", [])
            let l_cell_position = jr.call(l_geographic_map_cell_position_factory, "getAt_2", [l_column, l_row])
            case jr.truth(jr.call(jr.get_field(this, "dropCellPositionHistory"), "isCellPositionWithDrop_1", [l_cell_position])) {
            True -> {
            let l_layer = jr.call(jr.get_field(this, "dropCellPositionHistory"), "getLayerInterface_1", [l_cell_position])
            case jr.truth(jr.eq(l_layer, jr.get_static("AllBinaryLayer", "NULL_ALLBINARY_LAYER"))) {
                True -> {
                jr.ret(jr.as_i(l_empty_type))
                Nil
            }
                False -> Nil
            }
            let l_rts_layer = l_layer
            case jr.truth(jr.not(jr.eq(jr.call(l_rts_layer, "getType_0", []), jr.call_static("WaypointLayer", "getStaticType_0", [])))) {
                True -> {
                jr.ret(jr.as_i(l_empty_type))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_i(l_current_type))
        jr.JNull
    })
}

fn c1_m8__getcustommaparray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "customMapArray")
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_race_track_geographic_map] = jargs
    jr.super_init("CustomMapGeneratorBase", this, [])
    c1_jfields(this)
        jr.set_field(this, "raceTrackGeographicMap", l_race_track_geographic_map)
        jr.set_field(this, "geographicMapCellTypeFactory", jr.call(jr.get_field(this, "raceTrackGeographicMap"), "getGeographicMapCellTypeFactory_0", []))
        let l_map_array = jr.call(jr.call(l_race_track_geographic_map, "getRaceTrackData_0", []), "getMapArray_0", [])
        let l_size2 = jr.as_i(jr.alen(jr.aget(l_map_array, jr.JInt(0))))
        jr.set_field(this, "customMapArray", jr.new_array("I", 2, [jr.alen(l_map_array), l_size2]))
        case jr.truth(case jr.truth(jr.ne(jr.alen(l_map_array), jr.alen(jr.get_field(this, "customMapArray")))) { True -> jr.JBool(True) False -> jr.ne(jr.alen(jr.aget(l_map_array, jr.JInt(0))), jr.alen(jr.aget(jr.get_field(this, "customMapArray"), jr.JInt(0)))) }) {
            True -> {
            jr.throw(jr.new("Exception", [jr.JStr("Array Incorrect")]))
            Nil
        }
            False -> Nil
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "CustomMapGenerator",
        "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator",
        "CustomMapGeneratorBase",
        [],
        False,
        [#("customMapArray", jr.JNull), #("raceTrackGeographicMap", jr.JNull), #("geographicMapCellTypeFactory", jr.JNull), #("dropCellPositionHistory", jr.JNull)],
        [],
        [
            jr.Method("copyMapIntoCustomMap_0", [], False, c1_m5__copymapintocustommap), 
            jr.Method("getCustomType_3", ["int", "int", "int"], False, c1_m7__getcustomtype), 
            jr.Method("getCustomMapArray_0", [], False, c1_m8__getcustommaparray), 
            jr.Method("jinit_1", ["RaceTrackGeographicMap"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

