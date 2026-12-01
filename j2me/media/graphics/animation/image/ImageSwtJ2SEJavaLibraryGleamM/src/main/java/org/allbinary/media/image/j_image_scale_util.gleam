// Generated Code Do Not Modify
// package org.allbinary.media.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ImageScaleUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "imageCopyUtil", jr.call_static("ImageCopyUtil", "getInstance_0", []))
    jr.set_field(this, "gameFeatureFactory", jr.call_static("GameFeatureFactory", "getInstance_0", []))
    jr.set_field(this, "features", jr.call_static("Features", "getInstance_0", []))
    jr.set_field(this, "NO_COPY", jr.JStr("SWT should not copy images after initial loading as the alpha is not honored"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ImageScaleUtil", "instance", jr.new("ImageScaleUtil", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ImageScaleUtil", "instance")
}

fn c1_m10__createimage2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image_cache, l_original_image, l_scale_nominator_x, l_scale_denominator_x, l_scale_nominator_y, l_scale_denominator_y, l_cached] = jargs
    let l_scale_nominator_x = jr.as_f(l_scale_nominator_x)
    let l_scale_denominator_x = jr.as_f(l_scale_denominator_x)
    let l_scale_nominator_y = jr.as_f(l_scale_nominator_y)
    let l_scale_denominator_y = jr.as_f(l_scale_denominator_y)
    jr.call(this, "createImage3_8", [l_image_cache, l_original_image, l_scale_nominator_x, l_scale_denominator_x, l_scale_nominator_y, l_scale_denominator_y, l_cached, jr.JBool(True)])
}

fn c1_m11__createimage3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image_cache, l_original_image, l_scale_nominator_x, l_scale_denominator_x, l_scale_nominator_y, l_scale_denominator_y, l_cached, l_mutable] = jargs
    let l_scale_nominator_x = jr.as_f(l_scale_nominator_x)
    let l_scale_denominator_x = jr.as_f(l_scale_denominator_x)
    let l_scale_nominator_y = jr.as_f(l_scale_nominator_y)
    let l_scale_denominator_y = jr.as_f(l_scale_denominator_y)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "features"), "isFeature_1", [jr.get_field(jr.get_field(this, "gameFeatureFactory"), "POST_IMAGE_LOADING_MODIFICATION")]))) {
            True -> {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(this, "NO_COPY"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
            jr.ret(l_original_image)
            Nil
        }
            False -> Nil
        }
            let l_width = jr.as_i(jr.call(l_original_image, "getWidth_0", []))
            let l_height = jr.as_i(jr.call(l_original_image, "getHeight_0", []))
            let l_scale_x = jr.as_f(jr.div(l_scale_nominator_x, l_scale_denominator_x))
            let l_scale_y = jr.as_f(jr.div(l_scale_nominator_y, l_scale_denominator_y))
            let l_scaled_image = jr.call(jr.get_field(this, "imageCopyUtil"), "createImageWH_4", [l_original_image, jr.to_i(jr.mul(l_scale_x, jr.to_f(l_width))), jr.to_i(jr.mul(l_scale_y, jr.to_f(l_height))), l_mutable])
            jr.ret(l_scaled_image)
        jr.JNull
    })
}

fn c1_m12__scale2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_original_image, l_original_image_array, l_ximage_to_show_array, l_unused, l_scale_x, l_scale_y, l_max_scale_x, l_max_scale_y] = jargs
    let l_unused = jr.as_i(l_unused)
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
    let l_max_scale_x = jr.as_f(l_max_scale_x)
    let l_max_scale_y = jr.as_f(l_max_scale_y)
        jr.call(this, "scale_9", [l_original_image, l_original_image_array, l_ximage_to_show_array, l_unused, l_scale_x, l_scale_y, l_max_scale_x, l_max_scale_y, jr.JBool(True)])
    jr.JNull
}

fn c1_m13__scale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_original_image, l_original_image_array, l_ximage_to_show_array, l_unused, l_scale_x, l_scale_y, l_max_scale_x, l_max_scale_y, l_mutable] = jargs
    let l_unused = jr.as_i(l_unused)
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
    let l_max_scale_x = jr.as_f(l_max_scale_x)
    let l_max_scale_y = jr.as_f(l_max_scale_y)
        let l_width = jr.as_i(jr.call(l_original_image, "getWidth_0", []))
        let l_height = jr.as_i(jr.call(l_original_image, "getHeight_0", []))
        let l_scaled_image = jr.call(jr.get_field(this, "imageCopyUtil"), "createImageWH_4", [l_original_image, jr.to_i(jr.mul(l_scale_x, jr.to_f(l_width))), jr.to_i(jr.mul(l_scale_y, jr.to_f(l_height))), l_mutable])
        jr.aset(l_original_image_array, jr.JInt(0), l_scaled_image)
    jr.JNull
}

fn c1_jinit9(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ImageScaleUtil",
        "org.allbinary.media.image.ImageScaleUtil",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("imageCopyUtil", jr.JNull), #("gameFeatureFactory", jr.JNull), #("features", jr.JNull), #("NO_COPY", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("createImage2_7", ["ImageCache", "MidpImage", "float", "float", "float", "float", "boolean"], False, c1_m10__createimage2), 
            jr.Method("createImage3_8", ["ImageCache", "MidpImage", "float", "float", "float", "float", "boolean", "boolean"], False, c1_m11__createimage3), 
            jr.Method("scale2_8", ["MidpImage", "MidpImageArr", "MidpImageArr", "int", "float", "float", "float", "float"], False, c1_m12__scale2), 
            jr.Method("scale_9", ["MidpImage", "MidpImageArr", "MidpImageArr", "int", "float", "float", "float", "float", "boolean"], False, c1_m13__scale), 
            jr.Method("jinit_0", [], False, c1_jinit9)],
        c1_jfields,
        c1_jclinit,
    )
}

