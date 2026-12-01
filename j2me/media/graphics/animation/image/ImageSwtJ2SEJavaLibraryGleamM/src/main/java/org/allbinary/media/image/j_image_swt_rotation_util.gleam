// Generated Code Do Not Modify
// package org.allbinary.media.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ImageSwtRotationUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "imageUtil", jr.call_static("ImageUtil", "getInstance_0", []))
    jr.set_field(this, "gameFeatureFactory", jr.call_static("GameFeatureFactory", "getInstance_0", []))
    jr.set_field(this, "features", jr.call_static("Features", "getInstance_0", []))
    jr.set_field(this, "NO_COPY", jr.JStr("SWT should not copy images after initial loading as the alpha is not honored"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ImageSwtRotationUtil", "instance", jr.new("ImageSwtRotationUtil", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ImageSwtRotationUtil", "instance")
}

fn c1_m10__getrotatedimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_buffered_image, l_total_angle] = jargs
    let l_total_angle = jr.as_i(l_total_angle)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "features"), "isFeature_1", [jr.get_field(jr.get_field(this, "gameFeatureFactory"), "POST_IMAGE_LOADING_MODIFICATION")]))) {
            True -> {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(this, "NO_COPY"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
            jr.ret(l_buffered_image)
            Nil
        }
            False -> Nil
        }
            jr.ret(l_buffered_image)
        jr.JNull
    })
}

fn c1_m11__getrotatedimage2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_buffered_image, l_new_buffered_image, l_gc, l_angle] = jargs
    let l_angle = jr.as_f(l_angle)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "features"), "isFeature_1", [jr.get_field(jr.get_field(this, "gameFeatureFactory"), "POST_IMAGE_LOADING_MODIFICATION")]))) {
            True -> {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(this, "NO_COPY"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
            jr.ret(l_buffered_image)
            Nil
        }
            False -> Nil
        }
            jr.ret(l_buffered_image)
        jr.JNull
    })
}

fn c1_m12__rotateimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_original_swt_image, l_new_swt_image, l_gc, l_total_angle] = jargs
    let l_total_angle = jr.as_i(l_total_angle)
    jr.call(this, "getRotatedImage2_4", [l_original_swt_image, l_new_swt_image, l_gc, l_total_angle])
}

fn c1_m13__getrotatedimageswt(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_buffered_image, l_new_swt_image, l_gc, l_total_angle] = jargs
    let l_total_angle = jr.as_i(l_total_angle)
    jr.call(this, "getRotatedImage2_4", [l_buffered_image, l_new_swt_image, l_gc, l_total_angle])
}

fn c1_m14__getrotatedimages(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_buffered_image, l_number_of_frames, l_total_angle] = jargs
    let l_number_of_frames = jr.as_i(l_number_of_frames)
    let l_total_angle = jr.as_i(l_total_angle)
        let l_buffered_image_array = jr.new_array("L", 1, [l_number_of_frames])
        let l_angle = jr.cell(jr.as_i(jr.JInt(0)))
        let l_size = jr.as_i(jr.alen(l_buffered_image_array))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_angle, jr.as_i(jr.mul(jr.div(l_total_angle, l_size), jr.get(l_index))))
            jr.aset(l_buffered_image_array, jr.get(l_index), jr.call(this, "getRotatedImage_2", [l_buffered_image, jr.get(l_angle)]))
            Nil
        })
            Nil
        }
    l_buffered_image_array
}

fn c1_m15__createspriteimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_buffered_image_array] = jargs
        let l_columns = jr.cell(jr.as_i(jr.JInt(9)))
        let l_rows = jr.cell(jr.as_i(jr.JInt(0)))
        let l_size = jr.as_i(jr.alen(l_buffered_image_array))
        case jr.truth(jr.lt(l_size, jr.get(l_columns))) {
            True -> {
            jr.set(l_columns, jr.as_i(l_size))
            Nil
        }
            False -> Nil
        }
        jr.set(l_rows, jr.as_i(jr.div(l_size, jr.get(l_columns))))
        case jr.truth(jr.ne(jr.rem(l_size, jr.get(l_columns)), jr.JInt(0))) {
            True -> {
            jr.incr(fn() { jr.get(l_rows) }, fn(jv) { jr.set(l_rows, jv) }, 1, True)
            Nil
        }
            False -> Nil
        }
        let l_first_buffered_image = jr.aget(l_buffered_image_array, jr.JInt(0))
        let l_image_data = jr.cell(jr.call(l_first_buffered_image, "getImageData_0", []))
        let l_buffered_image = jr.call(jr.get_field(this, "imageUtil"), "create_2", [jr.mul(jr.get_field(jr.get(l_image_data), "width"), jr.get(l_columns)), jr.mul(jr.get_field(jr.get(l_image_data), "height"), jr.get(l_rows))])
        let l_gc = jr.new("GC", [l_buffered_image])
        jr.call(l_gc, "setAntialias_1", [jr.get_static("SWT", "ON")])
        jr.call(l_gc, "setInterpolation_1", [jr.get_static("SWT", "HIGH")])
        let l_column_index = jr.cell(jr.as_i(jr.JInt(0)))
        let l_row_index = jr.cell(jr.as_i(jr.JInt(0)))
        let l_next_buffered_image = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            case jr.truth(case jr.truth(jr.ne(jr.div(jr.get(l_index), jr.JInt(9)), jr.JInt(0))) { True -> jr.eq(jr.rem(jr.get(l_index), jr.JInt(9)), jr.JInt(0)) False -> jr.JBool(False) }) {
                True -> {
                jr.incr(fn() { jr.get(l_row_index) }, fn(jv) { jr.set(l_row_index, jv) }, 1, True)
                jr.set(l_column_index, jr.as_i(jr.JInt(0)))
                Nil
            }
                False -> Nil
            }
            jr.set(l_next_buffered_image, jr.aget(l_buffered_image_array, jr.get(l_index)))
            jr.set(l_image_data, jr.call(jr.get(l_next_buffered_image), "getImageData_0", []))
            jr.call(l_gc, "drawImage_9", [l_buffered_image, jr.JInt(0), jr.JInt(0), jr.get_field(jr.call(l_buffered_image, "getBounds_0", []), "width"), jr.get_field(jr.call(l_buffered_image, "getBounds_0", []), "height"), jr.mul(jr.get_field(jr.get(l_image_data), "width"), jr.get(l_column_index)), jr.mul(jr.get_field(jr.get(l_image_data), "height"), jr.get(l_row_index)), jr.get_field(jr.get(l_image_data), "width"), jr.get_field(jr.get(l_image_data), "height")])
            jr.incr(fn() { jr.get(l_column_index) }, fn(jv) { jr.set(l_column_index, jv) }, 1, True)
            Nil
        })
            Nil
        }
        jr.call(l_gc, "dispose_0", [])
    l_buffered_image
}

fn c1_jinit9(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ImageSwtRotationUtil",
        "org.allbinary.media.image.ImageSwtRotationUtil",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("imageUtil", jr.JNull), #("gameFeatureFactory", jr.JNull), #("features", jr.JNull), #("NO_COPY", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("getRotatedImage_2", ["Image", "int"], False, c1_m10__getrotatedimage), 
            jr.Method("getRotatedImage2_4", ["Image", "Image", "GC", "float"], False, c1_m11__getrotatedimage2), 
            jr.Method("rotateImage_4", ["Image", "Image", "GC", "int"], False, c1_m12__rotateimage), 
            jr.Method("getRotatedImageSWT_4", ["Image", "Image", "GC", "int"], False, c1_m13__getrotatedimageswt), 
            jr.Method("getRotatedImages_3", ["Image", "int", "int"], False, c1_m14__getrotatedimages), 
            jr.Method("createSpriteImage_1", ["ImageArr"], False, c1_m15__createspriteimage), 
            jr.Method("jinit_0", [], False, c1_jinit9)],
        c1_jfields,
        c1_jclinit,
    )
}

