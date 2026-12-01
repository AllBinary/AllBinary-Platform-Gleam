// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.platform
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BasicPlatormGeographicMapCellTypeFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "enumerationUtil", jr.call_static("EnumerationUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m7__getstarttype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.sub(jr.get_field(this, "maxTileId"), jr.JInt(1)))
}

fn c1_m8__getendtype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.sub(jr.get_field(this, "maxTileId"), jr.JInt(2)))
}

fn c1_m9__getemptytype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_m10__ispath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell_type] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(jr.call(l_cell_type, "getType_0", []), jr.JInt(0))) {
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

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tile_type_to_tile_ids_map, l_max_tile_id] = jargs
    let l_max_tile_id = jr.as_i(l_max_tile_id)
    jr.super_init("GeographicMapCellTypeFactory", this, [])
    c1_jfields(this)
        let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
        jr.call(jr.get_inherited(this, "BasicPlatormGeographicMapCellTypeFactory", "logUtil"), "putF_3", [jr.get_field(l_common_strings, "START"), this, jr.get_field(l_common_strings, "INIT")])
        jr.set_field(this, "maxTileId", jr.as_i(l_max_tile_id))
        jr.new("GeographicMapCellType", [jr.JInt(0), jr.JInt(0)])
        let l__b_l_o_c_k___c_e_l_l___t_y_p_e = jr.cell(jr.call_static("BasicPlatormGeographicMapCellType", "createType_1", [jr.JInt(1)]))
        let l__j_u_m_p___t_h_r_u___c_e_l_l___t_y_p_e = jr.cell(jr.get(l__b_l_o_c_k___c_e_l_l___t_y_p_e))
        let l__l_a_d_d_e_r___c_e_l_l___t_y_p_e = jr.cell(jr.get(l__b_l_o_c_k___c_e_l_l___t_y_p_e))
        let l__p_l_a_t_f_o_r_m = jr.JStr("Platform")
        let l__j_u_m_p___t_r_h_u = jr.JStr("JumpThru")
        let l__l_a_d_d_e_r = jr.JStr("Ladder")
        let l_enumeration = jr.call(l_tile_type_to_tile_ids_map, "keys_0", [])
        let l_ids_with_type_list = jr.cell(jr.JNull)
        let l_key = jr.cell(jr.JNull)
        let l_basic_platorm_geographic_map_cell_type = jr.cell(jr.JNull)
        jr.while_loop("", fn() { jr.call(jr.get_field(this, "enumerationUtil"), "hasMoreElements_1", [l_enumeration]) }, fn() {
            jr.set(l_key, jr.call(jr.get_field(this, "enumerationUtil"), "nextElement_1", [l_enumeration]))
            jr.call(jr.get_inherited(this, "BasicPlatormGeographicMapCellTypeFactory", "logUtil"), "putF_3", [jr.get(l_key), this, jr.get_field(l_common_strings, "INIT")])
            jr.set(l_ids_with_type_list, jr.call(l_tile_type_to_tile_ids_map, "get_1", [jr.get(l_key)]))
            jr.set(l_basic_platorm_geographic_map_cell_type, jr.new("BasicPlatormGeographicMapCellType", [jr.get(l_ids_with_type_list)]))
            case jr.truth(jr.call(jr.get(l_key), "equals_1", [l__p_l_a_t_f_o_r_m])) {
                True -> {
                jr.set(l__b_l_o_c_k___c_e_l_l___t_y_p_e, jr.get(l_basic_platorm_geographic_map_cell_type))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.call(jr.get(l_key), "equals_1", [l__j_u_m_p___t_r_h_u])) {
                True -> {
                jr.set(l__j_u_m_p___t_h_r_u___c_e_l_l___t_y_p_e, jr.get(l_basic_platorm_geographic_map_cell_type))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.call(jr.get(l_key), "equals_1", [l__l_a_d_d_e_r])) {
                True -> {
                jr.set(l__l_a_d_d_e_r___c_e_l_l___t_y_p_e, jr.get(l_basic_platorm_geographic_map_cell_type))
                Nil
            }
                False -> Nil
            }
            Nil
        })
        jr.set_field(this, "BLOCK_CELL_TYPE", jr.get(l__b_l_o_c_k___c_e_l_l___t_y_p_e))
        jr.set_field(this, "JUMP_THRU_CELL_TYPE", jr.get(l__j_u_m_p___t_h_r_u___c_e_l_l___t_y_p_e))
        jr.set_field(this, "LADDER_CELL_TYPE", jr.get(l__l_a_d_d_e_r___c_e_l_l___t_y_p_e))
        jr.new("GeographicMapCellType", [jr.sub(jr.get_field(this, "maxTileId"), jr.JInt(1)), jr.JInt(0)])
        jr.new("GeographicMapCellType", [jr.sub(jr.get_field(this, "maxTileId"), jr.JInt(2)), jr.JInt(0)])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BasicPlatormGeographicMapCellTypeFactory",
        "org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellTypeFactory",
        "GeographicMapCellTypeFactory",
        [],
        False,
        [#("enumerationUtil", jr.JNull), #("BLOCK_CELL_TYPE", jr.JNull), #("JUMP_THRU_CELL_TYPE", jr.JNull), #("LADDER_CELL_TYPE", jr.JNull), #("maxTileId", jr.JInt(0))],
        [],
        [
            jr.Method("getStartType_0", [], False, c1_m7__getstarttype), 
            jr.Method("getEndType_0", [], False, c1_m8__getendtype), 
            jr.Method("getEmptyType_0", [], False, c1_m9__getemptytype), 
            jr.Method("isPath_1", ["GeographicMapCellType"], False, c1_m10__ispath), 
            jr.Method("jinit_2", ["ABHashtable", "int"], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

