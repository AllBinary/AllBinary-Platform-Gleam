// Generated Code Do Not Modify
// package org.allbinary.animation
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PolygonRasterizer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("PolygonRasterizer", "instance", jr.new("PolygonRasterizer", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("PolygonRasterizer", "instance")
}

fn c1_m3__getpixelbuffer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_svg_path, l_path_x, l_path_y, l_pixel_buffer, l_width, l_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        let l_point_count = jr.as_i(jr.call_static("PathParser", "parsePath_4", [l_svg_path, l_path_x, l_path_y, jr.alen(l_path_x)]))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.alen(l_pixel_buffer)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            jr.aset(l_pixel_buffer, jr.get(l_i), jr.as_i(jr.JInt(jr.wrap_i(0xFFFFFFFF))))
            Nil
        })
            Nil
        }
        jr.call(jr.call_static("PolygonRasterizer", "getInstance_0", []), "fillPolygon_7", [l_path_x, l_path_y, l_point_count, l_pixel_buffer, l_width, l_height, jr.JInt(jr.wrap_i(0xFFFF00FF))])
    l_pixel_buffer
}

fn c1_m4__fillpolygon(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_poly_x, l_poly_y, l_num_points, l_buffer, l_width, l_height, l_color_r_g_b] = jargs
    let l_num_points = jr.as_i(l_num_points)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_color_r_g_b = jr.as_i(l_color_r_g_b)
        case jr.truth(jr.lt(l_num_points, jr.JInt(3))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
        let l_fixed_point = jr.call_static("FixedPoint", "getInstance_0", [])
        let l_x = jr.new_array("I", 1, [l_num_points])
        let l_y = jr.new_array("I", 1, [l_num_points])
        let l_min_y = jr.cell(jr.as_i(l_height))
        let l_max_y = jr.cell(jr.as_i(jr.JInt(0)))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), l_num_points) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            jr.aset(l_x, jr.get(l_i), jr.as_i(jr.call(l_fixed_point, "toInt_1", [jr.aget(l_poly_x, jr.get(l_i))])))
            jr.aset(l_y, jr.get(l_i), jr.as_i(jr.call(l_fixed_point, "toInt_1", [jr.aget(l_poly_y, jr.get(l_i))])))
            case jr.truth(jr.lt(jr.aget(l_y, jr.get(l_i)), jr.get(l_min_y))) {
                True -> {
                jr.set(l_min_y, jr.as_i(jr.aget(l_y, jr.get(l_i))))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.gt(jr.aget(l_y, jr.get(l_i)), jr.get(l_max_y))) {
                True -> {
                jr.set(l_max_y, jr.as_i(jr.aget(l_y, jr.get(l_i))))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
        case jr.truth(jr.lt(jr.get(l_min_y), jr.JInt(0))) {
            True -> {
            jr.set(l_min_y, jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.ge(jr.get(l_max_y), l_height)) {
            True -> {
            jr.set(l_max_y, jr.as_i(jr.sub(l_height, jr.JInt(1))))
            Nil
        }
            False -> Nil
        }
        let l_scanline_x = jr.new_array("I", 1, [l_num_points])
        {
            let l_scan_y = jr.cell(jr.as_i(jr.get(l_min_y)))
            jr.for_loop("", fn() { jr.le(jr.get(l_scan_y), jr.get(l_max_y)) }, fn() { jr.incr(fn() { jr.get(l_scan_y) }, fn(jv) { jr.set(l_scan_y, jv) }, 1, True) Nil }, fn() {
            let l_intersect_count = jr.cell(jr.as_i(jr.JInt(0)))
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_i), l_num_points) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_next = jr.as_i(jr.rem(jr.add(jr.get(l_i), jr.JInt(1)), l_num_points))
                let l_x1 = jr.as_i(jr.aget(l_x, jr.get(l_i)))
                let l_y1 = jr.as_i(jr.aget(l_y, jr.get(l_i)))
                let l_x2 = jr.as_i(jr.aget(l_x, l_next))
                let l_y2 = jr.as_i(jr.aget(l_y, l_next))
                case jr.truth(case jr.truth(case jr.truth(jr.lt(l_y1, jr.get(l_scan_y))) { True -> jr.ge(l_y2, jr.get(l_scan_y)) False -> jr.JBool(False) }) { True -> jr.JBool(True) False -> case jr.truth(jr.lt(l_y2, jr.get(l_scan_y))) { True -> jr.ge(l_y1, jr.get(l_scan_y)) False -> jr.JBool(False) } }) {
                    True -> {
                    case jr.truth(jr.ne(l_y2, l_y1)) {
                        True -> {
                        let l_inter_x = jr.as_i(jr.add(l_x1, jr.div(jr.mul(jr.sub(jr.get(l_scan_y), l_y1), jr.sub(l_x2, l_x1)), jr.sub(l_y2, l_y1))))
                        jr.aset(l_scanline_x, jr.incr(fn() { jr.get(l_intersect_count) }, fn(jv) { jr.set(l_intersect_count, jv) }, 1, True), jr.as_i(l_inter_x))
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
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.sub(jr.get(l_intersect_count), jr.JInt(1))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                {
                    let l_j = jr.cell(jr.as_i(jr.add(jr.get(l_i), jr.JInt(1))))
                    jr.for_loop("", fn() { jr.lt(jr.get(l_j), jr.get(l_intersect_count)) }, fn() { jr.incr(fn() { jr.get(l_j) }, fn(jv) { jr.set(l_j, jv) }, 1, True) Nil }, fn() {
                    case jr.truth(jr.gt(jr.aget(l_scanline_x, jr.get(l_i)), jr.aget(l_scanline_x, jr.get(l_j)))) {
                        True -> {
                        let l_temp = jr.as_i(jr.aget(l_scanline_x, jr.get(l_i)))
                        jr.aset(l_scanline_x, jr.get(l_i), jr.as_i(jr.aget(l_scanline_x, jr.get(l_j))))
                        jr.aset(l_scanline_x, jr.get(l_j), jr.as_i(l_temp))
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
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.get(l_intersect_count)) }, fn() { jr.compound(fn() { jr.get(l_i) }, fn(jv) { jr.add(jv, jr.JInt(2)) }, fn(jv) { jr.set(l_i, jv) }) Nil }, fn() {
                case jr.truth(jr.ge(jr.add(jr.get(l_i), jr.JInt(1)), jr.get(l_intersect_count))) {
                    True -> {
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                let l_start_x = jr.cell(jr.as_i(jr.aget(l_scanline_x, jr.get(l_i))))
                let l_end_x = jr.cell(jr.as_i(jr.aget(l_scanline_x, jr.add(jr.get(l_i), jr.JInt(1)))))
                case jr.truth(jr.lt(jr.get(l_start_x), jr.JInt(0))) {
                    True -> {
                    jr.set(l_start_x, jr.as_i(jr.JInt(0)))
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.ge(jr.get(l_end_x), l_width)) {
                    True -> {
                    jr.set(l_end_x, jr.as_i(jr.sub(l_width, jr.JInt(1))))
                    Nil
                }
                    False -> Nil
                }
                let l_row_offset = jr.as_i(jr.mul(jr.get(l_scan_y), l_width))
                {
                    let l_pixel_x = jr.cell(jr.as_i(jr.get(l_start_x)))
                    jr.for_loop("", fn() { jr.le(jr.get(l_pixel_x), jr.get(l_end_x)) }, fn() { jr.incr(fn() { jr.get(l_pixel_x) }, fn(jv) { jr.set(l_pixel_x, jv) }, 1, True) Nil }, fn() {
                    jr.aset(l_buffer, jr.add(l_row_offset, jr.get(l_pixel_x)), jr.as_i(l_color_r_g_b))
                    Nil
                })
                    Nil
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

fn c1_m5__main(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_args] = jargs
        let l_width = jr.as_i(jr.JInt(100))
        let l_height = jr.as_i(jr.JInt(100))
        let l_path_x = jr.new_array("I", 1, [jr.JInt(200)])
        let l_path_y = jr.new_array("I", 1, [jr.JInt(200)])
        let l_pixel_buffer = jr.new_array("I", 1, [jr.mul(l_width, l_height)])
        let l_svg_path = jr.JStr("M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z")
        jr.call(jr.call_static("PolygonRasterizer", "getInstance_0", []), "getPixelBuffer_6", [l_svg_path, l_path_x, l_path_y, l_pixel_buffer, l_width, l_height])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PolygonRasterizer",
        "org.allbinary.animation.PolygonRasterizer",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("getPixelBuffer_6", ["String", "intArr", "intArr", "intArr", "int", "int"], False, c1_m3__getpixelbuffer), 
            jr.Method("fillPolygon_7", ["intArr", "intArr", "int", "intArr", "int", "int", "int"], False, c1_m4__fillpolygon), 
            jr.Method("main_1", ["StringArr"], False, c1_m5__main), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

