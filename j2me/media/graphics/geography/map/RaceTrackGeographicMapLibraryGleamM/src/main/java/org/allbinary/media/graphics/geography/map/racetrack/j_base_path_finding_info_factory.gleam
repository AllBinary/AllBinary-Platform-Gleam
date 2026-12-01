// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class BasePathFindingInfoFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_path_finding_info, l_map_array] = jargs
        Nil
        jr.call(jr.call(l_geographic_map_interface, "getGeographicMapCellPositionFactory_0", []), "visit_1", [jr.new_with("BasePathFindingInfoFactory$1RaceTrackGeographicMapCellPositionFactoryInitVisitor", this, [], [this, l_geographic_map_interface, l_path_finding_info, l_map_array])])
    jr.JNull
}

fn c1_m3__addstartpathfindingnode(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_info, l_start_geographic_map_cell_position] = jargs
        jr.call(l_path_finding_info, "addStartPathFindingNode_1", [jr.new("PathFindingNode", [jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"), l_start_geographic_map_cell_position])])
    jr.JNull
}

fn c1_m4__addendpathfindingnode(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_info, l_end_geographic_map_cell_position] = jargs
        jr.call(l_path_finding_info, "addEndPathFindingNode_1", [jr.new("PathFindingNode", [jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"), l_end_geographic_map_cell_position])])
    jr.JNull
}

fn c1_m5__getinstancepathfindinginfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_graph_array] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BasePathFindingInfoFactory",
        "org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull)],
        [],
        [
            jr.Method("init_3", ["BasicGeographicMap", "PathFindingInfo", "intArrArr"], False, c1_m2__init), 
            jr.Method("addStartPathFindingNode_2", ["PathFindingInfo", "GeographicMapCellPosition"], False, c1_m3__addstartpathfindingnode), 
            jr.Method("addEndPathFindingNode_2", ["PathFindingInfo", "GeographicMapCellPosition"], False, c1_m4__addendpathfindingnode), 
            jr.Method("getInstancePathFindingInfo_2", ["BasicGeographicMap", "intArrArr"], False, c1_m5__getinstancepathfindinginfo), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class BasePathFindingInfoFactory$1RaceTrackGeographicMapCellPositionFactoryInitVisitor

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m8__visit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tiled_layer, l_cell_position] = jargs
                let l_row = jr.as_i(jr.call(l_cell_position, "getRow_0", []))
                let l_column = jr.as_i(jr.call(l_cell_position, "getColumn_0", []))
                jr.try_catch(fn() {
                    let l_cell_type_id = jr.as_i(jr.aget(jr.aget(jr.get_field(this, "mapArray"), l_row), l_column))
                    let l_geographic_cell_type = jr.as_i(jr.call(jr.get_field(this, "geographicMapInterface"), "getCellTypeFromMapCellTypeInt_1", [l_cell_type_id]))
                    case jr.truth(jr.eq(l_geographic_cell_type, jr.get_field(this, "startLineId"))) {
                        True -> {
                        jr.call(jr.get_field(this, "pathFindingInfoFactory"), "addStartPathFindingNode_2", [jr.get_field(this, "pathFindingInfo"), l_cell_position])
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.eq(l_geographic_cell_type, jr.get_field(this, "finishLineId"))) {
                        True -> {
                        case jr.truth(jr.eq(l_geographic_cell_type, jr.get_field(this, "startLineId"))) {
                            True -> {
                            jr.call(jr.get_field(this, "pathFindingInfoFactory"), "addEndPathFindingNode_2", [jr.get_field(this, "pathFindingInfo"), jr.call(jr.call(jr.get_field(this, "geographicMapInterface"), "getGeographicMapCellPositionFactoryInterface_0", []), "getInstance_7", [jr.get_field(this, "geographicMapInterface"), jr.call(l_cell_position, "getColumn_0", []), jr.call(l_cell_position, "getRow_0", []), jr.call(l_tiled_layer, "getColumns_0", []), jr.call(l_tiled_layer, "getRows_0", []), jr.call(l_tiled_layer, "getCellWidth_0", []), jr.call(l_tiled_layer, "getCellHeight_0", [])])])
                            Nil
                        }
                            False -> {
                            jr.call(jr.get_field(this, "pathFindingInfoFactory"), "addEndPathFindingNode_2", [jr.get_field(this, "pathFindingInfo"), l_cell_position])
                            Nil
                        }
                        }
                        Nil
                    }
                        False -> Nil
                    }
                    let l_race_track_geographic_map_cell_type_factory = jr.call(jr.get_field(this, "geographicMapInterface"), "getGeographicMapCellTypeFactory_0", [])
                    let l_geographic_map_cell_type_factory = jr.call_static("GeographicMapCellTypeFactory", "getInstance_0", [])
                    case jr.truth(jr.call(l_race_track_geographic_map_cell_type_factory, "isPath_1", [jr.call(l_geographic_map_cell_type_factory, "get_1", [l_geographic_cell_type])])) {
                        True -> {
                        jr.call(jr.call_static("RaceTrackRoadsGeographicMapCellHistoryFactory", "getInstance_0", []), "track_1", [l_cell_position])
                        Nil
                    }
                        False -> {
                        Nil
                    }
                    }
                    Nil
                }, [#(["Exception"], fn(l_e) { {
                    let l_common_seps = jr.call_static("CommonSeps", "getInstance_0", [])
                    jr.call(jr.get_field(jr.get_field(this, "pathFindingInfoFactory"), "logUtil"), "put_4", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.get_field(l_common_seps, "BRACKET_OPEN")]), "appendint_1", [l_row]), "append_1", [jr.get_field(l_common_seps, "BRACKET_CLOSE")]), "append_1", [jr.get_field(l_common_seps, "BRACKET_OPEN")]), "appendint_1", [l_column]), "append_1", [jr.JStr("] in [")]), "appendint_1", [jr.alen(jr.get_field(this, "mapArray"))]), "append_1", [jr.get_field(l_common_seps, "BRACKET_CLOSE")]), "append_1", [jr.get_field(l_common_seps, "BRACKET_OPEN")]), "appendint_1", [jr.alen(jr.aget(jr.get_field(this, "mapArray"), jr.JInt(0)))]), "append_1", [jr.get_field(l_common_seps, "BRACKET_CLOSE")]), "toString_0", []), this, jr.JStr("visit"), l_e])
                    jr.throw(l_e)
                    Nil
                } })], fn() { Nil })
    jr.JNull
}

fn c2_jinit7(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_info_factory, l_geographic_map_interface, l_path_finding_info, l_map_array] = jargs
    jr.super_init("Object", this, [])
    c2_jfields(this)
                jr.set_field(this, "pathFindingInfoFactory", l_path_finding_info_factory)
                jr.set_field(this, "geographicMapInterface", l_geographic_map_interface)
                jr.set_field(this, "pathFindingInfo", l_path_finding_info)
                jr.set_field(this, "mapArray", l_map_array)
                let l_race_track_geographic_map_cell_type_factory = jr.call(l_geographic_map_interface, "getGeographicMapCellTypeFactory_0", [])
                jr.set_field(this, "startLineId", jr.as_i(jr.call(l_race_track_geographic_map_cell_type_factory, "getStartType_0", [])))
                jr.set_field(this, "finishLineId", jr.as_i(jr.call(l_race_track_geographic_map_cell_type_factory, "getEndType_0", [])))
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "BasePathFindingInfoFactory$1RaceTrackGeographicMapCellPositionFactoryInitVisitor",
        "org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory$1RaceTrackGeographicMapCellPositionFactoryInitVisitor",
        "Object",
        ["GeographicMapCellPositionFactoryInitVisitorInterface"],
        False,
        [#("jouter", jr.JNull), #("startLineId", jr.JInt(0)), #("finishLineId", jr.JInt(0)), #("pathFindingInfoFactory", jr.JNull), #("geographicMapInterface", jr.JNull), #("pathFindingInfo", jr.JNull), #("mapArray", jr.JNull)],
        [],
        [
            jr.Method("visit_2", ["AllBinaryTiledLayer", "GeographicMapCellPosition"], False, c2_m8__visit), 
            jr.Method("jinit_4", ["BasePathFindingInfoFactory", "BasicGeographicMap", "PathFindingInfo", "intArrArr"], False, c2_jinit7)],
        c2_jfields,
        c2_jclinit,
    )
}

