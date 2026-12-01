// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RTSLayerLogHelper

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("RTSLayerLogHelper", "instance", jr.new("RTSLayerLogHelper", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("RTSLayerLogHelper", "instance")
}

fn c1_m3__setclosestgeographicmapcellhistory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_paths_list] = jargs
    jr.JNull
}

fn c1_m4__trackto(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_next_unvisited_path_geographic_map_cell_position, l_dx, l_dy, l_reason] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
    jr.JNull
}

fn c1_m5__turnto(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_dx, l_dy, l_angle_info, l_angle, l_movement_angle, l_evading, l_target_angle] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
    let l_angle = jr.as_i(l_angle)
    let l_target_angle = jr.as_i(l_target_angle)
    jr.JNull
}

fn c1_m6__donemoving(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m7__closeenough(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m8__movingleft(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m9__movingright(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m10__movingup(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m11__movingdown(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m12__currentmoveended(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m13__evade(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m14__rotateleft(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m15__rotateright(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m16__handle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_movement_angle] = jargs
    jr.JNull
}

fn c1_m17__norotation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer] = jargs
    jr.JNull
}

fn c1_m18__notonpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_advanced_r_t_s_game_layer, l_geographic_map_cell_history, l_current_geographic_map_cell_position, l_path_list] = jargs
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RTSLayerLogHelper",
        "org.allbinary.game.layer.RTSLayerLogHelper",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("setClosestGeographicMapCellHistory_2", ["PathFindingLayerInterface", "BasicArrayList"], False, c1_m3__setclosestgeographicmapcellhistory), 
            jr.Method("trackTo_5", ["PathFindingLayerInterface", "GeographicMapCellPosition", "int", "int", "String"], False, c1_m4__trackto), 
            jr.Method("turnTo_8", ["PathFindingLayerInterface", "int", "int", "AngleInfo", "int", "NamedAngle", "boolean", "int"], False, c1_m5__turnto), 
            jr.Method("doneMoving_1", ["PathFindingLayerInterface"], False, c1_m6__donemoving), 
            jr.Method("closeEnough_1", ["PathFindingLayerInterface"], False, c1_m7__closeenough), 
            jr.Method("movingLeft_1", ["PathFindingLayerInterface"], False, c1_m8__movingleft), 
            jr.Method("movingRight_1", ["PathFindingLayerInterface"], False, c1_m9__movingright), 
            jr.Method("movingUp_1", ["PathFindingLayerInterface"], False, c1_m10__movingup), 
            jr.Method("movingDown_1", ["PathFindingLayerInterface"], False, c1_m11__movingdown), 
            jr.Method("currentMoveEnded_1", ["PathFindingLayerInterface"], False, c1_m12__currentmoveended), 
            jr.Method("evade_1", ["PathFindingLayerInterface"], False, c1_m13__evade), 
            jr.Method("rotateLeft_1", ["PathFindingLayerInterface"], False, c1_m14__rotateleft), 
            jr.Method("rotateRight_1", ["PathFindingLayerInterface"], False, c1_m15__rotateright), 
            jr.Method("handle_2", ["PathFindingLayerInterface", "NamedAngle"], False, c1_m16__handle), 
            jr.Method("noRotation_1", ["PathFindingLayerInterface"], False, c1_m17__norotation), 
            jr.Method("notOnPath_4", ["PathFindingLayerInterface", "GeographicMapCellHistory", "GeographicMapCellPosition", "BasicArrayList"], False, c1_m18__notonpath), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

