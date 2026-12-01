// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeographicMapCellHistory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "booleanFactory", jr.call_static("BooleanFactory", "getInstance_0", []))
    jr.set_field(this, "MISSED_INFO", jr.JStr("Missed"))
    jr.set_field(this, "animation", jr.new("TextAnimation", [jr.get_field(this, "MISSED_INFO"), jr.call_static("AnimationBehavior", "getInstance_0", [])]))
    jr.set_field(this, "myFontProcessor", jr.new("UpdateMyFontProcessor", [this]))
    jr.set_field(this, "halfWidth", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "fontHeight", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "RED", jr.as_i(jr.call(jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "RED"), "intValue_0", [])))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GeographicMapCellHistory", "NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_m13__updatemeasurement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        let l_font = jr.call(l_graphics, "getFont_0", [])
        jr.set_field(this, "fontHeight", jr.as_i(jr.call(l_font, "getHeight_0", [])))
        jr.set_field(this, "myFontProcessor", jr.call_static("MyFontProcessor", "getInstance_0", []))
    jr.JNull
}

fn c1_m14__gettotalvisited(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "totalVisited"))
}

fn c1_m15__gettotalnotvisited(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.sub(jr.call(this, "getSize_0", []), jr.get_field(this, "totalVisited")))
}

fn c1_m16__getsize(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "list"), "size_0", []))
}

fn c1_m17__trackall(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_list] = jargs
        let l_size = jr.as_i(jr.call(l_list, "size_0", []))
        jr.call(jr.get_field(this, "list"), "ensureCapacity_1", [l_size])
        jr.call(jr.get_field(this, "visitedList"), "ensureCapacity_1", [l_size])
        let l_geographic_map_cell_position = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_geographic_map_cell_position, jr.call(l_list, "get_1", [jr.get(l_index)]))
            jr.call(this, "track_1", [jr.get(l_geographic_map_cell_position)])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m18__track(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "list"), "contains_1", [l_geographic_map_cell_position]))) {
            True -> {
            jr.call(jr.get_field(this, "list"), "add_1", [l_geographic_map_cell_position])
            jr.call(jr.get_field(this, "visitedList"), "add_1", [jr.get_field(jr.get_field(this, "booleanFactory"), "FALSE")])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m19__gettracked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "list")
}

fn c1_m20__getvisited(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "visitedList")
}

fn c1_m21__getafterifnotlast(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
    jr.method(fn() {
            let l_local_list = jr.get_field(this, "list")
            let l_index = jr.as_i(jr.call(l_local_list, "indexOf_1", [l_geographic_map_cell_position]))
            case jr.truth(jr.gt(jr.call(l_local_list, "size_0", []), jr.add(l_index, jr.JInt(1)))) {
            True -> {
            jr.ret(jr.call(l_local_list, "get_1", [jr.add(l_index, jr.JInt(1))]))
            Nil
        }
            False -> Nil
        }
            jr.ret(l_geographic_map_cell_position)
        jr.JNull
    })
}

fn c1_m22__getfirstunvisited(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_local_list = jr.get_field(this, "list")
            let l_local_visited_list = jr.get_field(this, "visitedList")
            let l_size = jr.as_i(jr.call(l_local_visited_list, "size_0", []))
            let l_value = jr.cell(jr.JNull)
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_value, jr.call(jr.get_field(this, "visitedList"), "get_1", [jr.get(l_index)]))
            case jr.truth(jr.eq(jr.get(l_value), jr.get_field(jr.get_field(this, "booleanFactory"), "FALSE"))) {
                True -> {
                jr.ret(jr.call(l_local_list, "get_1", [jr.get(l_index)]))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.call(l_local_list, "get_1", [jr.JInt(0)]))
        jr.JNull
    })
}

fn c1_m23__getfirstunvisitedindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_local_visited_list = jr.get_field(this, "visitedList")
            let l_size = jr.as_i(jr.call(l_local_visited_list, "size_0", []))
            let l_value = jr.cell(jr.JNull)
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_value, jr.call(jr.get_field(this, "visitedList"), "get_1", [jr.get(l_index)]))
            case jr.truth(jr.eq(jr.get(l_value), jr.get_field(jr.get_field(this, "booleanFactory"), "FALSE"))) {
                True -> {
                jr.ret(jr.as_i(jr.get(l_index)))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.as_i(jr.JInt(0)))
        jr.JNull
    })
}

fn c1_m24__getinpathbutnottracked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_list] = jargs
        let l_in_path_but_not_tracked_list = jr.new("BasicArrayListD", [])
        let l_local_list = jr.get_field(this, "list")
        let l_size = jr.as_i(jr.call(l_path_list, "size_0", []))
        let l_geographic_map_cell_position = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_geographic_map_cell_position, jr.call(l_path_list, "get_1", [jr.get(l_index)]))
            case jr.truth(jr.not(jr.call(l_local_list, "contains_1", [jr.get(l_geographic_map_cell_position)]))) {
                True -> {
                jr.call(l_in_path_but_not_tracked_list, "add_1", [jr.get(l_geographic_map_cell_position)])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    l_in_path_but_not_tracked_list
}

fn c1_m25__isvisited(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
    jr.method(fn() {
            let l_index = jr.as_i(jr.call(jr.get_field(this, "list"), "indexOf_1", [l_geographic_map_cell_position]))
            case jr.truth(jr.ne(l_index, jr.JInt(-1))) {
            True -> {
            let l_value = jr.call(jr.get_field(this, "visitedList"), "get_1", [l_index])
            case jr.truth(jr.eq(l_value, jr.get_field(jr.get_field(this, "booleanFactory"), "TRUE"))) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> {
            Nil
        }
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m26__visit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
    jr.method(fn() {
            let l_index = jr.as_i(jr.call(jr.get_field(this, "list"), "indexOf_1", [l_geographic_map_cell_position]))
            let l_value = jr.cell(jr.JNull)
            case jr.truth(jr.ne(l_index, jr.JInt(-1))) {
            True -> {
            jr.set(l_value, jr.call(jr.get_field(this, "visitedList"), "get_1", [l_index]))
            let l__t_r_u_e = jr.get_field(jr.get_field(this, "booleanFactory"), "TRUE")
            case jr.truth(jr.ne(jr.get(l_value), l__t_r_u_e)) {
                True -> {
                jr.call(jr.get_field(this, "visitedList"), "set_2", [l_index, l__t_r_u_e])
                jr.incr(fn() { jr.get_field(this, "totalVisited") }, fn(jv) { jr.set_field(this, "totalVisited", jv) }, 1, True)
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> {
            Nil
        }
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m27__isallvisited(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.eq(jr.get_field(this, "totalVisited"), jr.sub(jr.call(this, "getSize_0", []), jr.JInt(1)))) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(False))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m28__isallvisited2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.eq(jr.get_field(this, "totalVisited"), jr.call(this, "getSize_0", []))) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(False))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m29__isportionvisited(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_basic_decimal] = jargs
    jr.method(fn() {
            let l_size = jr.as_i(jr.call(this, "getSize_0", []))
            let l_number_required = jr.as_i(jr.div(jr.shl(l_size, jr.call(l_basic_decimal, "getScaledFactor_0", [])), jr.to_i(jr.call(l_basic_decimal, "getUnscaled_0", []))))
            let l_number_not_visited = jr.as_i(jr.sub(jr.sub(jr.call(this, "getSize_0", []), jr.JInt(1)), jr.get_field(this, "totalVisited")))
            case jr.truth(jr.gt(jr.sub(l_size, l_number_not_visited), l_number_required)) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(False))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m30__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_local_visited_list = jr.get_field(this, "visitedList")
        let l_local_false_boolean = jr.get_field(jr.get_field(this, "booleanFactory"), "FALSE")
        let l_size = jr.as_i(jr.call(l_local_visited_list, "size_0", []))
        {
            let l_index = jr.cell(jr.as_i(jr.sub(l_size, jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            jr.call(l_local_visited_list, "set_2", [jr.get(l_index), l_local_false_boolean])
            Nil
        })
            Nil
        }
        jr.set_field(this, "totalVisited", jr.as_i(jr.JInt(0)))
    jr.JNull
}

fn c1_m31__paintnotvisitedrelativetopoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_tiled_layer, l_point] = jargs
        let l_x = jr.as_i(jr.sub(jr.call(l_point, "getX_0", []), jr.call(l_tiled_layer, "getXP_0", [])))
        let l_y = jr.as_i(jr.sub(jr.call(l_point, "getY_0", []), jr.call(l_tiled_layer, "getYP_0", [])))
        case jr.truth(jr.eq(jr.get_field(this, "halfWidth"), jr.JInt(0))) {
            True -> {
            jr.set_field(this, "halfWidth", jr.as_i(jr.shr(jr.call(jr.call(l_graphics, "getFont_0", []), "stringWidth_1", [jr.get_field(this, "MISSED_INFO")]), jr.JInt(1))))
            Nil
        }
            False -> Nil
        }
        let l_height = jr.as_i(jr.mul(jr.JInt(2), jr.get_field(this, "fontHeight")))
        jr.call(jr.get_field(this, "animation"), "paintXY_3", [l_graphics, jr.add(l_x, jr.get_field(this, "halfWidth")), jr.add(l_y, l_height)])
    jr.JNull
}

fn c1_m33__paintnotvisited(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_geographic_map_interface] = jargs
        jr.try_catch(fn() {
            jr.call(jr.get_field(this, "myFontProcessor"), "process_1", [l_graphics])
            jr.call(l_graphics, "setColor_1", [jr.get_field(this, "RED")])
            let l_local_visited_list = jr.get_field(this, "visitedList")
            let l_size = jr.as_i(jr.call(l_local_visited_list, "size_0", []))
            let l_geographic_map_cell_position = jr.cell(jr.JNull)
            let l_is_cell_visited_boolean = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(l_size))
                jr.for_loop("", fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
                jr.set(l_geographic_map_cell_position, jr.call(jr.get_field(this, "list"), "get_1", [jr.get(l_index)]))
                jr.set(l_is_cell_visited_boolean, jr.call(l_local_visited_list, "get_1", [jr.get(l_index)]))
                case jr.truth(jr.not(jr.call(jr.get(l_is_cell_visited_boolean), "booleanValue_0", []))) {
                    True -> {
                    jr.call(this, "paintNotVisitedRelativeToPoint_3", [l_graphics, jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", []), jr.call(jr.get(l_geographic_map_cell_position), "getPoint_0", [])])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.JStr("paintNotVisited"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m34__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "list"), "clear_0", [])
        jr.call(jr.get_field(this, "visitedList"), "clear_0", [])
        jr.set_field(this, "totalVisited", jr.as_i(jr.JInt(0)))
    jr.JNull
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "list", jr.new("BasicArrayListD", []))
        jr.set_field(this, "visitedList", jr.new("BasicArrayListD", []))
        jr.call(this, "init_0", [])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeographicMapCellHistory",
        "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory",
        "Object",
        ["UpdateMyFontInterface"],
        False,
        [#("logUtil", jr.JNull), #("booleanFactory", jr.JNull), #("list", jr.JNull), #("visitedList", jr.JNull), #("MISSED_INFO", jr.JNull), #("animation", jr.JNull), #("myFontProcessor", jr.JNull), #("totalVisited", jr.JInt(0)), #("halfWidth", jr.JInt(0)), #("fontHeight", jr.JInt(0)), #("RED", jr.JInt(0))],
        [#("NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY", jr.JNull)],
        [
            jr.Method("updateMeasurement_1", ["Graphics"], False, c1_m13__updatemeasurement), 
            jr.Method("getTotalVisited_0", [], False, c1_m14__gettotalvisited), 
            jr.Method("getTotalNotVisited_0", [], False, c1_m15__gettotalnotvisited), 
            jr.Method("getSize_0", [], False, c1_m16__getsize), 
            jr.Method("trackAll_1", ["BasicArrayList"], False, c1_m17__trackall), 
            jr.Method("track_1", ["GeographicMapCellPosition"], False, c1_m18__track), 
            jr.Method("getTracked_0", [], False, c1_m19__gettracked), 
            jr.Method("getVisited_0", [], False, c1_m20__getvisited), 
            jr.Method("getAfterIfNotLast_1", ["GeographicMapCellPosition"], False, c1_m21__getafterifnotlast), 
            jr.Method("getFirstUnvisited_0", [], False, c1_m22__getfirstunvisited), 
            jr.Method("getFirstUnvisitedIndex_0", [], False, c1_m23__getfirstunvisitedindex), 
            jr.Method("getInPathButNotTracked_1", ["BasicArrayList"], False, c1_m24__getinpathbutnottracked), 
            jr.Method("isVisited_1", ["GeographicMapCellPosition"], False, c1_m25__isvisited), 
            jr.Method("visit_1", ["GeographicMapCellPosition"], False, c1_m26__visit), 
            jr.Method("isAllVisited_0", [], False, c1_m27__isallvisited), 
            jr.Method("isAllVisited2_0", [], False, c1_m28__isallvisited2), 
            jr.Method("isPortionVisited_1", ["BasicDecimal"], False, c1_m29__isportionvisited), 
            jr.Method("reset_0", [], False, c1_m30__reset), 
            jr.Method("paintNotVisitedRelativeToPoint_3", ["Graphics", "AllBinaryTiledLayer", "GPoint"], False, c1_m31__paintnotvisitedrelativetopoint), 
            jr.Method("paintNotVisited_2", ["Graphics", "BasicGeographicMap"], False, c1_m33__paintnotvisited), 
            jr.Method("init_0", [], False, c1_m34__init), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

