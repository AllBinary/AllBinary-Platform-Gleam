// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack.drop
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RaceTrackAdjacentDropCellPositionGenerator

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "layerCoveringCellPositionsUtil", jr.call_static("LayerCoveringCellPositionsUtil", "getInstance_0", []))
    jr.set_field(this, "groupCommonFactory", jr.call_static("GroupCommonFactory", "getInstance_0", []))
    jr.set_field(this, "surroundingCellPositions", jr.new_array("L", 1, [jr.JInt(4)]))
    jr.set_field(this, "hashtable", jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", []))
    jr.set_field(this, "geographicMapDirectionUtil", jr.call_static("GeographicMapDirectionUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("RaceTrackAdjacentDropCellPositionGenerator", "SINGLETON", jr.new("RaceTrackAdjacentDropCellPositionGenerator", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("RaceTrackAdjacentDropCellPositionGenerator", "SINGLETON")
}

fn c1_m7__getfirstnonroadadjacentcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_column, l_row] = jargs
    let l_column = jr.as_i(l_column)
    let l_row = jr.as_i(l_row)
        let l_non_road_geographic_map_cell_position = jr.cell(jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
        let l_geographic_map_cell_position_factory = jr.call(jr.get_inherited(this, "RaceTrackAdjacentDropCellPositionGenerator", "raceTrackGeographicMap"), "getGeographicMapCellPositionFactory_0", [])
        jr.aset(jr.get_field(this, "surroundingCellPositions"), jr.JInt(0), jr.call(l_geographic_map_cell_position_factory, "getAt_2", [l_column, jr.sub(l_row, jr.JInt(1))]))
        jr.aset(jr.get_field(this, "surroundingCellPositions"), jr.JInt(1), jr.call(l_geographic_map_cell_position_factory, "getAt_2", [l_column, jr.add(l_row, jr.JInt(1))]))
        jr.aset(jr.get_field(this, "surroundingCellPositions"), jr.JInt(2), jr.call(l_geographic_map_cell_position_factory, "getAt_2", [jr.sub(l_column, jr.JInt(1)), l_row]))
        jr.aset(jr.get_field(this, "surroundingCellPositions"), jr.JInt(3), jr.call(l_geographic_map_cell_position_factory, "getAt_2", [jr.add(l_column, jr.JInt(1)), l_row]))
        let l_base_race_track_geographic_map = jr.get_inherited(this, "RaceTrackAdjacentDropCellPositionGenerator", "raceTrackGeographicMap")
        let l_race_track_geographic_map_cell_type_factory = jr.call(l_base_race_track_geographic_map, "getGeographicMapCellTypeFactory_0", [])
        let l_geographic_map_cell_position = jr.cell(jr.JNull)
        let l_race_track_geographic_map_cell_type = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.alen(jr.get_field(this, "surroundingCellPositions"))))
            jr.for_loop("", fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.set(l_geographic_map_cell_position, jr.aget(jr.get_field(this, "surroundingCellPositions"), jr.get(l_index)))
            jr.set(l_race_track_geographic_map_cell_type, jr.call(jr.get_inherited(this, "RaceTrackAdjacentDropCellPositionGenerator", "raceTrackGeographicMap"), "getCellTypeAt_1", [jr.get(l_geographic_map_cell_position)]))
            case jr.truth(jr.not(jr.call(l_race_track_geographic_map_cell_type_factory, "isPath_1", [jr.get(l_race_track_geographic_map_cell_type)]))) {
                True -> {
                jr.set(l_non_road_geographic_map_cell_position, jr.get(l_geographic_map_cell_position))
                jr.brk("")
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.get(l_non_road_geographic_map_cell_position)
}

fn c1_m9__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager, l_geographic_map_interface] = jargs
        jr.call(jr.get_field(this, "hashtable"), "put_2", [jr.get_static("AllBinaryGameLayerManager", "ID"), l_all_binary_game_layer_manager])
        jr.call_super("RaceTrackDropCellPositionGenerator", this, "update_2", [l_all_binary_game_layer_manager, l_geographic_map_interface])
    jr.JNull
}

fn c1_m11__drop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_layer_manager, l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            let l_geographic_map_cell_position = jr.call(jr.get_inherited(this, "RaceTrackAdjacentDropCellPositionGenerator", "list"), "get_1", [l_index])
            let l_random_geographic_map_cell_position = jr.call(this, "getFirstNonRoadAdjacentCellPosition_2", [jr.call(l_geographic_map_cell_position, "getColumn_0", []), jr.call(l_geographic_map_cell_position, "getRow_0", [])])
            case jr.truth(jr.eq(l_random_geographic_map_cell_position, jr.JNull)) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_drop_cell_position_history = jr.call_static("DropCellPositionHistory", "getInstance_0", [])
            case jr.truth(jr.not(jr.call(l_drop_cell_position_history, "isCellPositionWithDrop_1", [l_geographic_map_cell_position]))) {
            True -> {
            let l_direction = jr.call(jr.get_field(this, "geographicMapDirectionUtil"), "getDirectionFromCellPositionToAdjacentCellPosition_2", [l_random_geographic_map_cell_position, l_geographic_map_cell_position])
            let l_object_can_be_null = jr.call(jr.get_field(this, "hashtable"), "get_1", [jr.get_field(jr.get_field(this, "groupCommonFactory"), "ID")])
            case jr.truth(jr.ne(l_object_can_be_null, jr.JNull)) {
                True -> {
                Nil
            }
                False -> {
                jr.call(jr.get_field(this, "hashtable"), "put_2", [jr.get_field(jr.get_field(this, "groupCommonFactory"), "ID"), jr.get_field(jr.call_static("BasicGroupFactory", "getInstance_0", []), "NONE_ARRAY")])
                Nil
            }
            }
            jr.call(jr.get_field(this, "hashtable"), "put_2", [jr.get_field(jr.call_static("DirectionFactory", "getInstance_0", []), "NAME"), l_direction])
            let l_point = jr.call(l_random_geographic_map_cell_position, "getPoint_0", [])
            let l_x = jr.as_i(jr.call(l_point, "getX_0", []))
            let l_y = jr.as_i(jr.call(l_point, "getY_0", []))
            let l_z = jr.as_i(jr.call(l_point, "getZ_0", []))
            let l_layer_interface = jr.call(jr.call(jr.call_static("RaceTrackAdjacentDropLayerFactory", "getInstance_0", []), "getRandomInstance_0", []), "getNextInstance_4", [jr.get_field(this, "hashtable"), l_x, l_y, l_z])
            let l_base_race_track_geographic_map = jr.get_inherited(this, "RaceTrackAdjacentDropCellPositionGenerator", "raceTrackGeographicMap")
            let l_list = jr.call(jr.get_field(this, "layerCoveringCellPositionsUtil"), "getAll_4", [l_base_race_track_geographic_map, l_random_geographic_map_cell_position, l_layer_interface, jr.new("BasicArrayListD", [])])
            case jr.truth(jr.call(l_drop_cell_position_history, "anyCellPositionWithDrop_1", [l_list])) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            let l_geographic_map_cell_type = jr.cell(jr.JNull)
            {
                let l_index2 = jr.cell(jr.as_i(jr.call(l_list, "size_0", [])))
                jr.for_loop("", fn() { jr.ge(jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
                jr.set(l_geographic_map_cell_type, jr.call(jr.get_inherited(this, "RaceTrackAdjacentDropCellPositionGenerator", "raceTrackGeographicMap"), "getCellTypeAt_1", [jr.call(l_list, "get_1", [jr.get(l_index2)])]))
                case jr.truth(jr.call(jr.get_inherited(this, "RaceTrackAdjacentDropCellPositionGenerator", "raceTrackGeographicMapCellTypeFactory"), "isPath_1", [jr.get(l_geographic_map_cell_type)])) {
                    True -> {
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            jr.call(l_drop_cell_position_history, "addAll_2", [l_list, l_layer_interface])
            jr.call(l_all_binary_layer_manager, "append_1", [l_layer_interface])
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("RaceTrackDropCellPositionGenerator", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RaceTrackAdjacentDropCellPositionGenerator",
        "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackAdjacentDropCellPositionGenerator",
        "RaceTrackDropCellPositionGenerator",
        [],
        False,
        [#("layerCoveringCellPositionsUtil", jr.JNull), #("groupCommonFactory", jr.JNull), #("surroundingCellPositions", jr.JNull), #("hashtable", jr.JNull), #("geographicMapDirectionUtil", jr.JNull)],
        [#("SINGLETON", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("getFirstNonRoadAdjacentCellPosition_2", ["int", "int"], False, c1_m7__getfirstnonroadadjacentcellposition), 
            jr.Method("update_2", ["AllBinaryGameLayerManager", "BasicGeographicMap"], False, c1_m9__update), 
            jr.Method("drop_2", ["AllBinaryLayerManager", "int"], False, c1_m11__drop), 
            jr.Method("jinit_0", [], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

