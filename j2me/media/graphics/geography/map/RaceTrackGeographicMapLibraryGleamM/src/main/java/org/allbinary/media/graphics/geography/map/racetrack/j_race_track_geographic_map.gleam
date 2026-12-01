// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RaceTrackGeographicMap

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__getcustommapgenerator(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "customMapGenerator")
}

fn c1_m4__isvalid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
    jr.method(fn() {
            let l_custom_map_array = jr.call(jr.get_field(this, "customMapGenerator"), "getCustomMapArray_0", [])
            case jr.truth(jr.ge(jr.call(l_geographic_map_cell_position, "getColumn_0", []), jr.alen(jr.aget(l_custom_map_array, jr.JInt(0))))) {
            True -> {
            let l_string_buffer = jr.new("StringMaker", [])
            jr.call(l_string_buffer, "append_1", [jr.JStr("Column: ")])
            jr.call(l_string_buffer, "appendint_1", [jr.to_i(jr.call(l_geographic_map_cell_position, "getColumn_0", []))])
            jr.call(l_string_buffer, "append_1", [jr.JStr(" not in: ")])
            jr.call(l_string_buffer, "appendint_1", [jr.alen(jr.aget(l_custom_map_array, jr.JInt(0)))])
            jr.call(jr.get_inherited(this, "RaceTrackGeographicMap", "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.get_field(jr.get_inherited(this, "RaceTrackGeographicMap", "commonStrings"), "IS_VALID")])
            case jr.truth(jr.eq(jr.call(l_geographic_map_cell_position, "getColumn_0", []), jr.alen(jr.aget(l_custom_map_array, jr.JInt(0))))) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> {
                jr.ret(jr.JBool(False))
                Nil
            }
            }
            Nil
        }
            False -> case jr.truth(jr.gt(jr.call(l_geographic_map_cell_position, "getRow_0", []), jr.alen(l_custom_map_array))) {
            True -> {
            let l_string_buffer = jr.new("StringMaker", [])
            jr.call(l_string_buffer, "append_1", [jr.JStr("Row: ")])
            jr.call(l_string_buffer, "appendint_1", [jr.to_i(jr.call(l_geographic_map_cell_position, "getRow_0", []))])
            jr.call(l_string_buffer, "append_1", [jr.JStr(" not in: ")])
            jr.call(l_string_buffer, "appendint_1", [jr.alen(l_custom_map_array)])
            jr.call(jr.get_inherited(this, "RaceTrackGeographicMap", "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.get_field(jr.get_inherited(this, "RaceTrackGeographicMap", "commonStrings"), "IS_VALID")])
            case jr.truth(jr.eq(jr.call(l_geographic_map_cell_position, "getRow_0", []), jr.alen(l_custom_map_array))) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> {
                jr.ret(jr.JBool(False))
                Nil
            }
            }
            Nil
        }
            False -> Nil
        }
        }
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_race_track_info, l_race_track_data, l_tiled_layer_factory_interface, l_geographic_map_cell_position_factory_interface, l_geographic_map_cell_position_base_factory, l_geographic_map_cell_type_factory, l_custom_map_generator_base_factory] = jargs
        jr.super_init("BaseRaceTrackGeographicMap", this, [l_race_track_info, l_race_track_data, jr.call(l_tiled_layer_factory_interface, "getInstance_2", [l_race_track_info, l_race_track_data]), jr.call(jr.new("BasicGeographicMapFactory", []), "getInstance_5", [l_race_track_info, l_race_track_data, l_tiled_layer_factory_interface, l_geographic_map_cell_position_factory_interface, l_geographic_map_cell_type_factory]), l_geographic_map_cell_position_factory_interface, l_geographic_map_cell_position_base_factory, l_geographic_map_cell_type_factory])
        c1_jfields(this)
        jr.set_field(this, "customMapGenerator", jr.call(l_custom_map_generator_base_factory, "create_1", [this]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RaceTrackGeographicMap",
        "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap",
        "BaseRaceTrackGeographicMap",
        [],
        False,
        [#("customMapGenerator", jr.JNull)],
        [],
        [
            jr.Method("getCustomMapGenerator_0", [], False, c1_m3__getcustommapgenerator), 
            jr.Method("isValid_1", ["GeographicMapCellPosition"], False, c1_m4__isvalid), 
            jr.Method("jinit_7", ["RaceTrackInfo", "RaceTrackData", "AllBinaryTiledLayerFactoryInterface", "GeographicMapCellPositionFactoryInterface", "GeographicMapCellPositionBaseFactory", "GeographicMapCellTypeFactory", "CustomMapGeneratorBaseFactory"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

