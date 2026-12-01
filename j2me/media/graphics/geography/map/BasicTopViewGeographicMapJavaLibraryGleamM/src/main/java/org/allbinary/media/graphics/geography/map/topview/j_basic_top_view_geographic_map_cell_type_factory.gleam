// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.topview
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BasicTopViewGeographicMapCellTypeFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m10__getstarttype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.sub(jr.get_field(this, "maxTileId"), jr.JInt(1)))
}

fn c1_m11__getendtype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.sub(jr.get_field(this, "maxTileId"), jr.JInt(2)))
}

fn c1_m12__getemptytype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.aget(jr.call(jr.get_field(this, "FLOOR_CELL_TYPE"), "getTypes_0", []), jr.JInt(0)))
}

fn c1_m13__ispath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell_type] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "FLOOR_CELL_TYPE"), "isType_1", [l_cell_type])) {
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

fn c1_m14__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("key: WALL/BLOCK_CELL_TYPE: ")]), "append_1", [jr.call(jr.get_field(this, "BLOCK_CELL_TYPE"), "toString_0", [])]), "append_1", [jr.JStr("key: FLOOR_CELL_TYPE: ")]), "append_1", [jr.call(jr.get_field(this, "FLOOR_CELL_TYPE"), "toString_0", [])]), "append_1", [jr.JStr("key: OTHER_CELL_TYPE: ")]), "append_1", [jr.call(jr.get_field(this, "OTHER_CELL_TYPE"), "toString_0", [])]), "append_1", [jr.JStr("key: OFF_MAP_CELL_TYPE: ")]), "append_1", [jr.call(jr.get_field(this, "OFF_MAP_CELL_TYPE"), "toString_0", [])]), "append_1", [jr.JStr("key: DOOR_CELL_TYPE: ")]), "append_1", [jr.call(jr.get_field(this, "DOOR_CELL_TYPE"), "toString_0", [])]), "append_1", [jr.JStr("key: STAIRS_DOWN_CELL_TYPE: ")]), "append_1", [jr.call(jr.get_field(this, "STAIRS_DOWN_CELL_TYPE"), "toString_0", [])]), "append_1", [jr.JStr("key: STAIRS_UP_CELL_TYPE: ")]), "append_1", [jr.call(jr.get_field(this, "STAIRS_UP_CELL_TYPE"), "toString_0", [])]), "toString_0", [])
}

fn c1_jinit9(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tile_type_to_tile_ids_map, l_max_tile_id] = jargs
    let l_max_tile_id = jr.as_i(l_max_tile_id)
    jr.super_init("GeographicMapCellTypeFactory", this, [])
    c1_jfields(this)
        let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
        jr.call(jr.get_inherited(this, "BasicTopViewGeographicMapCellTypeFactory", "logUtil"), "putF_3", [jr.get_field(l_common_strings, "START"), this, jr.get_field(l_common_strings, "CONSTRUCTOR")])
        jr.set_field(this, "maxTileId", jr.as_i(l_max_tile_id))
        let l_basic_top_view_geographic_map_strings = jr.call_static("BasicTopViewGeographicMapStrings", "getInstance_0", [])
        let l_geographic_map_cell_type_factory = jr.call_static("GeographicMapCellTypeFactory", "getInstance_0", [])
        let l_geographic_map_cell_type_array = jr.call(l_geographic_map_cell_type_factory, "getGeographicMapCellTypeArray_0", [])
        let l_type = jr.cell(jr.as_i(jr.JInt(0)))
        case jr.truth(jr.eq(jr.aget(l_geographic_map_cell_type_array, jr.get(l_type)), jr.JNull)) {
            True -> {
            jr.new("RaceTrackGeographicMapCellType", [jr.get_field(jr.call_static("CommonStrings", "getInstance_0", []), "UNKNOWN"), jr.get(l_type), jr.JInt(999), jr.JInt(0)])
            Nil
        }
            False -> {
            Nil
        }
        }
        let l__b_l_o_c_k___c_e_l_l___t_y_p_e = jr.cell(jr.call_static("BasicTopViewGeographicMapCellType", "createType_3", [jr.get_field(l_basic_top_view_geographic_map_strings, "DEFAULT"), jr.JInt(1), jr.JInt(1)]))
        let l__o_f_f___m_a_p___c_e_l_l___t_y_p_e = jr.cell(jr.get(l__b_l_o_c_k___c_e_l_l___t_y_p_e))
        let l__f_l_o_o_r___c_e_l_l___t_y_p_e = jr.cell(jr.get(l__b_l_o_c_k___c_e_l_l___t_y_p_e))
        let l__d_o_o_r___c_e_l_l___t_y_p_e = jr.cell(jr.get(l__b_l_o_c_k___c_e_l_l___t_y_p_e))
        let l__s_t_a_i_r_s___u_p___c_e_l_l___t_y_p_e = jr.cell(jr.get(l__b_l_o_c_k___c_e_l_l___t_y_p_e))
        let l__s_t_a_i_r_s___d_o_w_n___c_e_l_l___t_y_p_e = jr.cell(jr.get(l__b_l_o_c_k___c_e_l_l___t_y_p_e))
        let l__o_t_h_e_r___c_e_l_l___t_y_p_e = jr.cell(jr.get(l__b_l_o_c_k___c_e_l_l___t_y_p_e))
        let l_key_array = jr.call(jr.call_static("HashtableUtil", "getInstance_0", []), "getKeysAsArray_1", [l_tile_type_to_tile_ids_map])
        let l_size = jr.as_i(jr.alen(l_key_array))
        let l_ids_with_type_list = jr.cell(jr.JNull)
        let l_key = jr.cell(jr.JNull)
        let l_basic_platorm_geographic_map_cell_type = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_key, jr.aget(l_key_array, jr.get(l_index)))
            jr.set(l_ids_with_type_list, jr.call(l_tile_type_to_tile_ids_map, "get_1", [jr.get(l_key)]))
            case jr.truth(jr.call(jr.get(l_key), "equals_1", [jr.get_field(l_basic_top_view_geographic_map_strings, "WALL")])) {
                True -> {
                jr.set(l_basic_platorm_geographic_map_cell_type, jr.new("BasicTopViewGeographicMapCellType", [jr.get_field(l_basic_top_view_geographic_map_strings, "WALL"), jr.get(l_ids_with_type_list), jr.JInt(1000)]))
                jr.set(l__b_l_o_c_k___c_e_l_l___t_y_p_e, jr.get(l_basic_platorm_geographic_map_cell_type))
                Nil
            }
                False -> case jr.truth(jr.call(jr.get(l_key), "equals_1", [jr.get_field(l_basic_top_view_geographic_map_strings, "OFF_MAP")])) {
                True -> {
                jr.set(l_basic_platorm_geographic_map_cell_type, jr.new("BasicTopViewGeographicMapCellType", [jr.get_field(l_basic_top_view_geographic_map_strings, "OFF_MAP"), jr.get(l_ids_with_type_list), jr.JInt(1001)]))
                jr.set(l__o_f_f___m_a_p___c_e_l_l___t_y_p_e, jr.get(l_basic_platorm_geographic_map_cell_type))
                Nil
            }
                False -> case jr.truth(jr.call(jr.get(l_key), "equals_1", [jr.get_field(l_basic_top_view_geographic_map_strings, "FLOOR")])) {
                True -> {
                jr.set(l_basic_platorm_geographic_map_cell_type, jr.new("BasicTopViewGeographicMapCellType", [jr.get_field(l_basic_top_view_geographic_map_strings, "FLOOR"), jr.get(l_ids_with_type_list), jr.JInt(1)]))
                jr.set(l__f_l_o_o_r___c_e_l_l___t_y_p_e, jr.get(l_basic_platorm_geographic_map_cell_type))
                Nil
            }
                False -> case jr.truth(jr.call(jr.get(l_key), "equals_1", [jr.get_field(l_basic_top_view_geographic_map_strings, "DOOR")])) {
                True -> {
                jr.set(l_basic_platorm_geographic_map_cell_type, jr.new("BasicTopViewGeographicMapCellType", [jr.get_field(l_basic_top_view_geographic_map_strings, "DOOR"), jr.get(l_ids_with_type_list), jr.JInt(1)]))
                jr.set(l__d_o_o_r___c_e_l_l___t_y_p_e, jr.get(l_basic_platorm_geographic_map_cell_type))
                Nil
            }
                False -> case jr.truth(jr.call(jr.get(l_key), "equals_1", [jr.get_field(l_basic_top_view_geographic_map_strings, "STAIRS_UP")])) {
                True -> {
                jr.set(l_basic_platorm_geographic_map_cell_type, jr.new("BasicTopViewGeographicMapCellType", [jr.get_field(l_basic_top_view_geographic_map_strings, "STAIRS_UP"), jr.get(l_ids_with_type_list), jr.JInt(1)]))
                jr.set(l__s_t_a_i_r_s___u_p___c_e_l_l___t_y_p_e, jr.get(l_basic_platorm_geographic_map_cell_type))
                Nil
            }
                False -> case jr.truth(jr.call(jr.get(l_key), "equals_1", [jr.get_field(l_basic_top_view_geographic_map_strings, "STAIRS_DOWN")])) {
                True -> {
                jr.set(l_basic_platorm_geographic_map_cell_type, jr.new("BasicTopViewGeographicMapCellType", [jr.get_field(l_basic_top_view_geographic_map_strings, "STAIRS_DOWN"), jr.get(l_ids_with_type_list), jr.JInt(1)]))
                jr.set(l__s_t_a_i_r_s___d_o_w_n___c_e_l_l___t_y_p_e, jr.get(l_basic_platorm_geographic_map_cell_type))
                Nil
            }
                False -> case jr.truth(jr.call(jr.get(l_key), "equals_1", [jr.get_field(l_basic_top_view_geographic_map_strings, "OTHER")])) {
                True -> {
                jr.set(l_basic_platorm_geographic_map_cell_type, jr.new("BasicTopViewGeographicMapCellType", [jr.get_field(l_basic_top_view_geographic_map_strings, "OTHER"), jr.get(l_ids_with_type_list), jr.JInt(1)]))
                jr.set(l__o_t_h_e_r___c_e_l_l___t_y_p_e, jr.get(l_basic_platorm_geographic_map_cell_type))
                Nil
            }
                False -> Nil
            }
            }
            }
            }
            }
            }
            }
            Nil
        })
            Nil
        }
        jr.set_field(this, "BLOCK_CELL_TYPE", jr.get(l__b_l_o_c_k___c_e_l_l___t_y_p_e))
        jr.set_field(this, "OFF_MAP_CELL_TYPE", jr.get(l__o_f_f___m_a_p___c_e_l_l___t_y_p_e))
        jr.set_field(this, "FLOOR_CELL_TYPE", jr.get(l__f_l_o_o_r___c_e_l_l___t_y_p_e))
        jr.set_field(this, "DOOR_CELL_TYPE", jr.get(l__d_o_o_r___c_e_l_l___t_y_p_e))
        jr.set_field(this, "STAIRS_UP_CELL_TYPE", jr.get(l__s_t_a_i_r_s___u_p___c_e_l_l___t_y_p_e))
        jr.set_field(this, "STAIRS_DOWN_CELL_TYPE", jr.get(l__s_t_a_i_r_s___d_o_w_n___c_e_l_l___t_y_p_e))
        jr.set_field(this, "OTHER_CELL_TYPE", jr.get(l__o_t_h_e_r___c_e_l_l___t_y_p_e))
        jr.set(l_type, jr.as_i(jr.sub(jr.get_field(this, "maxTileId"), jr.JInt(1))))
        case jr.truth(jr.eq(jr.aget(l_geographic_map_cell_type_array, jr.get(l_type)), jr.JNull)) {
            True -> {
            jr.new("RaceTrackGeographicMapCellType", [jr.get_field(l_common_strings, "START"), jr.get(l_type), jr.JInt(1), jr.JInt(0)])
            Nil
        }
            False -> {
            Nil
        }
        }
        jr.set(l_type, jr.as_i(jr.sub(jr.get_field(this, "maxTileId"), jr.JInt(2))))
        case jr.truth(jr.eq(jr.aget(l_geographic_map_cell_type_array, jr.get(l_type)), jr.JNull)) {
            True -> {
            jr.new("RaceTrackGeographicMapCellType", [jr.get_field(l_common_strings, "START"), jr.get(l_type), jr.JInt(1), jr.JInt(0)])
            Nil
        }
            False -> {
            Nil
        }
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BasicTopViewGeographicMapCellTypeFactory",
        "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellTypeFactory",
        "GeographicMapCellTypeFactory",
        [],
        False,
        [#("BLOCK_CELL_TYPE", jr.JNull), #("OFF_MAP_CELL_TYPE", jr.JNull), #("FLOOR_CELL_TYPE", jr.JNull), #("DOOR_CELL_TYPE", jr.JNull), #("STAIRS_UP_CELL_TYPE", jr.JNull), #("STAIRS_DOWN_CELL_TYPE", jr.JNull), #("OTHER_CELL_TYPE", jr.JNull), #("maxTileId", jr.JInt(0))],
        [],
        [
            jr.Method("getStartType_0", [], False, c1_m10__getstarttype), 
            jr.Method("getEndType_0", [], False, c1_m11__getendtype), 
            jr.Method("getEmptyType_0", [], False, c1_m12__getemptytype), 
            jr.Method("isPath_1", ["GeographicMapCellType"], False, c1_m13__ispath), 
            jr.Method("toString_0", [], False, c1_m14__tostring), 
            jr.Method("jinit_2", ["ABHashtable", "int"], False, c1_jinit9)],
        c1_jfields,
        c1_jclinit,
    )
}

