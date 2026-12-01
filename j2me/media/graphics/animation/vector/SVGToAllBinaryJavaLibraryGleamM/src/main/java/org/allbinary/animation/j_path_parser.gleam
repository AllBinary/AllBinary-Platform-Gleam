// Generated Code Do Not Modify
// package org.allbinary.animation
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PathParser

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__tokenize(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_d] = jargs
        let l_tokens = jr.new("BasicArrayListD", [])
        let l_sb = jr.new("StringBuffer", [])
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_d, "length_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_c = jr.as_c(jr.call(l_d, "charAt_1", [jr.get(l_i)]))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(l_c, jr.JChar(32))) { True -> jr.JBool(True) False -> jr.eq(l_c, jr.JChar(44)) }) { True -> jr.JBool(True) False -> jr.eq(l_c, jr.JChar(9)) }) { True -> jr.JBool(True) False -> jr.eq(l_c, jr.JChar(10)) }) { True -> jr.JBool(True) False -> jr.eq(l_c, jr.JChar(13)) }) {
                True -> {
                case jr.truth(jr.gt(jr.call(l_sb, "length_0", []), jr.JInt(0))) {
                    True -> {
                    jr.call(l_tokens, "add_1", [jr.call(l_sb, "toString_0", [])])
                    jr.call(l_sb, "setLength_1", [jr.JInt(0)])
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(l_c, jr.JChar(77))) { True -> jr.JBool(True) False -> jr.eq(l_c, jr.JChar(109)) }) { True -> jr.JBool(True) False -> jr.eq(l_c, jr.JChar(76)) }) { True -> jr.JBool(True) False -> jr.eq(l_c, jr.JChar(108)) }) { True -> jr.JBool(True) False -> jr.eq(l_c, jr.JChar(86)) }) { True -> jr.JBool(True) False -> jr.eq(l_c, jr.JChar(118)) }) { True -> jr.JBool(True) False -> jr.eq(l_c, jr.JChar(67)) }) { True -> jr.JBool(True) False -> jr.eq(l_c, jr.JChar(99)) }) { True -> jr.JBool(True) False -> jr.eq(l_c, jr.JChar(90)) }) { True -> jr.JBool(True) False -> jr.eq(l_c, jr.JChar(122)) }) {
                True -> {
                case jr.truth(jr.gt(jr.call(l_sb, "length_0", []), jr.JInt(0))) {
                    True -> {
                    jr.call(l_tokens, "add_1", [jr.call(l_sb, "toString_0", [])])
                    jr.call(l_sb, "setLength_1", [jr.JInt(0)])
                    Nil
                }
                    False -> Nil
                }
                jr.call(l_tokens, "add_1", [jr.call_static("String", "valueOf_1", [l_c])])
                Nil
            }
                False -> {
                jr.call(l_sb, "append_1", [l_c])
                Nil
            }
            }
            }
            Nil
        })
            Nil
        }
        case jr.truth(jr.gt(jr.call(l_sb, "length_0", []), jr.JInt(0))) {
            True -> {
            jr.call(l_tokens, "add_1", [jr.call(l_sb, "toString_0", [])])
            Nil
        }
            False -> Nil
        }
        let l_res = jr.new_array("L", 1, [jr.call(l_tokens, "size_0", [])])
        jr.call(l_tokens, "toArrayType_1", [l_res])
    l_res
}

fn c1_m2__parsepath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_d, l_out_x, l_out_y, l_max_points] = jargs
    let l_max_points = jr.as_i(l_max_points)
        let l_tokens = jr.call_static("PathParser", "tokenize_1", [l_d])
        let l_count = jr.array_of("I", [jr.JInt(0)])
        let l_fixed_point = jr.call_static("FixedPoint", "getInstance_0", [])
        let l_cur_x = jr.cell(jr.as_i(jr.JInt(0)))
        let l_cur_y = jr.cell(jr.as_i(jr.JInt(0)))
        let l_start_x = jr.cell(jr.as_i(jr.JInt(0)))
        let l_start_y = jr.cell(jr.as_i(jr.JInt(0)))
        let l_idx = jr.cell(jr.as_i(jr.JInt(0)))
        jr.while_loop("", fn() { jr.lt(jr.get(l_idx), jr.alen(l_tokens)) }, fn() {
            let l_tok = jr.aget(l_tokens, jr.incr(fn() { jr.get(l_idx) }, fn(jv) { jr.set(l_idx, jv) }, 1, True))
            let l_cmd = jr.as_c(jr.call(l_tok, "charAt_1", [jr.JInt(0)]))
            case jr.truth(case jr.truth(jr.eq(l_cmd, jr.JChar(77))) { True -> jr.JBool(True) False -> jr.eq(l_cmd, jr.JChar(109)) }) {
                True -> {
                let l_x = jr.cell(jr.as_i(jr.call(l_fixed_point, "toFixed_1", [jr.call_static("Double", "parseDouble_1", [jr.aget(l_tokens, jr.incr(fn() { jr.get(l_idx) }, fn(jv) { jr.set(l_idx, jv) }, 1, True))])])))
                let l_y = jr.cell(jr.as_i(jr.call(l_fixed_point, "toFixed_1", [jr.call_static("Double", "parseDouble_1", [jr.aget(l_tokens, jr.incr(fn() { jr.get(l_idx) }, fn(jv) { jr.set(l_idx, jv) }, 1, True))])])))
                case jr.truth(jr.eq(l_cmd, jr.JChar(109))) {
                    True -> {
                    jr.compound(fn() { jr.get(l_x) }, fn(jv) { jr.add(jv, jr.get(l_cur_x)) }, fn(jv) { jr.set(l_x, jv) })
                    jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, jr.get(l_cur_y)) }, fn(jv) { jr.set(l_y, jv) })
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_cur_x, jr.as_i(jr.get(l_x)))
                jr.set(l_cur_y, jr.as_i(jr.get(l_y)))
                jr.set(l_start_x, jr.as_i(jr.get(l_x)))
                jr.set(l_start_y, jr.as_i(jr.get(l_y)))
                jr.aset(l_out_x, jr.aget(l_count, jr.JInt(0)), jr.as_i(jr.get(l_cur_x)))
                jr.aset(l_out_y, jr.aget(l_count, jr.JInt(0)), jr.as_i(jr.get(l_cur_y)))
                jr.incr(fn() { jr.aget(l_count, jr.JInt(0)) }, fn(jv) { jr.aset(l_count, jr.JInt(0), jv) }, 1, True)
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.eq(l_cmd, jr.JChar(76))) { True -> jr.JBool(True) False -> jr.eq(l_cmd, jr.JChar(108)) }) {
                True -> {
                let l_x = jr.cell(jr.as_i(jr.call(l_fixed_point, "toFixed_1", [jr.call_static("Double", "parseDouble_1", [jr.aget(l_tokens, jr.incr(fn() { jr.get(l_idx) }, fn(jv) { jr.set(l_idx, jv) }, 1, True))])])))
                let l_y = jr.cell(jr.as_i(jr.call(l_fixed_point, "toFixed_1", [jr.call_static("Double", "parseDouble_1", [jr.aget(l_tokens, jr.incr(fn() { jr.get(l_idx) }, fn(jv) { jr.set(l_idx, jv) }, 1, True))])])))
                case jr.truth(jr.eq(l_cmd, jr.JChar(108))) {
                    True -> {
                    jr.compound(fn() { jr.get(l_x) }, fn(jv) { jr.add(jv, jr.get(l_cur_x)) }, fn(jv) { jr.set(l_x, jv) })
                    jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, jr.get(l_cur_y)) }, fn(jv) { jr.set(l_y, jv) })
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_cur_x, jr.as_i(jr.get(l_x)))
                jr.set(l_cur_y, jr.as_i(jr.get(l_y)))
                jr.aset(l_out_x, jr.aget(l_count, jr.JInt(0)), jr.as_i(jr.get(l_cur_x)))
                jr.aset(l_out_y, jr.aget(l_count, jr.JInt(0)), jr.as_i(jr.get(l_cur_y)))
                jr.incr(fn() { jr.aget(l_count, jr.JInt(0)) }, fn(jv) { jr.aset(l_count, jr.JInt(0), jv) }, 1, True)
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.eq(l_cmd, jr.JChar(86))) { True -> jr.JBool(True) False -> jr.eq(l_cmd, jr.JChar(118)) }) {
                True -> {
                let l_y = jr.cell(jr.as_i(jr.call(l_fixed_point, "toFixed_1", [jr.call_static("Double", "parseDouble_1", [jr.aget(l_tokens, jr.incr(fn() { jr.get(l_idx) }, fn(jv) { jr.set(l_idx, jv) }, 1, True))])])))
                case jr.truth(jr.eq(l_cmd, jr.JChar(118))) {
                    True -> {
                    jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, jr.get(l_cur_y)) }, fn(jv) { jr.set(l_y, jv) })
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_cur_y, jr.as_i(jr.get(l_y)))
                jr.aset(l_out_x, jr.aget(l_count, jr.JInt(0)), jr.as_i(jr.get(l_cur_x)))
                jr.aset(l_out_y, jr.aget(l_count, jr.JInt(0)), jr.as_i(jr.get(l_cur_y)))
                jr.incr(fn() { jr.aget(l_count, jr.JInt(0)) }, fn(jv) { jr.aset(l_count, jr.JInt(0), jv) }, 1, True)
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.eq(l_cmd, jr.JChar(67))) { True -> jr.JBool(True) False -> jr.eq(l_cmd, jr.JChar(99)) }) {
                True -> {
                let l_x1 = jr.cell(jr.as_i(jr.call(l_fixed_point, "toFixed_1", [jr.call_static("Double", "parseDouble_1", [jr.aget(l_tokens, jr.incr(fn() { jr.get(l_idx) }, fn(jv) { jr.set(l_idx, jv) }, 1, True))])])))
                let l_y1 = jr.cell(jr.as_i(jr.call(l_fixed_point, "toFixed_1", [jr.call_static("Double", "parseDouble_1", [jr.aget(l_tokens, jr.incr(fn() { jr.get(l_idx) }, fn(jv) { jr.set(l_idx, jv) }, 1, True))])])))
                let l_x2 = jr.cell(jr.as_i(jr.call(l_fixed_point, "toFixed_1", [jr.call_static("Double", "parseDouble_1", [jr.aget(l_tokens, jr.incr(fn() { jr.get(l_idx) }, fn(jv) { jr.set(l_idx, jv) }, 1, True))])])))
                let l_y2 = jr.cell(jr.as_i(jr.call(l_fixed_point, "toFixed_1", [jr.call_static("Double", "parseDouble_1", [jr.aget(l_tokens, jr.incr(fn() { jr.get(l_idx) }, fn(jv) { jr.set(l_idx, jv) }, 1, True))])])))
                let l_x3 = jr.cell(jr.as_i(jr.call(l_fixed_point, "toFixed_1", [jr.call_static("Double", "parseDouble_1", [jr.aget(l_tokens, jr.incr(fn() { jr.get(l_idx) }, fn(jv) { jr.set(l_idx, jv) }, 1, True))])])))
                let l_y3 = jr.cell(jr.as_i(jr.call(l_fixed_point, "toFixed_1", [jr.call_static("Double", "parseDouble_1", [jr.aget(l_tokens, jr.incr(fn() { jr.get(l_idx) }, fn(jv) { jr.set(l_idx, jv) }, 1, True))])])))
                case jr.truth(jr.eq(l_cmd, jr.JChar(99))) {
                    True -> {
                    jr.compound(fn() { jr.get(l_x1) }, fn(jv) { jr.add(jv, jr.get(l_cur_x)) }, fn(jv) { jr.set(l_x1, jv) })
                    jr.compound(fn() { jr.get(l_y1) }, fn(jv) { jr.add(jv, jr.get(l_cur_y)) }, fn(jv) { jr.set(l_y1, jv) })
                    jr.compound(fn() { jr.get(l_x2) }, fn(jv) { jr.add(jv, jr.get(l_cur_x)) }, fn(jv) { jr.set(l_x2, jv) })
                    jr.compound(fn() { jr.get(l_y2) }, fn(jv) { jr.add(jv, jr.get(l_cur_y)) }, fn(jv) { jr.set(l_y2, jv) })
                    jr.compound(fn() { jr.get(l_x3) }, fn(jv) { jr.add(jv, jr.get(l_cur_x)) }, fn(jv) { jr.set(l_x3, jv) })
                    jr.compound(fn() { jr.get(l_y3) }, fn(jv) { jr.add(jv, jr.get(l_cur_y)) }, fn(jv) { jr.set(l_y3, jv) })
                    Nil
                }
                    False -> Nil
                }
                jr.call(jr.call_static("PGUtil", "getInstance_0", []), "flattenCubicBezier_12", [jr.get(l_cur_x), jr.get(l_cur_y), jr.get(l_x1), jr.get(l_y1), jr.get(l_x2), jr.get(l_y2), jr.get(l_x3), jr.get(l_y3), l_out_x, l_out_y, l_count, l_max_points])
                jr.set(l_cur_x, jr.as_i(jr.get(l_x3)))
                jr.set(l_cur_y, jr.as_i(jr.get(l_y3)))
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.eq(l_cmd, jr.JChar(90))) { True -> jr.JBool(True) False -> jr.eq(l_cmd, jr.JChar(122)) }) {
                True -> {
                jr.set(l_cur_x, jr.as_i(jr.get(l_start_x)))
                jr.set(l_cur_y, jr.as_i(jr.get(l_start_y)))
                jr.aset(l_out_x, jr.aget(l_count, jr.JInt(0)), jr.as_i(jr.get(l_cur_x)))
                jr.aset(l_out_y, jr.aget(l_count, jr.JInt(0)), jr.as_i(jr.get(l_cur_y)))
                jr.incr(fn() { jr.aget(l_count, jr.JInt(0)) }, fn(jv) { jr.aset(l_count, jr.JInt(0), jv) }, 1, True)
                Nil
            }
                False -> Nil
            }
            }
            }
            }
            }
            jr.while_loop("", fn() { case jr.truth(jr.lt(jr.get(l_idx), jr.alen(l_tokens))) { True -> jr.not(jr.call_static("PathParser", "isCommand_1", [jr.aget(l_tokens, jr.get(l_idx))])) False -> jr.JBool(False) } }, fn() {
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(l_cmd, jr.JChar(77))) { True -> jr.JBool(True) False -> jr.eq(l_cmd, jr.JChar(109)) }) { True -> jr.JBool(True) False -> jr.eq(l_cmd, jr.JChar(76)) }) { True -> jr.JBool(True) False -> jr.eq(l_cmd, jr.JChar(108)) }) {
                    True -> {
                    let l_x = jr.cell(jr.as_i(jr.call(l_fixed_point, "toFixed_1", [jr.call_static("Double", "parseDouble_1", [jr.aget(l_tokens, jr.incr(fn() { jr.get(l_idx) }, fn(jv) { jr.set(l_idx, jv) }, 1, True))])])))
                    let l_y = jr.cell(jr.as_i(jr.call(l_fixed_point, "toFixed_1", [jr.call_static("Double", "parseDouble_1", [jr.aget(l_tokens, jr.incr(fn() { jr.get(l_idx) }, fn(jv) { jr.set(l_idx, jv) }, 1, True))])])))
                    case jr.truth(case jr.truth(jr.eq(l_cmd, jr.JChar(109))) { True -> jr.JBool(True) False -> jr.eq(l_cmd, jr.JChar(108)) }) {
                        True -> {
                        jr.compound(fn() { jr.get(l_x) }, fn(jv) { jr.add(jv, jr.get(l_cur_x)) }, fn(jv) { jr.set(l_x, jv) })
                        jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, jr.get(l_cur_y)) }, fn(jv) { jr.set(l_y, jv) })
                        Nil
                    }
                        False -> Nil
                    }
                    jr.set(l_cur_x, jr.as_i(jr.get(l_x)))
                    jr.set(l_cur_y, jr.as_i(jr.get(l_y)))
                    jr.aset(l_out_x, jr.aget(l_count, jr.JInt(0)), jr.as_i(jr.get(l_cur_x)))
                    jr.aset(l_out_y, jr.aget(l_count, jr.JInt(0)), jr.as_i(jr.get(l_cur_y)))
                    jr.incr(fn() { jr.aget(l_count, jr.JInt(0)) }, fn(jv) { jr.aset(l_count, jr.JInt(0), jv) }, 1, True)
                    Nil
                }
                    False -> case jr.truth(case jr.truth(jr.eq(l_cmd, jr.JChar(86))) { True -> jr.JBool(True) False -> jr.eq(l_cmd, jr.JChar(118)) }) {
                    True -> {
                    let l_y = jr.cell(jr.as_i(jr.call(l_fixed_point, "toFixed_1", [jr.call_static("Double", "parseDouble_1", [jr.aget(l_tokens, jr.incr(fn() { jr.get(l_idx) }, fn(jv) { jr.set(l_idx, jv) }, 1, True))])])))
                    case jr.truth(jr.eq(l_cmd, jr.JChar(118))) {
                        True -> {
                        jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, jr.get(l_cur_y)) }, fn(jv) { jr.set(l_y, jv) })
                        Nil
                    }
                        False -> Nil
                    }
                    jr.set(l_cur_y, jr.as_i(jr.get(l_y)))
                    jr.aset(l_out_x, jr.aget(l_count, jr.JInt(0)), jr.as_i(jr.get(l_cur_x)))
                    jr.aset(l_out_y, jr.aget(l_count, jr.JInt(0)), jr.as_i(jr.get(l_cur_y)))
                    jr.incr(fn() { jr.aget(l_count, jr.JInt(0)) }, fn(jv) { jr.aset(l_count, jr.JInt(0), jv) }, 1, True)
                    Nil
                }
                    False -> Nil
                }
                }
                Nil
            })
            Nil
        })
    jr.as_i(jr.aget(l_count, jr.JInt(0)))
}

fn c1_m3__iscommand(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tok] = jargs
        let l_c = jr.as_c(jr.call(l_tok, "charAt_1", [jr.JInt(0)]))
    jr.ge(jr.call(jr.JStr("MmLlVvCcZz"), "indexOf_1", [l_c]), jr.JInt(0))
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PathParser",
        "org.allbinary.animation.PathParser",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("tokenize_1", ["String"], True, c1_m1__tokenize), 
            jr.Method("parsePath_4", ["String", "intArr", "intArr", "int"], True, c1_m2__parsepath), 
            jr.Method("isCommand_1", ["String"], True, c1_m3__iscommand), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

