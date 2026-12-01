// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeographicMapDirectionUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "MESSAGE", jr.JStr("Cell Position should have been cached!!!"))
    jr.set_field(this, "ERROR", jr.JStr("Error: "))
    jr.set_field(this, "EQUAL", jr.JStr(" == "))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GeographicMapDirectionUtil", "instance", jr.new("GeographicMapDirectionUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GeographicMapDirectionUtil", "instance")
}

fn c1_m5__getdirectionfromcellpositiontoadjacentcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_from_geographic_map_cell_position, l_to_geographic_map_cell_position] = jargs
    jr.method(fn() {
            let l_from_column = jr.as_i(jr.call(l_from_geographic_map_cell_position, "getColumn_0", []))
            let l_from_row = jr.as_i(jr.call(l_from_geographic_map_cell_position, "getRow_0", []))
            let l_go_column = jr.as_i(jr.call(l_to_geographic_map_cell_position, "getColumn_0", []))
            let l_go_row = jr.as_i(jr.call(l_to_geographic_map_cell_position, "getRow_0", []))
            let l_direction_factory = jr.call_static("DirectionFactory", "getInstance_0", [])
            case jr.truth(jr.eq(jr.sub(l_from_column, jr.JInt(1)), l_go_column)) {
            True -> {
            jr.ret(jr.get_field(l_direction_factory, "LEFT"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.add(l_from_column, jr.JInt(1)), l_go_column)) {
            True -> {
            jr.ret(jr.get_field(l_direction_factory, "RIGHT"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.sub(l_from_row, jr.JInt(1)), l_go_row)) {
            True -> {
            jr.ret(jr.get_field(l_direction_factory, "UP"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.add(l_from_row, jr.JInt(1)), l_go_row)) {
            True -> {
            jr.ret(jr.get_field(l_direction_factory, "DOWN"))
            Nil
        }
            False -> case jr.truth(jr.eq(l_from_geographic_map_cell_position, l_to_geographic_map_cell_position)) {
            True -> {
            jr.ret(jr.get_field(l_direction_factory, "NO_DIRECTION"))
            Nil
        }
            False -> case jr.truth(case jr.truth(jr.eq(l_from_row, l_go_row)) { True -> jr.eq(l_from_column, l_go_column) False -> jr.JBool(False) }) {
            True -> {
            jr.throw(jr.new("Exception", [jr.get_field(this, "MESSAGE")]))
            Nil
        }
            False -> Nil
        }
        }
        }
        }
        }
        }
            jr.ret(jr.get_field(l_direction_factory, "NOT_BORDERED_WITH"))
        jr.JNull
    })
}

fn c1_m6__geteightdirectionfromcellpositiontoadjacentcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_from_geographic_map_cell_position, l_to_geographic_map_cell_position] = jargs
    jr.method(fn() {
            let l_from_column = jr.as_i(jr.call(l_from_geographic_map_cell_position, "getColumn_0", []))
            let l_from_row = jr.as_i(jr.call(l_from_geographic_map_cell_position, "getRow_0", []))
            let l_go_column = jr.as_i(jr.call(l_to_geographic_map_cell_position, "getColumn_0", []))
            let l_go_row = jr.as_i(jr.call(l_to_geographic_map_cell_position, "getRow_0", []))
            let l_direction_factory = jr.call_static("DirectionFactory", "getInstance_0", [])
            case jr.truth(jr.eq(l_from_row, l_go_row)) {
            True -> {
            case jr.truth(jr.eq(jr.sub(l_from_column, jr.JInt(1)), l_go_column)) {
                True -> {
                jr.ret(jr.get_field(l_direction_factory, "LEFT"))
                Nil
            }
                False -> case jr.truth(jr.eq(jr.add(l_from_column, jr.JInt(1)), l_go_column)) {
                True -> {
                jr.ret(jr.get_field(l_direction_factory, "RIGHT"))
                Nil
            }
                False -> Nil
            }
            }
            Nil
        }
            False -> case jr.truth(jr.eq(jr.sub(l_from_row, jr.JInt(1)), l_go_row)) {
            True -> {
            case jr.truth(jr.eq(l_from_column, l_go_column)) {
                True -> {
                jr.ret(jr.get_field(l_direction_factory, "UP"))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.eq(jr.sub(l_from_column, jr.JInt(1)), l_go_column)) {
                True -> {
                jr.ret(jr.get_field(l_direction_factory, "UP_LEFT"))
                Nil
            }
                False -> case jr.truth(jr.eq(jr.add(l_from_column, jr.JInt(1)), l_go_column)) {
                True -> {
                jr.ret(jr.get_field(l_direction_factory, "UP_RIGHT"))
                Nil
            }
                False -> Nil
            }
            }
            Nil
        }
            False -> case jr.truth(jr.eq(jr.add(l_from_row, jr.JInt(1)), l_go_row)) {
            True -> {
            case jr.truth(jr.eq(l_from_column, l_go_column)) {
                True -> {
                jr.ret(jr.get_field(l_direction_factory, "DOWN"))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.eq(jr.sub(l_from_column, jr.JInt(1)), l_go_column)) {
                True -> {
                jr.ret(jr.get_field(l_direction_factory, "DOWN_LEFT"))
                Nil
            }
                False -> case jr.truth(jr.eq(jr.add(l_from_column, jr.JInt(1)), l_go_column)) {
                True -> {
                jr.ret(jr.get_field(l_direction_factory, "DOWN_RIGHT"))
                Nil
            }
                False -> Nil
            }
            }
            Nil
        }
            False -> case jr.truth(jr.eq(l_from_geographic_map_cell_position, l_to_geographic_map_cell_position)) {
            True -> {
            jr.ret(jr.get_field(l_direction_factory, "NO_DIRECTION"))
            Nil
        }
            False -> case jr.truth(case jr.truth(jr.eq(l_from_row, l_go_row)) { True -> jr.eq(l_from_column, l_go_column) False -> jr.JBool(False) }) {
            True -> {
            jr.throw(jr.new("Exception", [jr.get_field(this, "MESSAGE")]))
            Nil
        }
            False -> Nil
        }
        }
        }
        }
        }
            jr.ret(jr.get_field(l_direction_factory, "NOT_BORDERED_WITH"))
        jr.JNull
    })
}

fn c1_m7__getdirectionfromcellpositiontocellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_from_geographic_map_cell_position, l_to_geographic_map_cell_position] = jargs
    jr.method(fn() {
            let l_from_column = jr.as_i(jr.call(l_from_geographic_map_cell_position, "getColumn_0", []))
            let l_from_row = jr.as_i(jr.call(l_from_geographic_map_cell_position, "getRow_0", []))
            let l_go_column = jr.as_i(jr.call(l_to_geographic_map_cell_position, "getColumn_0", []))
            let l_go_row = jr.as_i(jr.call(l_to_geographic_map_cell_position, "getRow_0", []))
            let l_direction_factory = jr.call_static("DirectionFactory", "getInstance_0", [])
            case jr.truth(jr.gt(l_from_column, l_go_column)) {
            True -> {
            jr.ret(jr.get_field(l_direction_factory, "LEFT"))
            Nil
        }
            False -> case jr.truth(jr.lt(l_from_column, l_go_column)) {
            True -> {
            jr.ret(jr.get_field(l_direction_factory, "RIGHT"))
            Nil
        }
            False -> case jr.truth(jr.gt(l_from_row, l_go_row)) {
            True -> {
            jr.ret(jr.get_field(l_direction_factory, "UP"))
            Nil
        }
            False -> case jr.truth(jr.lt(l_from_row, l_go_row)) {
            True -> {
            jr.ret(jr.get_field(l_direction_factory, "DOWN"))
            Nil
        }
            False -> Nil
        }
        }
        }
        }
            let l_string_maker = jr.new("StringMaker", [])
            let l_string = jr.call(jr.call(jr.call(jr.call(l_string_maker, "append_1", [jr.call_static("CellPosition", "toStringCellPosition_1", [l_from_geographic_map_cell_position])]), "append_1", [jr.JStr(" == ")]), "append_1", [jr.call_static("CellPosition", "toStringCellPosition_1", [l_to_geographic_map_cell_position])]), "toString_0", [])
            jr.call(l_string_maker, "delete_2", [jr.JInt(0), jr.call(l_string_maker, "length_0", [])])
            jr.throw(jr.new("Exception", [jr.call(jr.call(jr.call(l_string_maker, "append_1", [jr.JStr("Error: ")]), "append_1", [l_string]), "toString_0", [])]))
        jr.JNull
    })
}

fn c1_m10__geteightdirectionfromcellpositiontocellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_from_geographic_map_cell_position, l_to_geographic_map_cell_position] = jargs
    jr.method(fn() {
            let l_from_column = jr.as_i(jr.call(l_from_geographic_map_cell_position, "getColumn_0", []))
            let l_from_row = jr.as_i(jr.call(l_from_geographic_map_cell_position, "getRow_0", []))
            let l_go_column = jr.as_i(jr.call(l_to_geographic_map_cell_position, "getColumn_0", []))
            let l_go_row = jr.as_i(jr.call(l_to_geographic_map_cell_position, "getRow_0", []))
            let l_direction_factory = jr.call_static("DirectionFactory", "getInstance_0", [])
            case jr.truth(jr.eq(l_from_geographic_map_cell_position, l_to_geographic_map_cell_position)) {
            True -> {
            jr.ret(jr.get_field(l_direction_factory, "NO_DIRECTION"))
            Nil
        }
            False -> case jr.truth(jr.eq(l_from_row, l_go_row)) {
            True -> {
            case jr.truth(jr.gt(l_from_column, l_go_column)) {
                True -> {
                jr.ret(jr.get_field(l_direction_factory, "LEFT"))
                Nil
            }
                False -> case jr.truth(jr.lt(l_from_column, l_go_column)) {
                True -> {
                jr.ret(jr.get_field(l_direction_factory, "RIGHT"))
                Nil
            }
                False -> Nil
            }
            }
            Nil
        }
            False -> case jr.truth(jr.gt(l_from_row, l_go_row)) {
            True -> {
            case jr.truth(jr.gt(l_from_column, l_go_column)) {
                True -> {
                jr.ret(jr.get_field(l_direction_factory, "UP_LEFT"))
                Nil
            }
                False -> case jr.truth(jr.lt(l_from_column, l_go_column)) {
                True -> {
                jr.ret(jr.get_field(l_direction_factory, "UP_RIGHT"))
                Nil
            }
                False -> case jr.truth(jr.eq(l_from_column, l_go_column)) {
                True -> {
                jr.ret(jr.get_field(l_direction_factory, "UP"))
                Nil
            }
                False -> Nil
            }
            }
            }
            Nil
        }
            False -> case jr.truth(jr.lt(l_from_row, l_go_row)) {
            True -> {
            case jr.truth(jr.gt(l_from_column, l_go_column)) {
                True -> {
                jr.ret(jr.get_field(l_direction_factory, "DOWN_LEFT"))
                Nil
            }
                False -> case jr.truth(jr.lt(l_from_column, l_go_column)) {
                True -> {
                jr.ret(jr.get_field(l_direction_factory, "DOWN_RIGHT"))
                Nil
            }
                False -> case jr.truth(jr.eq(l_from_column, l_go_column)) {
                True -> {
                jr.ret(jr.get_field(l_direction_factory, "DOWN"))
                Nil
            }
                False -> Nil
            }
            }
            }
            Nil
        }
            False -> Nil
        }
        }
        }
        }
            let l_string_buffer = jr.new("StringMaker", [])
            jr.call(l_string_buffer, "append_1", [jr.get_field(this, "ERROR")])
            jr.call(l_string_buffer, "append_1", [jr.call_static("CellPosition", "toStringCellPosition_1", [l_from_geographic_map_cell_position])])
            jr.call(l_string_buffer, "append_1", [jr.get_field(this, "EQUAL")])
            jr.call(l_string_buffer, "append_1", [jr.call_static("CellPosition", "toStringCellPosition_1", [l_to_geographic_map_cell_position])])
            jr.throw(jr.new("Exception", [jr.call(l_string_buffer, "toString_0", [])]))
        jr.JNull
    })
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeographicMapDirectionUtil",
        "org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil",
        "Object",
        [],
        False,
        [#("MESSAGE", jr.JNull), #("ERROR", jr.JNull), #("EQUAL", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("getDirectionFromCellPositionToAdjacentCellPosition_2", ["GeographicMapCellPosition", "GeographicMapCellPosition"], False, c1_m5__getdirectionfromcellpositiontoadjacentcellposition), 
            jr.Method("getEightDirectionFromCellPositionToAdjacentCellPosition_2", ["GeographicMapCellPosition", "GeographicMapCellPosition"], False, c1_m6__geteightdirectionfromcellpositiontoadjacentcellposition), 
            jr.Method("getDirectionFromCellPositionToCellPosition_2", ["GeographicMapCellPosition", "GeographicMapCellPosition"], False, c1_m7__getdirectionfromcellpositiontocellposition), 
            jr.Method("getEightDirectionFromCellPositionToCellPosition_2", ["GeographicMapCellPosition", "GeographicMapCellPosition"], False, c1_m10__geteightdirectionfromcellpositiontocellposition), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

