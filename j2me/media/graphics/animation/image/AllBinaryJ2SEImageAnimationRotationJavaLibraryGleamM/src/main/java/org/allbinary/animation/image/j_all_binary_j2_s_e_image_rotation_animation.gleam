// Generated Code Do Not Modify
// package org.allbinary.animation.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class AllBinaryJ2SEImageRotationAnimation

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "imageRotationUtil", jr.call_static("ImageRotationUtil", "getInstance_0", []))
    jr.set_field(this, "imageModifierUtil", jr.call_static("ImageModifierUtil", "getInstanceOrCreate_0", []))
    jr.set_field(this, "originalImageArray", jr.new_array("L", 1, [jr.JInt(1)]))
    jr.set_field(this, "twoImages", jr.new_array("L", 1, [jr.JInt(2)]))
    jr.set_field(this, "lastScaleX", jr.as_f(jr.JFloat(1.0)))
    jr.set_field(this, "lastScaleY", jr.as_f(jr.JFloat(1.0)))
    jr.set_field(this, "scaleX", jr.as_f(jr.JFloat(1.0)))
    jr.set_field(this, "scaleY", jr.as_f(jr.JFloat(1.0)))
    jr.set_field(this, "alphaProcessor", jr.call_static("ModifierBaseProcessor", "getInstance_0", []))
    jr.set_field(this, "setColorProcessor", jr.call_static("ModifierBaseProcessor", "getInstance_0", []))
    jr.set_field(this, "changeColorProcessor", jr.call_static("ModifierBaseProcessor", "getInstance_0", []))
    jr.set_field(this, "scaleProcessor", jr.call_static("ScaleProcessor", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m19__setbasiccolorp(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_basic_color] = jargs
        let l_changed = jr.cell(jr.JBool(False))
        case jr.truth(case jr.truth(jr.eq(jr.call_inherited(this, "AllBinaryJ2SEImageRotationAnimation", "getBasicColorP_0", []), jr.JNull)) { True -> jr.JBool(True) False -> jr.ne(jr.call(jr.call_inherited(this, "AllBinaryJ2SEImageRotationAnimation", "getBasicColorP_0", []), "intValue_0", []), jr.call(l_basic_color, "intValue_0", [])) }) {
            True -> {
            jr.set(l_changed, jr.JBool(True))
            Nil
        }
            False -> Nil
        }
        jr.call_super("ImageBaseRotationAnimation", this, "setBasicColorP_1", [l_basic_color])
        case jr.truth(jr.get(l_changed)) {
            True -> {
            jr.set_field(this, "setColorProcessor", jr.call_static("SetColorProcessor", "getInstance_0", []))
            jr.call(this, "updateImage_0", [])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m20__changebasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_basic_color] = jargs
        let l_changed = jr.cell(jr.JBool(False))
        case jr.truth(case jr.truth(jr.eq(jr.call_inherited(this, "AllBinaryJ2SEImageRotationAnimation", "getChangeBasicColor_0", []), jr.JNull)) { True -> jr.JBool(True) False -> jr.ne(jr.call(jr.call_inherited(this, "AllBinaryJ2SEImageRotationAnimation", "getChangeBasicColor_0", []), "intValue_0", []), jr.call(l_basic_color, "intValue_0", [])) }) {
            True -> {
            jr.set(l_changed, jr.JBool(True))
            Nil
        }
            False -> Nil
        }
        jr.call_super("ImageBaseRotationAnimation", this, "changeBasicColor_1", [l_basic_color])
        case jr.truth(jr.get(l_changed)) {
            True -> {
            jr.set_field(this, "changeColorProcessor", jr.call_static("ChangeColorProcessor", "getInstance_0", []))
            jr.call(this, "updateImage_0", [])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m21__setalpha(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_alpha] = jargs
    let l_alpha = jr.as_i(l_alpha)
        let l_changed = jr.cell(jr.JBool(False))
        case jr.truth(jr.ne(jr.get_inherited(this, "AllBinaryJ2SEImageRotationAnimation", "alphaP"), l_alpha)) {
            True -> {
            jr.set(l_changed, jr.JBool(True))
            Nil
        }
            False -> Nil
        }
        jr.call_super("ImageBaseRotationAnimation", this, "setAlpha_1", [l_alpha])
        case jr.truth(jr.get(l_changed)) {
            True -> {
            jr.set_field(this, "alphaProcessor", jr.call_static("AlphaProcessor", "getInstance_0", []))
            jr.call(this, "updateImage_0", [])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m22__setscale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scale_x, l_scale_y] = jargs
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
        jr.set_field(this, "scaleX", jr.as_f(l_scale_x))
        jr.set_field(this, "scaleY", jr.as_f(l_scale_y))
        case jr.truth(case jr.truth(jr.ne(jr.get_field(this, "scaleX"), jr.get_field(this, "lastScaleX"))) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(this, "scaleY"), jr.get_field(this, "lastScaleY")) }) {
            True -> {
            jr.call(jr.get_field(this, "scaleProcessor"), "update_8", [jr.get_field(this, "realOriginalImage"), jr.get_field(this, "originalImageArray"), jr.get_field(this, "twoImages"), jr.get_field(this, "bufferedImageIndex"), jr.get_field(this, "scaleX"), jr.get_field(this, "scaleY"), jr.get_field(this, "maxScaleX"), jr.get_field(this, "maxScaleY")])
            jr.call(this, "updateImage_0", [])
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "lastScaleX", jr.as_f(jr.get_field(this, "scaleX")))
        jr.set_field(this, "lastScaleY", jr.as_f(jr.get_field(this, "scaleY")))
    jr.JNull
}

fn c1_m23__setmaxscale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_max_scale_x, l_max_scale_y] = jargs
    let l_max_scale_x = jr.as_f(l_max_scale_x)
    let l_max_scale_y = jr.as_f(l_max_scale_y)
        jr.set_field(this, "maxScaleX", jr.as_f(l_max_scale_x))
        jr.set_field(this, "maxScaleY", jr.as_f(l_max_scale_y))
        jr.call(jr.get_field(this, "scaleProcessor"), "update_8", [jr.get_field(this, "realOriginalImage"), jr.get_field(this, "originalImageArray"), jr.get_field(this, "twoImages"), jr.get_field(this, "bufferedImageIndex"), jr.get_field(this, "scaleX"), jr.get_field(this, "scaleY"), jr.get_field(this, "maxScaleX"), jr.get_field(this, "maxScaleY")])
        jr.call(this, "updateImage_0", [])
    jr.JNull
}

fn c1_m24__nextrotation(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_super("ImageBaseRotationAnimation", this, "nextRotation_0", [])
        jr.call(this, "updateImage_0", [])
    jr.JNull
}

fn c1_m25__previousrotation(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_super("ImageBaseRotationAnimation", this, "previousRotation_0", [])
        jr.call(this, "updateImage_0", [])
    jr.JNull
}

fn c1_m26__updateimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "imageRotationUtil"), "rotateImage_3", [jr.aget(jr.get_field(this, "originalImageArray"), jr.JInt(0)), jr.aget(jr.get_field(this, "twoImages"), jr.get_field(this, "bufferedImageIndex")), jr.add(jr.call(jr.get_inherited(this, "AllBinaryJ2SEImageRotationAnimation", "angleInfo"), "getAngle_0", []), jr.JInt(90))])
        jr.call(jr.get_field(this, "alphaProcessor"), "updateAlpha_5", [jr.get_field(this, "imageModifierUtil"), jr.get_static("NullImage", "NULL_IMAGE"), jr.aget(jr.get_field(this, "twoImages"), jr.get_field(this, "bufferedImageIndex")), jr.JInt(0), jr.get_inherited(this, "AllBinaryJ2SEImageRotationAnimation", "alphaP")])
        jr.call(jr.get_field(this, "setColorProcessor"), "updateColor_5", [jr.get_field(this, "imageModifierUtil"), jr.get_static("NullImage", "NULL_IMAGE"), jr.aget(jr.get_field(this, "twoImages"), jr.get_field(this, "bufferedImageIndex")), jr.JInt(0), jr.get_inherited(this, "AllBinaryJ2SEImageRotationAnimation", "basicColor")])
        jr.call(jr.get_field(this, "changeColorProcessor"), "updateColor_5", [jr.get_field(this, "imageModifierUtil"), jr.get_static("NullImage", "NULL_IMAGE"), jr.aget(jr.get_field(this, "twoImages"), jr.get_field(this, "bufferedImageIndex")), jr.JInt(0), jr.get_inherited(this, "AllBinaryJ2SEImageRotationAnimation", "changeBasicColorP")])
        jr.call(this, "swap_0", [])
    jr.JNull
}

fn c1_m27__setframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
        jr.call_super("ImageBaseRotationAnimation", this, "setFrame_1", [l_index])
        jr.call(this, "updateImage_0", [])
    jr.JNull
}

fn c1_m28__swap(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "imageToShow", jr.aget(jr.get_field(this, "twoImages"), jr.get_field(this, "bufferedImageIndex")))
        case jr.truth(jr.eq(jr.get_field(this, "bufferedImageIndex"), jr.JInt(0))) {
            True -> {
            jr.set_field(this, "bufferedImageIndex", jr.as_i(jr.JInt(1)))
            Nil
        }
            False -> {
            jr.set_field(this, "bufferedImageIndex", jr.as_i(jr.JInt(0)))
            Nil
        }
        }
    jr.JNull
}

fn c1_m29__paintxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.call(l_graphics, "drawImage_4", [jr.get_field(this, "imageToShow"), l_x, l_y, jr.get_inherited(this, "AllBinaryJ2SEImageRotationAnimation", "anchor")])
    jr.JNull
}

fn c1_m30__close(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_super("ImageBaseRotationAnimation", this, "close_0", [])
        let l_disposal_util = jr.call_static("DisposalUtil", "getInstance_0", [])
        let l_size2 = jr.as_i(jr.alen(jr.get_field(this, "twoImages")))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(l_disposal_util, "disposeImage_1", [jr.aget(jr.get_field(this, "twoImages"), jr.get(l_index))])
            Nil
        })
            Nil
        }
        let l_size = jr.as_i(jr.alen(jr.get_field(this, "originalImageArray")))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(l_disposal_util, "disposeImage_1", [jr.aget(jr.get_field(this, "originalImageArray"), jr.get(l_index))])
            Nil
        })
            Nil
        }
        jr.call(l_disposal_util, "disposeImage_1", [jr.get_field(this, "realOriginalImage")])
        jr.call(l_disposal_util, "disposeImage_1", [jr.get_field(this, "imageToShow")])
    jr.JNull
}

fn c1_m31__finalize(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_super("ImageBaseRotationAnimation", this, "finalize_0", [])
        let l_disposal_util = jr.call_static("DisposalUtil", "getInstance_0", [])
        let l_size2 = jr.as_i(jr.alen(jr.get_field(this, "twoImages")))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(l_disposal_util, "disposeImage_1", [jr.aget(jr.get_field(this, "twoImages"), jr.get(l_index))])
            Nil
        })
            Nil
        }
        let l_size = jr.as_i(jr.alen(jr.get_field(this, "originalImageArray")))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(l_disposal_util, "disposeImage_1", [jr.aget(jr.get_field(this, "originalImageArray"), jr.get(l_index))])
            Nil
        })
            Nil
        }
        jr.call(l_disposal_util, "disposeImage_1", [jr.get_field(this, "realOriginalImage")])
        jr.call(l_disposal_util, "disposeImage_1", [jr.get_field(this, "imageToShow")])
    jr.JNull
}

fn c1_jinit18(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_original_image, l_image, l_angle_info, l_total_angle, l_animation_behavior] = jargs
    let l_total_angle = jr.as_s(l_total_angle)
        jr.super_init("ImageBaseRotationAnimation", this, [l_image, l_angle_info, l_total_angle, l_animation_behavior])
        c1_jfields(this)
        jr.set_field(this, "realOriginalImage", l_original_image)
        jr.aset(jr.get_field(this, "originalImageArray"), jr.JInt(0), l_original_image)
        jr.set_field(this, "imageToShow", l_image)
        jr.aset(jr.get_field(this, "twoImages"), jr.JInt(0), l_image)
        jr.aset(jr.get_field(this, "twoImages"), jr.JInt(1), jr.call(jr.call_static("ImageCopyUtil", "getInstance_0", []), "createImageForRotation_1", [l_image]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "AllBinaryJ2SEImageRotationAnimation",
        "org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimation",
        "ImageBaseRotationAnimation",
        [],
        False,
        [#("imageRotationUtil", jr.JNull), #("imageModifierUtil", jr.JNull), #("realOriginalImage", jr.JNull), #("originalImageArray", jr.JNull), #("twoImages", jr.JNull), #("imageToShow", jr.JNull), #("bufferedImageIndex", jr.JInt(0)), #("lastScaleX", jr.JFloat(0.0)), #("lastScaleY", jr.JFloat(0.0)), #("scaleX", jr.JFloat(0.0)), #("scaleY", jr.JFloat(0.0)), #("maxScaleX", jr.JFloat(0.0)), #("maxScaleY", jr.JFloat(0.0)), #("alphaProcessor", jr.JNull), #("setColorProcessor", jr.JNull), #("changeColorProcessor", jr.JNull), #("scaleProcessor", jr.JNull)],
        [],
        [
            jr.Method("setBasicColorP_1", ["BasicColor"], False, c1_m19__setbasiccolorp), 
            jr.Method("changeBasicColor_1", ["BasicColor"], False, c1_m20__changebasiccolor), 
            jr.Method("setAlpha_1", ["int"], False, c1_m21__setalpha), 
            jr.Method("setScale_2", ["float", "float"], False, c1_m22__setscale), 
            jr.Method("setMaxScale_2", ["float", "float"], False, c1_m23__setmaxscale), 
            jr.Method("nextRotation_0", [], False, c1_m24__nextrotation), 
            jr.Method("previousRotation_0", [], False, c1_m25__previousrotation), 
            jr.Method("updateImage_0", [], False, c1_m26__updateimage), 
            jr.Method("setFrame_1", ["int"], False, c1_m27__setframe), 
            jr.Method("swap_0", [], False, c1_m28__swap), 
            jr.Method("paintXY_3", ["Graphics", "int", "int"], False, c1_m29__paintxy), 
            jr.Method("close_0", [], False, c1_m30__close), 
            jr.Method("finalize_0", [], False, c1_m31__finalize), 
            jr.Method("jinit_5", ["MidpImage", "MidpImage", "AngleInfo", "short", "AnimationBehavior"], False, c1_jinit18)],
        c1_jfields,
        c1_jclinit,
    )
}

