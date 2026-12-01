// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview.placement
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PropsTileMapPlacementVisitor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "randomFactory", jr.call_static("MyRandomFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__visit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_last_map, l_map_data] = jargs
        let l_layer_index = jr.as_i(jr.JInt(0))
        let l_tile_layer = jr.call(l_last_map, "getLayer_1", [l_layer_index])
        let l_map_array = jr.call(l_tile_layer, "getMapArray_0", [])
        let l_size = jr.as_i(jr.alen(l_map_data))
        let l_size2 = jr.as_i(jr.alen(jr.aget(l_map_data, jr.JInt(0))))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            {
                let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.eq(jr.aget(jr.aget(l_map_array, jr.get(l_index)), jr.get(l_index2)), jr.JInt(14))) {
                    True -> {
                    Nil
                }
                    False -> {
                    jr.call(this, "visit2_4", [l_map_array, l_map_data, jr.get(l_index), jr.get(l_index2)])
                    Nil
                }
                }
                case jr.truth(jr.eq(jr.rem(jr.get(l_index), jr.JInt(7)), jr.JInt(0))) {
                    True -> {
                    case jr.truth(jr.eq(jr.aget(jr.aget(l_map_array, jr.get(l_index)), jr.get(l_index2)), jr.JInt(19))) {
                        True -> {
                        let l_random_int = jr.as_i(jr.call(jr.get_field(this, "randomFactory"), "getAbsoluteNextIntAllowZero_1", [jr.JInt(3)]))
                        case jr.truth(jr.eq(l_random_int, jr.JInt(0))) {
                            True -> {
                            jr.aset(jr.aget(l_map_data, jr.get(l_index)), jr.get(l_index2), jr.JInt(1))
                            Nil
                        }
                            False -> case jr.truth(jr.eq(l_random_int, jr.JInt(1))) {
                            True -> {
                            jr.aset(jr.aget(l_map_data, jr.get(l_index)), jr.get(l_index2), jr.JInt(81))
                            Nil
                        }
                            False -> case jr.truth(jr.eq(l_random_int, jr.JInt(2))) {
                            True -> {
                            jr.aset(jr.aget(l_map_data, jr.get(l_index)), jr.get(l_index2), jr.JInt(97))
                            Nil
                        }
                            False -> Nil
                        }
                        }
                        }
                        Nil
                    }
                        False -> case jr.truth(jr.eq(jr.aget(jr.aget(l_map_array, jr.get(l_index)), jr.get(l_index2)), jr.JInt(17))) {
                        True -> {
                        let l_random_int = jr.as_i(jr.call(jr.get_field(this, "randomFactory"), "getAbsoluteNextIntAllowZero_1", [jr.JInt(3)]))
                        case jr.truth(jr.eq(l_random_int, jr.JInt(0))) {
                            True -> {
                            jr.aset(jr.aget(l_map_data, jr.get(l_index)), jr.get(l_index2), jr.JInt(17))
                            Nil
                        }
                            False -> case jr.truth(jr.eq(l_random_int, jr.JInt(1))) {
                            True -> {
                            jr.aset(jr.aget(l_map_data, jr.get(l_index)), jr.get(l_index2), jr.JInt(81))
                            Nil
                        }
                            False -> case jr.truth(jr.eq(l_random_int, jr.JInt(2))) {
                            True -> {
                            jr.aset(jr.aget(l_map_data, jr.get(l_index)), jr.get(l_index2), jr.JInt(97))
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
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.eq(jr.rem(jr.get(l_index2), jr.JInt(7)), jr.JInt(0))) {
                    True -> {
                    case jr.truth(jr.eq(jr.aget(jr.aget(l_map_array, jr.get(l_index)), jr.get(l_index2)), jr.JInt(34))) {
                        True -> {
                        let l_random_int = jr.as_i(jr.call(jr.get_field(this, "randomFactory"), "getAbsoluteNextIntAllowZero_1", [jr.JInt(4)]))
                        case jr.truth(jr.eq(l_random_int, jr.JInt(0))) {
                            True -> {
                            jr.aset(jr.aget(l_map_data, jr.get(l_index)), jr.get(l_index2), jr.JInt(33))
                            Nil
                        }
                            False -> case jr.truth(jr.eq(l_random_int, jr.JInt(1))) {
                            True -> {
                            jr.aset(jr.aget(l_map_data, jr.get(l_index)), jr.get(l_index2), jr.JInt(65))
                            Nil
                        }
                            False -> case jr.truth(jr.eq(l_random_int, jr.JInt(2))) {
                            True -> {
                            jr.aset(jr.aget(l_map_data, jr.get(l_index)), jr.get(l_index2), jr.JInt(81))
                            Nil
                        }
                            False -> case jr.truth(jr.eq(l_random_int, jr.JInt(3))) {
                            True -> {
                            jr.aset(jr.aget(l_map_data, jr.get(l_index)), jr.get(l_index2), jr.JInt(97))
                            Nil
                        }
                            False -> Nil
                        }
                        }
                        }
                        }
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m4__visit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_map_array, l_map_data, l_index, l_index2] = jargs
    let l_index = jr.as_i(l_index)
    let l_index2 = jr.as_i(l_index2)
    jr.method(fn() {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            let l_count_x = jr.cell(jr.as_i(jr.JInt(0)))
            let l_count_y = jr.cell(jr.as_i(jr.JInt(0)))
            let l_index3 = jr.cell(jr.as_i(jr.sub(l_index, jr.JInt(1))))
            {
            let l_index4 = jr.cell(jr.as_i(jr.sub(l_index2, jr.JInt(1))))
            jr.for_loop("", fn() { jr.gt(jr.get(l_index4), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index4) }, fn(jv) { jr.set(l_index4, jv) }, -1, True) Nil }, fn() {
            jr.incr(fn() { jr.get(l_index3) }, fn(jv) { jr.set(l_index3, jv) }, -1, True)
            case jr.truth(case jr.truth(jr.lt(jr.get(l_index3), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.lt(jr.get(l_index4), jr.JInt(0)) }) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.ne(jr.aget(jr.aget(l_map_array, jr.get(l_index3)), jr.get(l_index4)), jr.JInt(14))) { True -> jr.JBool(True) False -> jr.ne(jr.aget(jr.aget(l_map_data, jr.get(l_index3)), jr.get(l_index4)), jr.JInt(0)) }) {
                True -> {
                case jr.truth(case jr.truth(jr.gt(jr.get(l_count_x), jr.JInt(10))) { True -> jr.gt(jr.get(l_count_y), jr.JInt(10)) False -> jr.JBool(False) }) {
                    True -> {
                    {
                        let l_index5 = jr.cell(jr.as_i(jr.add(jr.get(l_index3), jr.JInt(1))))
                        jr.for_loop("", fn() { jr.lt(jr.get(l_index5), jr.sub(l_index, jr.JInt(1))) }, fn() { jr.incr(fn() { jr.get(l_index5) }, fn(jv) { jr.set(l_index5, jv) }, 1, True) Nil }, fn() {
                        {
                            let l_index6 = jr.cell(jr.as_i(jr.add(jr.get(l_index4), jr.JInt(1))))
                            jr.for_loop("", fn() { jr.lt(jr.get(l_index6), jr.sub(l_index2, jr.JInt(1))) }, fn() { jr.incr(fn() { jr.get(l_index6) }, fn(jv) { jr.set(l_index6, jv) }, 1, True) Nil }, fn() {
                            case jr.truth(case jr.truth(jr.ne(jr.aget(jr.aget(l_map_array, jr.get(l_index5)), jr.get(l_index6)), jr.JInt(14))) { True -> jr.JBool(True) False -> jr.ne(jr.aget(jr.aget(l_map_data, jr.get(l_index5)), jr.get(l_index6)), jr.JInt(0)) }) {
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
                        Nil
                    })
                        Nil
                    }
                    let l_x = jr.as_i(jr.sub(l_index, jr.div(jr.get(l_count_x), jr.JInt(2))))
                    let l_y = jr.as_i(jr.sub(l_index2, jr.div(jr.get(l_count_y), jr.JInt(2))))
                    case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ge(l_x, jr.JInt(0))) { True -> jr.ge(l_y, jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.lt(l_x, jr.alen(l_map_data)) False -> jr.JBool(False) }) { True -> jr.lt(l_y, jr.alen(jr.aget(l_map_data, jr.JInt(0)))) False -> jr.JBool(False) }) {
                        True -> {
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            jr.incr(fn() { jr.get(l_count_y) }, fn(jv) { jr.set(l_count_y, jv) }, 1, True)
            jr.incr(fn() { jr.get(l_count_x) }, fn(jv) { jr.set(l_count_x, jv) }, 1, True)
            Nil
        })
            Nil
        }
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("TileMapPlacementVisitor", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PropsTileMapPlacementVisitor",
        "org.allbinary.game.behavior.topview.placement.PropsTileMapPlacementVisitor",
        "TileMapPlacementVisitor",
        [],
        False,
        [#("logUtil", jr.JNull), #("randomFactory", jr.JNull)],
        [],
        [
            jr.Method("visit_2", ["TiledMap", "intArrArr"], False, c1_m3__visit), 
            jr.Method("visit2_4", ["intArrArr", "intArrArr", "int", "int"], False, c1_m4__visit2), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

