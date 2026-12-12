// Generated Code Do Not Modify
// package org.allbinary.media.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ImageRotationUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "imageSwtRotationUtil", jr.call_static("ImageSwtRotationUtil", "getInstance_0", []))
    jr.set_field(this, "features", jr.call_static("Features", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ImageRotationUtil", "instance", jr.new("ImageRotationUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ImageRotationUtil", "instance")
}

fn c1_m6__rotateimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_original_image, l_image, l_total_angle] = jargs
    let l_total_angle = jr.as_i(l_total_angle)
    jr.method(fn() {
            let l_original_image2 = l_original_image
            case jr.truth(jr.call(jr.get_field(this, "features"), "isFeature_1", [jr.get_field(jr.call_static("OpenGLFeatureFactory", "getInstance_0", []), "OPENGL")])) {
            True -> {
            case jr.truth(jr.ge(jr.call(l_image, "getType_0", []), jr.get_static("OpenGLESImage", "TYPE"))) {
                True -> {
                let l_open_g_l_e_s_image = jr.call_static("SwtOpenGLESImageBridge", "getOpenGLESImage_1", [l_image])
                jr.set_field(jr.get_field(l_open_g_l_e_s_image, "openGLESImageProperties"), "angle", jr.as_i(l_total_angle))
                jr.ret(jr.JNull)
                Nil
            }
                False -> {
                jr.call_static("PreLogUtil", "put_3", [jr.concat(jr.concat(jr.concat(jr.JStr("OpenGL but image is: "), l_image), jr.JStr(" type: ")), jr.call(l_image, "getType_0", [])), this, jr.JStr("rotateImage")])
                Nil
            }
            }
            Nil
        }
            False -> Nil
        }
            let l_original_swt_image = jr.call(l_original_image2, "getImage_0", [])
            let l_gc = jr.cell(jr.JNull)
            let l_copy_swt_image = jr.cell(jr.JNull)
            case jr.truth(jr.call(l_image, "isMutable_0", [])) {
            True -> {
            let l_swt_image = l_image
            jr.set(l_copy_swt_image, jr.call(l_swt_image, "getImage_0", []))
            jr.set(l_gc, jr.call(l_swt_image, "getGc_0", []))
            jr.call(jr.get_field(this, "imageSwtRotationUtil"), "rotateImage_4", [l_original_swt_image, jr.get(l_copy_swt_image), jr.get(l_gc), l_total_angle])
            Nil
        }
            False -> {
            jr.call_static("PreLogUtil", "put_3", [jr.concat(jr.JStr("No rotation for: "), jr.call(l_image, "toString_0", [])), this, jr.JStr("rotateImage")])
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m7__createrotatedimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_original_image, l_rotation_in_degrees] = jargs
    let l_rotation_in_degrees = jr.as_i(l_rotation_in_degrees)
    l_original_image
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ImageRotationUtil",
        "org.allbinary.media.image.ImageRotationUtil",
        "Object",
        [],
        False,
        [#("imageSwtRotationUtil", jr.JNull), #("features", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("rotateImage_3", ["MidpImage", "MidpImage", "int"], False, c1_m6__rotateimage), 
            jr.Method("createRotatedImage_2", ["MidpImage", "int"], False, c1_m7__createrotatedimage), 
            jr.Method("jinit_0", [], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

