// Generated Code Do Not Modify
// package org.allbinary.media.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class ImageUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "commonSeps", jr.call_static("CommonSeps", "getInstance_0", []))
    jr.set_field(this, "IIOIMAGE_POOL_NAME", jr.JStr("IIOIMAGE_POOL_NAME"))
    jr.set_field(this, "CREATE_BUFFERED_IMAGE", jr.JStr("createBufferedImage"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ImageUtil", "instance", jr.new("ImageUtil", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ImageUtil", "instance")
}

fn c1_m9__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        let l_display = jr.call(jr.get_static("BareMain", "shell"), "getDisplay_0", [])
    jr.new("Image", [l_display, l_width, l_height])
}

fn c1_m10__createbufferedimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_buffered_image_array, l_percent, l_scale] = jargs
    let l_percent = jr.as_i(l_percent)
        let l_size = jr.as_i(jr.alen(l_buffered_image_array))
        let l_scaled_buffered_image_array = jr.new_array("L", 1, [l_size])
        let l_buffered_image = jr.cell(jr.JNull)
        let l_image_data = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_buffered_image, jr.aget(l_buffered_image_array, jr.get(l_index)))
            jr.set(l_image_data, jr.call(jr.get(l_buffered_image), "getImageData_0", []))
            let l_new_width = jr.as_i(jr.to_i(jr.div(jr.mul(jr.get_field(jr.get(l_image_data), "width"), l_percent), jr.JInt(100))))
            let l_new_height = jr.as_i(jr.to_i(jr.div(jr.mul(jr.get_field(jr.get(l_image_data), "height"), l_percent), jr.JInt(100))))
            jr.aset(l_scaled_buffered_image_array, jr.get(l_index), jr.call(this, "createBufferedImage5_4", [jr.get(l_buffered_image), l_new_width, l_new_height, l_scale]))
            Nil
        })
            Nil
        }
    l_scaled_buffered_image_array
}

fn c1_m11__createbufferedimage2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_buffered_image_array, l_percent, l_scale] = jargs
    let l_percent = jr.as_f(l_percent)
        let l_size = jr.as_i(jr.alen(l_buffered_image_array))
        let l_scaled_buffered_image_array = jr.new_array("L", 1, [l_size])
        let l_buffered_image = jr.cell(jr.JNull)
        let l_image_data = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_buffered_image, jr.aget(l_buffered_image_array, jr.get(l_index)))
            jr.set(l_image_data, jr.call(jr.get(l_buffered_image), "getImageData_0", []))
            let l_new_width = jr.as_i(jr.to_i(jr.mul(jr.get_field(jr.get(l_image_data), "width"), l_percent)))
            let l_new_height = jr.as_i(jr.to_i(jr.mul(jr.get_field(jr.get(l_image_data), "height"), l_percent)))
            jr.aset(l_scaled_buffered_image_array, jr.get(l_index), jr.call(this, "createBufferedImage5_4", [jr.get(l_buffered_image), l_new_width, l_new_height, l_scale]))
            Nil
        })
            Nil
        }
    l_scaled_buffered_image_array
}

fn c1_m12__createbufferedimage3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_buffered_image_array, l_width, l_height, l_scale] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        let l_size = jr.as_i(jr.alen(l_buffered_image_array))
        let l_scaled_buffered_image_array = jr.new_array("L", 1, [l_size])
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.aset(l_scaled_buffered_image_array, jr.get(l_index), jr.call(this, "createBufferedImage5_4", [jr.aget(l_buffered_image_array, jr.get(l_index)), l_width, l_height, l_scale]))
            Nil
        })
            Nil
        }
    l_scaled_buffered_image_array
}

fn c1_m13__createbufferedimage4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_buffered_image, l_new_width, l_new_height] = jargs
    let l_new_width = jr.as_i(l_new_width)
    let l_new_height = jr.as_i(l_new_height)
    jr.call(this, "createBufferedImage5_4", [l_buffered_image, l_new_width, l_new_height, jr.JBool(True)])
}

fn c1_m14__createbufferedimage5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_buffered_image, l_new_width, l_new_height, l_scale] = jargs
    let l_new_width = jr.as_i(l_new_width)
    let l_new_height = jr.as_i(l_new_height)
    jr.call(this, "createBufferedImage6_5", [l_buffered_image, l_new_width, l_new_height, l_scale, jr.JBool(False)])
}

fn c1_m15__createbufferedimage6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_buffered_image, l_new_width, l_new_height, l_scale, l_allow_translate] = jargs
    let l_new_width = jr.as_i(l_new_width)
    let l_new_height = jr.as_i(l_new_height)
        let l_image_data = jr.call(l_buffered_image, "getImageData_0", [])
        let l_width = jr.as_f(jr.get_field(l_image_data, "width"))
        let l_height = jr.as_f(jr.get_field(l_image_data, "height"))
        let l_d__new_width = jr.as_f(jr.to_f(l_new_width))
        let l_d__new_height = jr.as_f(jr.to_f(l_new_height))
        let l_width_ratio = jr.as_f(jr.div(l_d__new_width, l_width))
        let l_height_ratio = jr.as_f(jr.div(l_d__new_height, l_height))
        let l_ratio_x = jr.cell(jr.as_f(jr.JFloat(1.0)))
        let l_ratio_y = jr.cell(jr.as_f(jr.JFloat(1.0)))
        case jr.truth(l_scale) {
            True -> {
            jr.set(l_ratio_x, jr.as_f(l_width_ratio))
            jr.set(l_ratio_y, jr.as_f(l_height_ratio))
            Nil
        }
            False -> Nil
        }
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "appendfloat_1", [l_width]), "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "FORWARD_SLASH")]), "appendfloat_1", [l_height]), "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "COLON")]), "appendint_1", [l_new_width]), "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "FORWARD_SLASH")]), "appendint_1", [l_new_height]), "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "COLON")]), "appendfloat_1", [l_width_ratio]), "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "FORWARD_SLASH")]), "appendfloat_1", [l_height_ratio]), "toString_0", []), this, jr.get_field(this, "CREATE_BUFFERED_IMAGE")])
        let l_dx = jr.cell(jr.as_f(jr.JFloat(0.0)))
        let l_dy = jr.cell(jr.as_f(jr.JFloat(0.0)))
        case jr.truth(case jr.truth(jr.not(l_scale)) { True -> l_allow_translate False -> jr.JBool(False) }) {
            True -> {
            jr.set(l_dx, jr.as_f(jr.div(jr.sub(jr.to_f(l_new_width), l_width), jr.JFloat(2.0))))
            jr.set(l_dy, jr.as_f(jr.div(jr.sub(jr.to_f(l_new_height), l_height), jr.JFloat(2.0))))
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("Translate dx: ")]), "appendfloat_1", [jr.get(l_dx)]), "append_1", [jr.JStr(" dy: ")]), "appendfloat_1", [jr.get(l_dy)]), "toString_0", []), this, jr.get_field(this, "CREATE_BUFFERED_IMAGE")])
            Nil
        }
            False -> Nil
        }
        let l_new_buffered_image = jr.new("Image", [jr.call(jr.get_static("BareMain", "shell"), "getDisplay_0", []), l_new_width, l_new_height])
        let l_gc = jr.new("GC", [l_new_buffered_image])
        let l_affine_transform = jr.new("Transform", [jr.call(l_gc, "getDevice_0", [])])
        jr.call(l_affine_transform, "scale_2", [jr.get(l_ratio_x), jr.get(l_ratio_y)])
        jr.call(l_affine_transform, "translate_2", [jr.get(l_dx), jr.get(l_dy)])
        jr.call(l_gc, "setTransform_1", [l_affine_transform])
        jr.call(l_gc, "setAntialias_1", [jr.get_static("SWT", "ON")])
        jr.call(l_gc, "setInterpolation_1", [jr.get_static("SWT", "HIGH")])
        jr.call(l_gc, "drawImage_9", [l_buffered_image, jr.JInt(0), jr.JInt(0), jr.get_field(jr.call(l_buffered_image, "getBounds_0", []), "width"), jr.get_field(jr.call(l_buffered_image, "getBounds_0", []), "height"), jr.JInt(0), jr.JInt(0), l_new_width, l_new_height])
        jr.call(l_gc, "dispose_0", [])
    l_new_buffered_image
}

fn c1_m16__drawtransformedimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image, l_parent, l_dx, l_dy, l_width, l_height] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        let l_image_canvas = jr.new("Canvas", [l_parent, jr.get_static("SWT", "NONE")])
        jr.call(l_image_canvas, "addPaintListener_1", [jr.new_with("ImageUtil$1", this, [#("jc_dx", l_dx), #("jc_dy", l_dy), #("jc_image", l_image), #("jc_width", l_width), #("jc_height", l_height)], [])])
    l_image_canvas
}

fn c1_m17__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_buffered_image] = jargs
        let l_common_labels = jr.call_static("CommonLabels", "getInstance_0", [])
        let l_string_buffer = jr.new("StringMaker", [])
        let l_image_data = jr.call(l_buffered_image, "getImageData_0", [])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" org.eclipse.swt.graphics.Image: ")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(l_common_labels, "WIDTH_LABEL")])
        jr.call(l_string_buffer, "appendint_1", [jr.to_i(jr.get_field(l_image_data, "width"))])
        jr.call(l_string_buffer, "append_1", [jr.get_field(l_common_labels, "HEIGHT_LABEL")])
        jr.call(l_string_buffer, "appendint_1", [jr.to_i(jr.get_field(l_image_data, "height"))])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Type: ")])
        jr.call(l_string_buffer, "appendint_1", [jr.to_i(jr.get_field(l_image_data, "type"))])
    jr.call(l_string_buffer, "toString_0", [])
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.try_catch(fn() {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "START"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ImageUtil",
        "org.allbinary.media.image.ImageUtil",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("commonSeps", jr.JNull), #("IIOIMAGE_POOL_NAME", jr.JNull), #("CREATE_BUFFERED_IMAGE", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("create_2", ["int", "int"], False, c1_m9__create), 
            jr.Method("createBufferedImage_3", ["ImageArr", "int", "boolean"], False, c1_m10__createbufferedimage), 
            jr.Method("createBufferedImage2_3", ["ImageArr", "float", "boolean"], False, c1_m11__createbufferedimage2), 
            jr.Method("createBufferedImage3_4", ["ImageArr", "int", "int", "boolean"], False, c1_m12__createbufferedimage3), 
            jr.Method("createBufferedImage4_3", ["Image", "int", "int"], False, c1_m13__createbufferedimage4), 
            jr.Method("createBufferedImage5_4", ["Image", "int", "int", "boolean"], False, c1_m14__createbufferedimage5), 
            jr.Method("createBufferedImage6_5", ["Image", "int", "int", "boolean", "boolean"], False, c1_m15__createbufferedimage6), 
            jr.Method("drawTransformedImage_6", ["Image", "Composite", "int", "int", "int", "int"], False, c1_m16__drawtransformedimage), 
            jr.Method("toString_1", ["Image"], False, c1_m17__tostring), 
            jr.Method("jinit_0", [], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}

// class ImageUtil$1

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m1__paintcontrol(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event] = jargs
                let l_gc = jr.get_field(l_event, "gc")
                let l_affine_transform = jr.new("Transform", [jr.call(l_gc, "getDevice_0", [])])
                jr.call(l_affine_transform, "translate_2", [jr.get_field(this, "jc_dx"), jr.get_field(this, "jc_dy")])
                jr.call(l_gc, "setAntialias_1", [jr.get_static("SWT", "ON")])
                jr.call(l_gc, "setInterpolation_1", [jr.get_static("SWT", "HIGH")])
                jr.call(l_gc, "drawImage_9", [jr.get_field(this, "jc_image"), jr.JInt(0), jr.JInt(0), jr.get_field(jr.call(jr.get_field(this, "jc_image"), "getBounds_0", []), "width"), jr.get_field(jr.call(jr.get_field(this, "jc_image"), "getBounds_0", []), "height"), jr.JInt(0), jr.JInt(0), jr.get_field(this, "jc_width"), jr.get_field(this, "jc_height")])
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("PaintListener", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "ImageUtil$1",
        "org.allbinary.media.image.ImageUtil$1",
        "PaintListener",
        [],
        False,
        [#("jouter", jr.JNull), #("jc_dx", jr.JNull), #("jc_dy", jr.JNull), #("jc_image", jr.JNull), #("jc_width", jr.JNull), #("jc_height", jr.JNull)],
        [],
        [
            jr.Method("paintControl_1", ["PaintEvent"], False, c2_m1__paintcontrol), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

