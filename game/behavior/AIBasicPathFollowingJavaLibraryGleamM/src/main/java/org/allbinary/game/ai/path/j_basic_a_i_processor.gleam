// Generated Code Do Not Modify
// package org.allbinary.game.ai.path
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BasicAIProcessor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "geographicMapDirectionUtil", jr.call_static("GeographicMapDirectionUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m7__setnewpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_history, l_chosen_path_list] = jargs
        jr.call(this, "setGeographicMapCellHistory_1", [l_geographic_map_cell_history])
        jr.set_field(this, "geographicMapCellPositionBasicArrayList", l_chosen_path_list)
        jr.call(this, "init_0", [])
    jr.JNull
}

fn c1_m8__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "geographicMapCellPathHistoryInfo", jr.new("GeographicMapCellPathHistoryInfo", []))
        jr.call(jr.get_field(this, "geographicMapCellPathHistoryInfo"), "setPreviousOnPathGeographicMapCellPosition_1", [jr.call(jr.get_field(this, "geographicMapCellPositionBasicArrayList"), "get_1", [jr.sub(jr.call(jr.get_field(this, "geographicMapCellPositionBasicArrayList"), "size_0", []), jr.JInt(1))])])
        jr.call(jr.get_field(this, "geographicMapCellPathHistoryInfo"), "setNextOnPathGeographicMapCellPosition_1", [jr.call(jr.get_field(this, "geographicMapCellPositionBasicArrayList"), "get_1", [jr.sub(jr.call(jr.get_field(this, "geographicMapCellPositionBasicArrayList"), "size_0", []), jr.JInt(1))])])
        jr.call(this, "update_0", [])
    jr.JNull
}

fn c1_m10__gotowardnextchosenonpathposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_current_geographic_map_cell_position] = jargs
        let l_key_direction = jr.cell(jr.as_i(jr.JInt(-1)))
        let l_go_to_geographic_map_cell_position = jr.call(jr.get_field(this, "geographicMapCellPathHistoryInfo"), "getNextChosenOnPathGeographicMapCellPosition_0", [])
        let l_geographic_map_direction_data = jr.cell(jr.call(jr.get_field(this, "geographicMapDirectionUtil"), "getDirectionFromCellPositionToAdjacentCellPosition_2", [l_current_geographic_map_cell_position, l_go_to_geographic_map_cell_position]))
        case jr.truth(jr.eq(jr.get(l_geographic_map_direction_data), jr.get_field(jr.call_static("DirectionFactory", "getInstance_0", []), "NOT_BORDERED_WITH"))) {
            True -> {
            jr.set(l_geographic_map_direction_data, jr.call(jr.get_field(this, "geographicMapDirectionUtil"), "getDirectionFromCellPositionToCellPosition_2", [l_current_geographic_map_cell_position, l_go_to_geographic_map_cell_position]))
            Nil
        }
            False -> Nil
        }
        jr.set(l_key_direction, jr.as_i(jr.call(jr.get_field(this, "basicAI"), "getAIKeyPressedFromDirection_1", [jr.get(l_geographic_map_direction_data)])))
    jr.as_i(jr.get(l_key_direction))
}

fn c1_m11__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "geographicMapCellPathHistoryInfo"), "setNextUnvisitedOnPathGeographicMapCellPosition_1", [jr.call(jr.call(this, "getGeographicMapCellHistory_0", []), "getFirstUnvisited_0", [])])
        jr.call(jr.get_field(this, "geographicMapCellPathHistoryInfo"), "setNextChosenOnPathGeographicMapCellPosition_1", [jr.call(jr.get_field(this, "geographicMapCellPathHistoryInfo"), "getNextUnvisitedOnPathGeographicMapCellPosition_0", [])])
    jr.JNull
}

fn c1_m12__processai(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_my_manager, l_current_geographic_map_cell_position] = jargs
        let l_key_direction = jr.cell(jr.as_i(jr.JInt(-1)))
        case jr.truth(jr.call(jr.get_field(this, "geographicMapCellPositionBasicArrayList"), "contains_1", [l_current_geographic_map_cell_position])) {
            True -> {
            jr.call(this, "update_0", [])
            jr.set(l_key_direction, jr.as_i(jr.call(this, "goTowardNextChosenOnPathPosition_1", [l_current_geographic_map_cell_position])))
            jr.call(jr.get_field(this, "geographicMapCellPathHistoryInfo"), "setPreviousOnPathGeographicMapCellPosition_1", [l_current_geographic_map_cell_position])
            Nil
        }
            False -> {
            jr.set(l_key_direction, jr.as_i(jr.call(this, "goTowardNextChosenOnPathPosition_1", [l_current_geographic_map_cell_position])))
            Nil
        }
        }
    jr.as_i(jr.get(l_key_direction))
}

fn c1_m13__getname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "name")
}

fn c1_m14__setname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
        jr.set_field(this, "name", l_name)
    jr.JNull
}

fn c1_m15__getgeographicmapcellpathhistoryinfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "geographicMapCellPathHistoryInfo")
}

fn c1_m16__setgeographicmapcellpathhistoryinfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_path_history_info] = jargs
        jr.set_field(this, "geographicMapCellPathHistoryInfo", l_geographic_map_cell_path_history_info)
    jr.JNull
}

fn c1_m17__getgeographicmapcellhistory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "geographicMapCellHistory")
}

fn c1_m18__setgeographicmapcellhistory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_history] = jargs
        jr.set_field(this, "geographicMapCellHistory", l_geographic_map_cell_history)
    jr.JNull
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_geographic_map_cell_history, l_geographic_map_cell_path_history_info, l_chosen_path_list, l_angle_info, l_seed] = jargs
    let l_seed = jr.as_i(l_seed)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "name", l_name)
        jr.set_field(this, "geographicMapCellHistory", l_geographic_map_cell_history)
        jr.set_field(this, "geographicMapCellPositionBasicArrayList", l_chosen_path_list)
        jr.set_field(this, "geographicMapCellPathHistoryInfo", l_geographic_map_cell_path_history_info)
        jr.call(this, "setName_1", [l_name])
        jr.call(this, "setNewPath_2", [l_geographic_map_cell_history, l_chosen_path_list])
        jr.set_field(this, "basicAI", jr.new("BasicDirectionAIHelper", [jr.call(this, "getName_0", []), l_angle_info]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BasicAIProcessor",
        "org.allbinary.game.ai.path.BasicAIProcessor",
        "Object",
        [],
        False,
        [#("name", jr.JNull), #("geographicMapCellHistory", jr.JNull), #("geographicMapCellPositionBasicArrayList", jr.JNull), #("geographicMapCellPathHistoryInfo", jr.JNull), #("basicAI", jr.JNull), #("geographicMapDirectionUtil", jr.JNull)],
        [],
        [
            jr.Method("setNewPath_2", ["GeographicMapCellHistory", "BasicArrayList"], False, c1_m7__setnewpath), 
            jr.Method("init_0", [], False, c1_m8__init), 
            jr.Method("goTowardNextChosenOnPathPosition_1", ["GeographicMapCellPosition"], False, c1_m10__gotowardnextchosenonpathposition), 
            jr.Method("update_0", [], False, c1_m11__update), 
            jr.Method("processAI_2", ["AllBinaryLayerManager", "GeographicMapCellPosition"], False, c1_m12__processai), 
            jr.Method("getName_0", [], False, c1_m13__getname), 
            jr.Method("setName_1", ["String"], False, c1_m14__setname), 
            jr.Method("getGeographicMapCellPathHistoryInfo_0", [], False, c1_m15__getgeographicmapcellpathhistoryinfo), 
            jr.Method("setGeographicMapCellPathHistoryInfo_1", ["GeographicMapCellPathHistoryInfo"], False, c1_m16__setgeographicmapcellpathhistoryinfo), 
            jr.Method("getGeographicMapCellHistory_0", [], False, c1_m17__getgeographicmapcellhistory), 
            jr.Method("setGeographicMapCellHistory_1", ["GeographicMapCellHistory"], False, c1_m18__setgeographicmapcellhistory), 
            jr.Method("jinit_6", ["String", "GeographicMapCellHistory", "GeographicMapCellPathHistoryInfo", "BasicArrayList", "AngleInfo", "int"], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

