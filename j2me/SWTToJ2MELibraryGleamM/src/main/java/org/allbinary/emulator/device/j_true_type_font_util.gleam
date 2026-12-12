// Generated Code Do Not Modify
// package org.allbinary.emulator.device
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class TrueTypeFontUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "preResourceImageUtil", jr.call_static("PreResourceImageUtil", "getInstance_0", []))
    jr.set_field(this, "fontImage", jr.get_static("OpenGLESImage", "NULL_OPENGL_IMAGE"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("TrueTypeFontUtil", "instance", jr.new("TrueTypeFontUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("TrueTypeFontUtil", "instance")
}

fn c1_m8__getfontbitmapgl(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_filename, l_cell_size, l_basic_color] = jargs
    let l_cell_size = jr.as_i(l_cell_size)
    jr.method(fn() {
            jr.try_catch(fn() {
            case jr.truth(jr.eq(jr.get_field(this, "fontImage"), jr.get_static("OpenGLESImage", "NULL_OPENGL_IMAGE"))) {
                True -> {
                let l_canvas_strings = jr.call_static("CanvasStrings", "getInstance_0", [])
                let l_open_g_l_capabilities = jr.call_static("OpenGLCapabilities", "getInstance_0", [])
                case jr.truth(case jr.truth(jr.call(l_open_g_l_capabilities, "isTextureSizeValid_1", [jr.JInt(1024)])) { True -> jr.eq(jr.get_inherited(this, "TrueTypeFontUtil", "scale"), jr.JInt(2)) False -> jr.JBool(False) }) {
                    True -> {
                    let l__f_o_n_t___a_t_l_a_s__1024 = jr.JStr("/font_1024.png")
                    let l_image = jr.call_static("MidpImage", "createImageFromInputStream_1", [jr.call(jr.call_static("ResourceUtil", "getInstance_0", []), "getResourceAsStream_1", [l__f_o_n_t___a_t_l_a_s__1024])])
                    jr.call(l_image, "setName_1", [jr.get_field(l_canvas_strings, "FONT_ATLAS")])
                    jr.set_field(this, "fontImage", jr.call(jr.get_field(this, "preResourceImageUtil"), "encapsulate_1", [l_image]))
                    Nil
                }
                    False -> case jr.truth(jr.call(l_open_g_l_capabilities, "isTextureSizeValid_1", [jr.JInt(512)])) {
                    True -> {
                    let l__f_o_n_t___a_t_l_a_s__512 = jr.JStr("/font_512.png")
                    let l_image = jr.call_static("MidpImage", "createImageFromInputStream_1", [jr.call(jr.call_static("ResourceUtil", "getInstance_0", []), "getResourceAsStream_1", [l__f_o_n_t___a_t_l_a_s__512])])
                    jr.call(l_image, "setName_1", [jr.get_field(l_canvas_strings, "FONT_ATLAS")])
                    jr.set_field(this, "fontImage", jr.call(jr.get_field(this, "preResourceImageUtil"), "encapsulate_1", [l_image]))
                    Nil
                }
                    False -> {
                    let l__f_o_n_t___a_t_l_a_s__512 = jr.JStr("/font_512.png")
                    let l_image = jr.call_static("MidpImage", "createImageFromInputStream_1", [jr.call(jr.call_static("ResourceUtil", "getInstance_0", []), "getResourceAsStream_1", [l__f_o_n_t___a_t_l_a_s__512])])
                    jr.call(l_image, "setName_1", [jr.get_field(l_canvas_strings, "FONT_ATLAS")])
                    jr.set_field(this, "fontImage", jr.call(jr.get_field(this, "preResourceImageUtil"), "encapsulate_1", [l_image]))
                    Nil
                }
                }
                }
                jr.ret(jr.get_field(this, "fontImage"))
                Nil
            }
                False -> {
                jr.ret(jr.get_field(this, "fontImage"))
                Nil
            }
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call_static("PreLogUtil", "putOE_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.get_field(l_common_strings, "EXCEPTION"), l_e])
            jr.throw(jr.new("RuntimeException", []))
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_m9__savefontatlasasfile(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_image = jr.call(this, "getFontBitmap_3", [jr.JNull, jr.get_inherited(this, "TrueTypeFontUtil", "cellSize"), jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "WHITE")])
        let l_image_loader = jr.new("ImageLoader", [])
        let l_width = jr.as_i(jr.call(l_image, "getWidth_0", []))
        let l_height = jr.as_i(jr.call(l_image, "getHeight_0", []))
        let l_pixels = jr.new_array("I", 1, [jr.mul(l_width, l_height)])
        jr.call(l_image, "getRGB_7", [l_pixels, jr.JInt(0), l_width, jr.JInt(0), jr.JInt(0), l_width, l_height])
        let l_image_data = jr.new("ImageData", [l_width, l_height, jr.JInt(32), jr.new("PaletteData", [jr.JInt(jr.wrap_i(0xFF0000)), jr.JInt(jr.wrap_i(0xFF00)), jr.JInt(jr.wrap_i(0xFF))])])
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.alen(l_pixels)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.compound(fn() { jr.aget(l_pixels, jr.get(l_index)) }, fn(jv) { jr.band(jv, jr.JInt(jr.wrap_i(0xFFFFFF))) }, fn(jv) { jr.aset(l_pixels, jr.get(l_index), jv) })
            Nil
        })
            Nil
        }
        {
            let l_row = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_row), l_height) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
            jr.call(l_image_data, "setPixels_5", [jr.JInt(0), jr.get(l_row), l_width, l_pixels, jr.mul(jr.get(l_row), l_width)])
            Nil
        })
            Nil
        }
        jr.set_field(l_image_data, "transparentPixel", jr.as_i(jr.call(l_image_data, "getPixel_2", [jr.JInt(0), jr.JInt(0)])))
        jr.set_field(l_image_loader, "data", jr.array_of("L", [l_image_data]))
        jr.call(l_image_loader, "save_2", [jr.concat(jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "PERIOD"), jr.get_field(jr.call_static("CanvasStrings", "getInstance_0", []), "FONT_ATLAS")), jr.get_static("SWT", "IMAGE_PNG")])
    jr.JNull
}

fn c1_m10__getfontbitmap(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_filename, l_cell_size, l_basic_color] = jargs
    let l_cell_size = jr.as_i(l_cell_size)
        let l_cells_per_row2 = jr.as_i(jr.mul(jr.get_inherited(this, "TrueTypeFontUtil", "CELLS_PER_ROW"), jr.JInt(2)))
        let l_cells_per_row3 = jr.as_i(jr.mul(jr.get_inherited(this, "TrueTypeFontUtil", "CELLS_PER_ROW"), jr.JInt(3)))
        let l_cells_per_row4 = jr.as_i(jr.mul(jr.get_inherited(this, "TrueTypeFontUtil", "CELLS_PER_ROW"), jr.JInt(4)))
        let l_cells_per_row5 = jr.as_i(jr.mul(jr.get_inherited(this, "TrueTypeFontUtil", "CELLS_PER_ROW"), jr.JInt(5)))
        let l_cells_per_row6 = jr.as_i(jr.mul(jr.get_inherited(this, "TrueTypeFontUtil", "CELLS_PER_ROW"), jr.JInt(6)))
        let l_cells_per_row7 = jr.as_i(jr.mul(jr.get_inherited(this, "TrueTypeFontUtil", "CELLS_PER_ROW"), jr.JInt(7)))
        let l_image = jr.call_static("MidpImage", "createImage_2", [jr.get_inherited(this, "TrueTypeFontUtil", "textureSize"), jr.get_inherited(this, "TrueTypeFontUtil", "textureSize")])
        let l_graphics = jr.call(l_image, "getGraphics_0", [])
        jr.call(l_graphics, "setColor_1", [jr.call(l_basic_color, "intValue_0", [])])
        let l_biggest_height = jr.cell(jr.as_i(jr.JInt(0)))
        let l_bounds = jr.new("GameRectangle", [jr.call(jr.call_static("PointFactory", "getInstance_0", []), "createXY_2", [jr.JInt(0), jr.JInt(0)]), l_cell_size, l_cell_size])
        let l_x = jr.cell(jr.as_i(jr.JInt(0)))
        let l_y = jr.cell(jr.as_i(jr.JInt(0)))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get_inherited(this, "TrueTypeFontUtil", "size")) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.aset(jr.get_inherited(this, "TrueTypeFontUtil", "characterArray"), jr.JInt(0), jr.call(jr.get_inherited(this, "TrueTypeFontUtil", "pattern"), "charAt_1", [jr.get(l_index)]))
            jr.aset(jr.get_inherited(this, "TrueTypeFontUtil", "_characterWidth"), jr.get(l_index), jr.call(l_bounds, "getMaxX_0", []))
            case jr.truth(jr.gt(jr.sub(jr.call(l_bounds, "getMaxY_0", []), jr.call(jr.call(l_bounds, "getPoint_0", []), "getX_0", [])), jr.get(l_biggest_height))) {
                True -> {
                jr.set(l_biggest_height, jr.as_i(jr.sub(jr.call(l_bounds, "getMaxY_0", []), jr.call(jr.call(l_bounds, "getPoint_0", []), "getX_0", []))))
                Nil
            }
                False -> Nil
            }
            jr.set(l_x, jr.as_i(jr.mul(jr.rem(jr.get(l_index), jr.get_inherited(this, "TrueTypeFontUtil", "CELLS_PER_ROW")), l_cell_size)))
            jr.compound(fn() { jr.get(l_x) }, fn(jv) { jr.add(jv, jr.shr(l_cell_size, jr.JInt(1))) }, fn(jv) { jr.set(l_x, jv) })
            jr.compound(fn() { jr.get(l_x) }, fn(jv) { jr.sub(jv, jr.shr(jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "_characterWidth"), jr.get(l_index)), jr.JInt(1))) }, fn(jv) { jr.set(l_x, jv) })
            jr.set(l_y, jr.as_i(jr.neg(jr.shr(l_cell_size, jr.JInt(1)))))
            case jr.truth(jr.ge(jr.get(l_index), jr.get_inherited(this, "TrueTypeFontUtil", "CELLS_PER_ROW"))) {
                True -> {
                jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, l_cell_size) }, fn(jv) { jr.set(l_y, jv) })
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ge(jr.get(l_index), l_cells_per_row2)) {
                True -> {
                jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, l_cell_size) }, fn(jv) { jr.set(l_y, jv) })
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ge(jr.get(l_index), l_cells_per_row3)) {
                True -> {
                jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, l_cell_size) }, fn(jv) { jr.set(l_y, jv) })
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ge(jr.get(l_index), l_cells_per_row4)) {
                True -> {
                jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, l_cell_size) }, fn(jv) { jr.set(l_y, jv) })
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ge(jr.get(l_index), l_cells_per_row5)) {
                True -> {
                jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, l_cell_size) }, fn(jv) { jr.set(l_y, jv) })
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ge(jr.get(l_index), l_cells_per_row6)) {
                True -> {
                jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, l_cell_size) }, fn(jv) { jr.set(l_y, jv) })
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ge(jr.get(l_index), l_cells_per_row7)) {
                True -> {
                jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, l_cell_size) }, fn(jv) { jr.set(l_y, jv) })
                Nil
            }
                False -> Nil
            }
            jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, l_cell_size) }, fn(jv) { jr.set(l_y, jv) })
            jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.sub(jv, jr.shr(l_cell_size, jr.JInt(2))) }, fn(jv) { jr.set(l_y, jv) })
            jr.call(l_graphics, "drawChar_4", [jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "characterArray"), jr.JInt(0)), jr.get(l_x), jr.get(l_y), jr.JInt(0)])
            Nil
        })
            Nil
        }
    l_image
}

fn c1_m11__getfontwidths(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_filename, l_font_size] = jargs
    let l_font_size = jr.as_i(l_font_size)
        let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get_inherited(this, "TrueTypeFontUtil", "size")) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.aset(jr.get_inherited(this, "TrueTypeFontUtil", "characterArray"), jr.JInt(0), jr.call(jr.get_inherited(this, "TrueTypeFontUtil", "pattern"), "charAt_1", [jr.get(l_index)]))
            case jr.truth(jr.eq(jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "characterArray"), jr.JInt(0)), jr.JChar(32))) {
                True -> {
                jr.aset(jr.get_inherited(this, "TrueTypeFontUtil", "_characterWidth"), jr.get(l_index), jr.div(l_font_size, jr.JInt(4)))
                Nil
            }
                False -> {
                let l_short_pattern_index = jr.as_i(jr.call(jr.get_inherited(this, "TrueTypeFontUtil", "shortPattern"), "indexOf_1", [jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "characterArray"), jr.JInt(0))]))
                let l_w = jr.as_i(jr.add(jr.to_i(jr.div(jr.aget(jr.get_field(this, "widthFloatArray"), l_short_pattern_index), jr.JFloat(75.0))), jr.JInt(19)))
                jr.aset(jr.get_inherited(this, "TrueTypeFontUtil", "_characterWidth"), jr.get(l_index), l_w)
                case jr.truth(case jr.truth(jr.eq(jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "characterArray"), jr.JInt(0)), jr.JChar(46))) { True -> jr.JBool(True) False -> jr.eq(jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "characterArray"), jr.JInt(0)), jr.JChar(49)) }) {
                    True -> {
                    jr.compound(fn() { jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "_characterWidth"), jr.get(l_index)) }, fn(jv) { jr.add(jv, jr.JInt(4)) }, fn(jv) { jr.aset(jr.get_inherited(this, "TrueTypeFontUtil", "_characterWidth"), jr.get(l_index), jv) })
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(jr.ge(jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "characterArray"), jr.JInt(0)), jr.JChar(97))) { True -> jr.lt(jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "characterArray"), jr.JInt(0)), jr.JChar(107)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.compound(fn() { jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "_characterWidth"), jr.get(l_index)) }, fn(jv) { jr.sub(jv, jr.JInt(2)) }, fn(jv) { jr.aset(jr.get_inherited(this, "TrueTypeFontUtil", "_characterWidth"), jr.get(l_index), jv) })
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(jr.ge(jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "characterArray"), jr.JInt(0)), jr.JChar(107))) { True -> jr.lt(jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "characterArray"), jr.JInt(0)), jr.JChar(118)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.compound(fn() { jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "_characterWidth"), jr.get(l_index)) }, fn(jv) { jr.sub(jv, jr.JInt(4)) }, fn(jv) { jr.aset(jr.get_inherited(this, "TrueTypeFontUtil", "_characterWidth"), jr.get(l_index), jv) })
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(jr.ge(jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "characterArray"), jr.JInt(0)), jr.JChar(118))) { True -> jr.lt(jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "characterArray"), jr.JInt(0)), jr.JChar(122)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.compound(fn() { jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "_characterWidth"), jr.get(l_index)) }, fn(jv) { jr.sub(jv, jr.JInt(8)) }, fn(jv) { jr.aset(jr.get_inherited(this, "TrueTypeFontUtil", "_characterWidth"), jr.get(l_index), jv) })
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.eq(jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "characterArray"), jr.JInt(0)), jr.JChar(68))) {
                    True -> {
                    jr.compound(fn() { jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "_characterWidth"), jr.get(l_index)) }, fn(jv) { jr.sub(jv, jr.JInt(4)) }, fn(jv) { jr.aset(jr.get_inherited(this, "TrueTypeFontUtil", "_characterWidth"), jr.get(l_index), jv) })
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(jr.ge(jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "characterArray"), jr.JInt(0)), jr.JChar(65))) { True -> jr.le(jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "characterArray"), jr.JInt(0)), jr.JChar(90)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.compound(fn() { jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "_characterWidth"), jr.get(l_index)) }, fn(jv) { jr.sub(jv, jr.JInt(2)) }, fn(jv) { jr.aset(jr.get_inherited(this, "TrueTypeFontUtil", "_characterWidth"), jr.get(l_index), jv) })
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
            }
            jr.aset(jr.get_inherited(this, "TrueTypeFontUtil", "_characterWidth"), jr.get(l_index), jr.to_i(jr.mul(jr.aget(jr.get_inherited(this, "TrueTypeFontUtil", "_characterWidth"), jr.get(l_index)), jr.get_field(this, "widthScale"))))
            Nil
        })
            Nil
        }
    jr.get_inherited(this, "TrueTypeFontUtil", "_characterWidth")
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.super_init("TrueTypeFontUtilBase", this, [jr.JInt(2)])
        c1_jfields(this)
        case jr.truth(jr.call_static("AvianUtil", "isAvian_0", [])) {
            True -> {
            jr.set_field(this, "widthFloatArray", jr.array_of("F", [jr.JFloat(1504.0), jr.JFloat(967.0), jr.JFloat(527.0), jr.JFloat(961.0), jr.JFloat(957.0), jr.JFloat(1087.0), jr.JFloat(920.0), jr.JFloat(954.0), jr.JFloat(973.0), jr.JFloat(961.0), jr.JFloat(955.0), jr.JFloat(1296.0), jr.JFloat(1013.0), jr.JFloat(1106.0), jr.JFloat(1167.0), jr.JFloat(815.0), jr.JFloat(815.0), jr.JFloat(1216.0), jr.JFloat(1110.0), jr.JFloat(170.0), jr.JFloat(520.0), jr.JFloat(1056.0), jr.JFloat(815.0), jr.JFloat(1448.0), jr.JFloat(1142.0), jr.JFloat(1345.0), jr.JFloat(927.0), jr.JFloat(1345.0), jr.JFloat(1030.0), jr.JFloat(920.0), jr.JFloat(1096.0), jr.JFloat(1119.0), jr.JFloat(1219.0), jr.JFloat(1841.0), jr.JFloat(1166.0), jr.JFloat(1147.0), jr.JFloat(1005.0), jr.JFloat(879.0), jr.JFloat(965.0), jr.JFloat(792.0), jr.JFloat(964.0), jr.JFloat(927.0), jr.JFloat(753.0), jr.JFloat(1034.0), jr.JFloat(916.0), jr.JFloat(196.0), jr.JFloat(469.0), jr.JFloat(877.0), jr.JFloat(166.0), jr.JFloat(1563.0), jr.JFloat(916.0), jr.JFloat(1007.0), jr.JFloat(965.0), jr.JFloat(964.0), jr.JFloat(631.0), jr.JFloat(777.0), jr.JFloat(649.0), jr.JFloat(917.0), jr.JFloat(1026.0), jr.JFloat(1548.0), jr.JFloat(993.0), jr.JFloat(1028.0), jr.JFloat(795.0), jr.JFloat(241.0), jr.JFloat(798.0), jr.JFloat(241.0), jr.JFloat(905.0), jr.JFloat(1477.0), jr.JFloat(393.0), jr.JFloat(961.0), jr.JFloat(961.0), jr.JFloat(961.0), jr.JFloat(961.0), jr.JFloat(555.0), jr.JFloat(1029.0), jr.JFloat(1010.0), jr.JFloat(1378.0), jr.JFloat(952.0), jr.JFloat(952.0), jr.JFloat(952.0), jr.JFloat(952.0), jr.JFloat(463.0), jr.JFloat(463.0), jr.JFloat(926.0), jr.JFloat(961.0), jr.JFloat(491.0), jr.JFloat(930.0), jr.JFloat(457.0), jr.JFloat(457.0), jr.JFloat(644.0), jr.JFloat(643.0), jr.JFloat(326.0), jr.JFloat(186.0), jr.JFloat(1219.0), jr.JFloat(241.0), jr.JFloat(1599.0), jr.JFloat(961.0), jr.JFloat(302.0), jr.JFloat(711.0), jr.JFloat(961.0), jr.JFloat(961.0), jr.JFloat(710.0), jr.JFloat(141.0), jr.JFloat(1504.0), jr.JFloat(1504.0), jr.JFloat(1504.0), jr.JFloat(1504.0), jr.JFloat(1504.0), jr.JFloat(1504.0), jr.JFloat(1504.0), jr.JFloat(1504.0)]))
            Nil
        }
            False -> {
            jr.set_field(this, "widthFloatArray", jr.array_of("F", [jr.JFloat(1504.0), jr.JFloat(967.0), jr.JFloat(527.0), jr.JFloat(961.0), jr.JFloat(957.0), jr.JFloat(1087.0), jr.JFloat(920.0), jr.JFloat(954.0), jr.JFloat(973.0), jr.JFloat(961.0), jr.JFloat(955.0), jr.JFloat(1296.0), jr.JFloat(1013.0), jr.JFloat(1106.0), jr.JFloat(1167.0), jr.JFloat(815.0), jr.JFloat(815.0), jr.JFloat(1216.0), jr.JFloat(1110.0), jr.JFloat(170.0), jr.JFloat(520.0), jr.JFloat(1056.0), jr.JFloat(815.0), jr.JFloat(1448.0), jr.JFloat(1142.0), jr.JFloat(1345.0), jr.JFloat(927.0), jr.JFloat(1345.0), jr.JFloat(1030.0), jr.JFloat(920.0), jr.JFloat(1096.0), jr.JFloat(1119.0), jr.JFloat(1219.0), jr.JFloat(1841.0), jr.JFloat(1166.0), jr.JFloat(1147.0), jr.JFloat(1005.0), jr.JFloat(879.0), jr.JFloat(965.0), jr.JFloat(792.0), jr.JFloat(964.0), jr.JFloat(927.0), jr.JFloat(753.0), jr.JFloat(1034.0), jr.JFloat(916.0), jr.JFloat(196.0), jr.JFloat(469.0), jr.JFloat(877.0), jr.JFloat(166.0), jr.JFloat(1563.0), jr.JFloat(916.0), jr.JFloat(1007.0), jr.JFloat(965.0), jr.JFloat(964.0), jr.JFloat(631.0), jr.JFloat(777.0), jr.JFloat(649.0), jr.JFloat(917.0), jr.JFloat(1026.0), jr.JFloat(1548.0), jr.JFloat(993.0), jr.JFloat(1028.0), jr.JFloat(795.0), jr.JFloat(241.0), jr.JFloat(798.0), jr.JFloat(241.0), jr.JFloat(905.0), jr.JFloat(1477.0), jr.JFloat(393.0), jr.JFloat(961.0), jr.JFloat(555.0), jr.JFloat(1029.0), jr.JFloat(1010.0), jr.JFloat(1378.0), jr.JFloat(952.0), jr.JFloat(463.0), jr.JFloat(463.0), jr.JFloat(926.0), jr.JFloat(961.0), jr.JFloat(491.0), jr.JFloat(930.0), jr.JFloat(457.0), jr.JFloat(457.0), jr.JFloat(644.0), jr.JFloat(643.0), jr.JFloat(326.0), jr.JFloat(186.0), jr.JFloat(1219.0), jr.JFloat(241.0), jr.JFloat(1599.0), jr.JFloat(961.0), jr.JFloat(302.0), jr.JFloat(711.0), jr.JFloat(961.0), jr.JFloat(961.0), jr.JFloat(710.0), jr.JFloat(141.0), jr.JFloat(1504.0), jr.JFloat(1504.0)]))
            Nil
        }
        }
        jr.set_field(this, "widthScale", jr.as_f(case jr.truth(jr.eq(jr.get_inherited(this, "TrueTypeFontUtil", "scale"), jr.JInt(2))) { True -> jr.JFloat(1.2) False -> jr.JFloat(1.0) }))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "TrueTypeFontUtil",
        "org.allbinary.emulator.device.TrueTypeFontUtil",
        "TrueTypeFontUtilBase",
        [],
        False,
        [#("preResourceImageUtil", jr.JNull), #("widthFloatArray", jr.JNull), #("fontImage", jr.JNull), #("widthScale", jr.JFloat(0.0))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("getFontBitmapGL_4", ["GL10", "String", "int", "BasicColor"], False, c1_m8__getfontbitmapgl), 
            jr.Method("saveFontAtlasAsFile_0", [], False, c1_m9__savefontatlasasfile), 
            jr.Method("getFontBitmap_3", ["String", "int", "BasicColor"], False, c1_m10__getfontbitmap), 
            jr.Method("getFontWidths_2", ["String", "int"], False, c1_m11__getfontwidths), 
            jr.Method("jinit_0", [], False, c1_jinit7)],
        c1_jfields,
        c1_jclinit,
    )
}

