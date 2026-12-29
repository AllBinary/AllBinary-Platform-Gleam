// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RTSLayerSelectedLogHelper

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonSeps", jr.call_static("CommonSeps", "getInstance_0", []))
    jr.set_field(this, "positionStrings", jr.call_static("PositionStrings", "getInstance_0", []))
    jr.set_field(this, "TRACKTO_TURNTO", jr.JStr("trackTo:turnTo"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("RTSLayerSelectedLogHelper", "instanceC", jr.new("RTSLayerSelectedLogHelper", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("RTSLayerSelectedLogHelper", "instanceC")
}

fn c1_m7__setclosestgeographicmapcellhistory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_paths_list] = jargs
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.call_static("CommonLabels", "getInstance_0", []), "START")])
        jr.call(l_string_buffer, "appendint_1", [jr.call(l_paths_list, "size_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" -> ")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.call_static("StringUtil", "getInstance_0", []), "toString_1", [l_paths_list])])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selected: setClosestGeographicMapCellHistory")])
    jr.JNull
}

fn c1_m8__trackto(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_next_unvisited_path_geographic_map_cell_position, l_dx, l_dy, l_reason] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
        jr.call(l_string_buffer, "append_1", [jr.call(jr.call_static("StringUtil", "getInstance_0", []), "toString_1", [l_next_unvisited_path_geographic_map_cell_position])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "positionStrings"), "DX_LABEL")])
        jr.call(l_string_buffer, "appendint_1", [l_dx])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "positionStrings"), "DY_LABEL")])
        jr.call(l_string_buffer, "appendint_1", [l_dy])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
        jr.call(l_string_buffer, "append_1", [l_reason])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("selected: trackTo")])
    jr.JNull
}

fn c1_m9__turnto(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_dx, l_dy, l_angle_info, l_angle, l_movement_angle, l_evading, l_target_angle] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
    let l_angle = jr.as_i(l_angle)
    let l_target_angle = jr.as_i(l_target_angle)
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" steering - ")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "positionStrings"), "DX_LABEL")])
        jr.call(l_string_buffer, "appendint_1", [l_dx])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "positionStrings"), "DY_LABEL")])
        jr.call(l_string_buffer, "appendint_1", [l_dy])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" angle: ")])
        jr.call(l_string_buffer, "appendint_1", [l_angle])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" movementAngle: ")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(l_movement_angle, "name")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "FORWARD_SLASH")])
        jr.call(l_string_buffer, "appendshort_1", [jr.to_s(jr.call(l_movement_angle, "getValue_0", []))])
        case jr.truth(jr.ne(l_angle_info, jr.JNull)) {
            True -> {
            let l_angle_increment = jr.as_s(jr.call(jr.call(l_angle_info, "getAngleIncrementInfo_0", []), "getAngleIncrement_0", []))
            jr.call(l_string_buffer, "append_1", [jr.JStr(" angleIncrement: ")])
            jr.call(l_string_buffer, "appendshort_1", [l_angle_increment])
            Nil
        }
            False -> Nil
        }
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Evading: ")])
        jr.call(l_string_buffer, "appendboolean_1", [l_evading])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.get_field(this, "TRACKTO_TURNTO")])
    jr.JNull
}

fn c1_m10__donemoving(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" steering - done moving 0,0")]), "toString_0", []), this, jr.get_field(this, "TRACKTO_TURNTO")])
    jr.JNull
}

fn c1_m11__closeenough(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" steering - close enough")]), "toString_0", []), this, jr.get_field(this, "TRACKTO_TURNTO")])
    jr.JNull
}

fn c1_m12__movingleft(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" steering - allow movingLeft")]), "toString_0", []), this, jr.get_field(this, "TRACKTO_TURNTO")])
    jr.JNull
}

fn c1_m13__movingright(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" steering - allow movingRight")]), "toString_0", []), this, jr.get_field(this, "TRACKTO_TURNTO")])
    jr.JNull
}

fn c1_m14__movingup(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" steering - allow movingUp")]), "toString_0", []), this, jr.get_field(this, "TRACKTO_TURNTO")])
    jr.JNull
}

fn c1_m15__movingdown(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" steering - allow movingDown")]), "toString_0", []), this, jr.get_field(this, "TRACKTO_TURNTO")])
    jr.JNull
}

fn c1_m16__currentmoveended(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" steering - correct angle, but movement not needed for current deltas so reseting movement angle")]), "toString_0", []), this, jr.get_field(this, "TRACKTO_TURNTO")])
    jr.JNull
}

fn c1_m17__evade(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" steering - evade")]), "toString_0", []), this, jr.get_field(this, "TRACKTO_TURNTO")])
    jr.JNull
}

fn c1_m18__rotateleft(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" steering - rotating left")]), "toString_0", []), this, jr.get_field(this, "TRACKTO_TURNTO")])
    jr.JNull
}

fn c1_m19__rotateright(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" steering - rotating right")]), "toString_0", []), this, jr.get_field(this, "TRACKTO_TURNTO")])
    jr.JNull
}

fn c1_m20__handle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_movement_angle] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" steering - movementAngle: ")]), "append_1", [jr.get_field(l_movement_angle, "name")]), "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "FORWARD_SLASH")]), "appendshort_1", [jr.to_s(jr.call(l_movement_angle, "getValue_0", []))]), "toString_0", []), this, jr.get_field(this, "TRACKTO_TURNTO")])
    jr.JNull
}

fn c1_m21__norotation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.JStr(" steering - Do not rotate")]), "toString_0", []), this, jr.get_field(this, "TRACKTO_TURNTO")])
    jr.JNull
}

fn c1_m22__notonpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_geographic_map_cell_history, l_current_geographic_map_cell_position, l_path_list] = jargs
        let l_string_util = jr.call_static("StringUtil", "getInstance_0", [])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_associated_advanced_r_t_s_game_layer, "getName_0", [])]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "SPACE")]), "appendint_1", [jr.to_i(jr.call(l_geographic_map_cell_history, "getTotalVisited_0", []))]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "SPACE")]), "append_1", [jr.call(l_string_util, "toString_1", [l_current_geographic_map_cell_position])]), "append_1", [jr.JStr(" - trying to move but not on path: ")]), "append_1", [jr.call(l_string_util, "toString_1", [l_path_list])]), "toString_0", []), this, jr.JStr("turnTo")])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("RTSLayerLogHelper", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RTSLayerSelectedLogHelper",
        "org.allbinary.game.layer.RTSLayerSelectedLogHelper",
        "RTSLayerLogHelper",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonSeps", jr.JNull), #("positionStrings", jr.JNull), #("TRACKTO_TURNTO", jr.JNull)],
        [#("instanceC", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("setClosestGeographicMapCellHistory_2", ["PathFindingLayerInterface", "BasicArrayList"], False, c1_m7__setclosestgeographicmapcellhistory), 
            jr.Method("trackTo_5", ["PathFindingLayerInterface", "GeographicMapCellPosition", "int", "int", "String"], False, c1_m8__trackto), 
            jr.Method("turnTo_8", ["PathFindingLayerInterface", "int", "int", "AngleInfo", "int", "NamedAngle", "boolean", "int"], False, c1_m9__turnto), 
            jr.Method("doneMoving_1", ["PathFindingLayerInterface"], False, c1_m10__donemoving), 
            jr.Method("closeEnough_1", ["PathFindingLayerInterface"], False, c1_m11__closeenough), 
            jr.Method("movingLeft_1", ["PathFindingLayerInterface"], False, c1_m12__movingleft), 
            jr.Method("movingRight_1", ["PathFindingLayerInterface"], False, c1_m13__movingright), 
            jr.Method("movingUp_1", ["PathFindingLayerInterface"], False, c1_m14__movingup), 
            jr.Method("movingDown_1", ["PathFindingLayerInterface"], False, c1_m15__movingdown), 
            jr.Method("currentMoveEnded_1", ["PathFindingLayerInterface"], False, c1_m16__currentmoveended), 
            jr.Method("evade_1", ["PathFindingLayerInterface"], False, c1_m17__evade), 
            jr.Method("rotateLeft_1", ["PathFindingLayerInterface"], False, c1_m18__rotateleft), 
            jr.Method("rotateRight_1", ["PathFindingLayerInterface"], False, c1_m19__rotateright), 
            jr.Method("handle_2", ["PathFindingLayerInterface", "NamedAngle"], False, c1_m20__handle), 
            jr.Method("noRotation_1", ["PathFindingLayerInterface"], False, c1_m21__norotation), 
            jr.Method("notOnPath_4", ["PathFindingLayerInterface", "GeographicMapCellHistory", "GeographicMapCellPosition", "BasicArrayList"], False, c1_m22__notonpath), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

