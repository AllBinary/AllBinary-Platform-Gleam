// Generated Code Do Not Modify
// package org.allbinary.media.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ImageModifierUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "imageCopyUtil", jr.call_static("ImageCopyUtil", "getInstance_0", []))
    jr.set_field(this, "features", jr.call_static("Features", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ImageModifierUtil", "instance", jr.new("ImageModifierUtil", []))
    jr.JNull
}

fn c1_m3__getinstanceorcreate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ImageModifierUtil", "instance")
}

fn c1_m6__setbasiccolorp(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_basic_color] = jargs
    jr.JNull
}

fn c1_m7__setcolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_unused_original_image, l_image, l_image_index, l_basic_color] = jargs
    let l_image_index = jr.as_i(l_image_index)
        let l_new_buffered_image = jr.cell(jr.JNull)
        case jr.truth(jr.call(l_image, "isMutable_0", [])) {
            True -> {
            let l_swt_image = l_image
            jr.set(l_new_buffered_image, jr.call(l_swt_image, "getImage_0", []))
            Nil
        }
            False -> {
            let l_swt_image = l_image
            jr.set(l_new_buffered_image, jr.call(l_swt_image, "getImage_0", []))
            Nil
        }
        }
        let l_r = jr.as_s(jr.get_field(l_basic_color, "red"))
        let l_g = jr.as_s(jr.get_field(l_basic_color, "green"))
        let l_b = jr.as_s(jr.get_field(l_basic_color, "blue"))
        let l_width = jr.as_i(jr.call(l_image, "getWidth_0", []))
        let l_height = jr.as_i(jr.call(l_image, "getHeight_0", []))
        let l_image_data = jr.call(jr.get(l_new_buffered_image), "getImageData_0", [])
        case jr.truth(jr.eq(jr.get_field(l_image_data, "depth"), jr.JInt(24))) {
            True -> {
            let l_rx = jr.cell(jr.as_i(jr.JInt(0)))
            let l_gx = jr.cell(jr.as_i(jr.JInt(0)))
            let l_bx = jr.cell(jr.as_i(jr.JInt(0)))
            let l_index3 = jr.cell(jr.as_i(jr.JInt(0)))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_width) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                {
                    let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_height) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                    jr.set(l_index3, jr.as_i(jr.add(jr.mul(jr.get(l_index2), jr.get_field(l_image_data, "bytesPerLine")), jr.mul(jr.get(l_index), jr.JInt(4)))))
                    jr.set(l_rx, jr.as_i(jr.shl(jr.band(jr.aget(jr.get_field(l_image_data, "data"), jr.get(l_index3)), jr.JInt(jr.wrap_i(0xFF))), jr.JInt(16))))
                    jr.set(l_gx, jr.as_i(jr.shl(jr.band(jr.aget(jr.get_field(l_image_data, "data"), jr.add(jr.get(l_index3), jr.JInt(1))), jr.JInt(jr.wrap_i(0xFF))), jr.JInt(8))))
                    jr.set(l_bx, jr.as_i(jr.band(jr.aget(jr.get_field(l_image_data, "data"), jr.add(jr.get(l_index3), jr.JInt(2))), jr.JInt(jr.wrap_i(0xFF)))))
                    case jr.truth(case jr.truth(case jr.truth(jr.ne(jr.get(l_rx), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ne(jr.get(l_gx), jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ne(jr.get(l_bx), jr.JInt(0)) }) {
                        True -> {
                        jr.aset(jr.get_field(l_image_data, "data"), jr.get(l_index3), jr.to_b(l_r))
                        jr.aset(jr.get_field(l_image_data, "data"), jr.add(jr.get(l_index3), jr.JInt(1)), jr.to_b(l_g))
                        jr.aset(jr.get_field(l_image_data, "data"), jr.add(jr.get(l_index3), jr.JInt(2)), jr.to_b(l_b))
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
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m8__changecolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_unused_original_image, l_image, l_image_index, l_basic_color] = jargs
    let l_image_index = jr.as_i(l_image_index)
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "features"), "isFeature_1", [jr.get_field(jr.call_static("OpenGLFeatureFactory", "getInstance_0", []), "OPENGL")])) {
            True -> {
            case jr.truth(jr.ge(jr.call(l_image, "getType_0", []), jr.get_static("OpenGLESImage", "TYPE"))) {
                True -> {
                let l_open_g_l_e_s_image = jr.call_static("SwtOpenGLESImageBridge", "getOpenGLESImage_1", [l_image])
                jr.set_field(l_open_g_l_e_s_image, "imageProcessor", jr.call_static("ModifierOpenGLESImageProcessor", "getInstance_0", []))
                jr.set_field(jr.get_field(l_open_g_l_e_s_image, "openGLESImageProperties"), "redf", jr.as_f(jr.call(l_basic_color, "getRedComponent_0", [])))
                jr.set_field(jr.get_field(l_open_g_l_e_s_image, "openGLESImageProperties"), "greenf", jr.as_f(jr.call(l_basic_color, "getGreenComponent_0", [])))
                jr.set_field(jr.get_field(l_open_g_l_e_s_image, "openGLESImageProperties"), "bluef", jr.as_f(jr.call(l_basic_color, "getBlueComponent_0", [])))
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            let l_new_buffered_image = jr.cell(jr.JNull)
            case jr.truth(jr.call(l_image, "isMutable_0", [])) {
            True -> {
            let l_swt_image = l_image
            jr.set(l_new_buffered_image, jr.call(l_swt_image, "getImage_0", []))
            Nil
        }
            False -> {
            let l_swt_image = l_image
            jr.set(l_new_buffered_image, jr.call(l_swt_image, "getImage_0", []))
            Nil
        }
        }
            let l__m_a_x = jr.as_f(jr.JFloat(255.0))
            let l_r = jr.as_f(jr.div(jr.to_f(jr.get_field(l_basic_color, "red")), l__m_a_x))
            let l_g = jr.as_f(jr.div(jr.to_f(jr.get_field(l_basic_color, "green")), l__m_a_x))
            let l_b = jr.as_f(jr.div(jr.to_f(jr.get_field(l_basic_color, "blue")), l__m_a_x))
            let l_rx = jr.cell(jr.as_i(jr.JInt(0)))
            let l_gx = jr.cell(jr.as_i(jr.JInt(0)))
            let l_bx = jr.cell(jr.as_i(jr.JInt(0)))
            let l_image_data = jr.call(jr.get(l_new_buffered_image), "getImageData_0", [])
            case jr.truth(jr.eq(jr.get_field(l_image_data, "depth"), jr.JInt(24))) {
            True -> {
            let l_size = jr.as_i(jr.alen(jr.get_field(l_image_data, "data")))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.compound(fn() { jr.get(l_index) }, fn(jv) { jr.add(jv, jr.JInt(4)) }, fn(jv) { jr.set(l_index, jv) }) Nil }, fn() {
                jr.set(l_rx, jr.as_i(jr.shl(jr.band(jr.aget(jr.get_field(l_image_data, "data"), jr.get(l_index)), jr.JInt(jr.wrap_i(0xFF))), jr.JInt(16))))
                jr.set(l_gx, jr.as_i(jr.shl(jr.band(jr.aget(jr.get_field(l_image_data, "data"), jr.add(jr.get(l_index), jr.JInt(1))), jr.JInt(jr.wrap_i(0xFF))), jr.JInt(8))))
                jr.set(l_bx, jr.as_i(jr.band(jr.aget(jr.get_field(l_image_data, "data"), jr.add(jr.get(l_index), jr.JInt(2))), jr.JInt(jr.wrap_i(0xFF)))))
                jr.set(l_rx, jr.as_i(jr.to_i(jr.mul(jr.get(l_rx), l_r))))
                jr.set(l_gx, jr.as_i(jr.to_i(jr.mul(jr.get(l_gx), l_g))))
                jr.set(l_bx, jr.as_i(jr.to_i(jr.mul(jr.get(l_bx), l_b))))
                jr.aset(jr.get_field(l_image_data, "data"), jr.get(l_index), jr.to_b(jr.get(l_rx)))
                jr.aset(jr.get_field(l_image_data, "data"), jr.add(jr.get(l_index), jr.JInt(1)), jr.to_b(jr.get(l_gx)))
                jr.aset(jr.get_field(l_image_data, "data"), jr.add(jr.get(l_index), jr.JInt(2)), jr.to_b(jr.get(l_bx)))
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m9__setalpha(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_unused_original_image, l_image, l_image_index, l_alpha_int] = jargs
    let l_image_index = jr.as_i(l_image_index)
    let l_alpha_int = jr.as_i(l_alpha_int)
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "features"), "isFeature_1", [jr.get_field(jr.call_static("OpenGLFeatureFactory", "getInstance_0", []), "OPENGL")])) {
            True -> {
            case jr.truth(jr.ge(jr.call(l_image, "getType_0", []), jr.get_static("OpenGLESImage", "TYPE"))) {
                True -> {
                let l_open_g_l_e_s_image = jr.call_static("SwtOpenGLESImageBridge", "getOpenGLESImage_1", [l_image])
                jr.set_field(l_open_g_l_e_s_image, "imageProcessor", jr.call_static("ModifierOpenGLESImageProcessor", "getInstance_0", []))
                jr.set_field(jr.get_field(l_open_g_l_e_s_image, "openGLESImageProperties"), "alphaf", jr.as_f(jr.div(jr.to_f(l_alpha_int), jr.JFloat(255.0))))
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            jr.call(this, "setAlphaSWT_2", [l_image, l_alpha_int])
        jr.JNull
    })
}

fn c1_m10__setalphaswt(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image, l_alpha_int] = jargs
    let l_alpha_int = jr.as_i(l_alpha_int)
        let l_alpha = jr.as_b(jr.to_b(l_alpha_int))
        let l_new_buffered_image = jr.cell(jr.JNull)
        case jr.truth(jr.call(l_image, "isMutable_0", [])) {
            True -> {
            let l_swt_image = l_image
            jr.set(l_new_buffered_image, jr.call(l_swt_image, "getImage_0", []))
            Nil
        }
            False -> {
            let l_swt_image = l_image
            jr.set(l_new_buffered_image, jr.call(l_swt_image, "getImage_0", []))
            Nil
        }
        }
        jr.set_field(jr.call(jr.get(l_new_buffered_image), "getImageData_0", []), "alpha", l_alpha)
    jr.JNull
}

fn c1_m11__getimagearray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_original_image_array] = jargs
    jr.method(fn() {
            jr.try_catch(fn() {
            let l_new_image_array = jr.new_array("L", 1, [jr.alen(l_original_image_array)])
            let l_size = jr.as_i(jr.alen(l_new_image_array))
            let l_original_image = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l_original_image, jr.aget(l_original_image_array, jr.get(l_index)))
                let l_image = jr.call(jr.get_field(this, "imageCopyUtil"), "createImage_1", [jr.get(l_original_image)])
                jr.aset(l_new_image_array, jr.get(l_index), l_image)
                Nil
            })
                Nil
            }
            jr.ret(l_new_image_array)
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call_static("PreLogUtil", "putOE_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.JStr("getImageArray"), l_e])
            jr.ret(l_original_image_array)
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_m12__handleimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image_array, l_index, l_image] = jargs
    let l_index = jr.as_i(l_index)
    jr.JNull
}

fn c1_m13__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ImageModifierUtil",
        "org.allbinary.media.image.ImageModifierUtil",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("imageCopyUtil", jr.JNull), #("features", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstanceOrCreate_0", [], True, c1_m3__getinstanceorcreate), 
            jr.Method("setBasicColorP_1", ["BasicColor"], False, c1_m6__setbasiccolorp), 
            jr.Method("setColor_4", ["MidpImage", "MidpImage", "int", "BasicColor"], False, c1_m7__setcolor), 
            jr.Method("changeColor_4", ["MidpImage", "MidpImage", "int", "BasicColor"], False, c1_m8__changecolor), 
            jr.Method("setAlpha_4", ["MidpImage", "MidpImage", "int", "int"], False, c1_m9__setalpha), 
            jr.Method("setAlphaSWT_2", ["MidpImage", "int"], False, c1_m10__setalphaswt), 
            jr.Method("getImageArray_1", ["MidpImageArr"], False, c1_m11__getimagearray), 
            jr.Method("handleImage_3", ["MidpImageArr", "int", "MidpImage"], False, c1_m12__handleimage), 
            jr.Method("reset_0", [], False, c1_m13__reset), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

