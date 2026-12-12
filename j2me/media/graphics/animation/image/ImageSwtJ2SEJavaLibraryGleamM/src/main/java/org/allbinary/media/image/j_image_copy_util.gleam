// Generated Code Do Not Modify
// package org.allbinary.media.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ImageCopyUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "gameFeatureFactory", jr.call_static("GameFeatureFactory", "getInstance_0", []))
    jr.set_field(this, "features", jr.call_static("Features", "getInstance_0", []))
    jr.set_field(this, "openGLFeatureFactory", jr.call_static("OpenGLFeatureFactory", "getInstance_0", []))
    jr.set_field(this, "openGLUtil", jr.call_static("OpenGLUtil", "getInstance_0", []))
    jr.set_field(this, "openGLESImageExclusionUtil", jr.call_static("OpenGLESImageExclusionUtil", "getInstance_0", []))
    jr.set_field(this, "NO_COPY", jr.JStr("SWT should not copy images after initial loading as the alpha is not honored"))
    jr.set_field(this, "UNABLE", jr.JStr("Unable to scale image without dimensions"))
    jr.set_field(this, "INFORMATION", jr.JStr("about_"))
    jr.set_field(this, "LEADERBOARD", jr.JStr("leaderboard"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ImageCopyUtil", "instance", jr.new("ImageCopyUtil", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ImageCopyUtil", "instance")
}

fn c1_m13__createimageforrotation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_original_image] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "features"), "isFeature_1", [jr.get_field(jr.get_field(this, "openGLFeatureFactory"), "OPENGL")])) {
            True -> {
            let l_image = jr.cell(l_original_image)
            jr.set(l_image, jr.call_static("SwtOpenGLESImageBridge", "addImage_2", [jr.get_field(this, "openGLUtil"), jr.get(l_image)]))
            jr.ret(jr.get(l_image))
            Nil
        }
            False -> {
            jr.ret(jr.call(this, "createImage_1", [l_original_image]))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m14__createimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_original_image] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "features"), "isFeature_1", [jr.get_field(jr.get_field(this, "gameFeatureFactory"), "POST_IMAGE_LOADING_MODIFICATION")]))) {
            True -> {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(this, "NO_COPY"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
            jr.ret(l_original_image)
            Nil
        }
            False -> Nil
        }
            let l_original_image2 = jr.cell(l_original_image)
            case jr.truth(jr.call(jr.get_field(this, "features"), "isFeature_1", [jr.get_field(jr.get_field(this, "openGLFeatureFactory"), "OPENGL")])) {
            True -> {
            case jr.truth(jr.ge(jr.call(l_original_image, "getType_0", []), jr.get_static("OpenGLESImage", "TYPE"))) {
                True -> {
                let l_open_g_l_e_s_image = jr.call_static("SwtOpenGLESImageBridge", "getOpenGLESImage_1", [l_original_image])
                jr.set(l_original_image2, jr.call_static("SwtOpenGLESImageBridge", "getBitmapImage_1", [l_open_g_l_e_s_image]))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            let l_image = jr.cell(jr.JNull)
            case jr.truth(jr.call(jr.get(l_original_image2), "isMutable_0", [])) {
            True -> {
            let l_original_mutable_image = jr.get(l_original_image2)
            jr.set(l_image, jr.new("SwtMutableImage", [jr.call_static("SwtDeviceComponent", "createImage_1", [jr.call(jr.get_field(l_original_mutable_image, "image"), "getImageData_0", [])])]))
            Nil
        }
            False -> {
            let l_original_immutable_image = jr.get(l_original_image2)
            jr.set(l_image, jr.new("SwtMutableImage", [jr.call_static("SwtDeviceComponent", "createImage_1", [jr.call(jr.get_field(l_original_immutable_image, "image"), "getImageData_0", [])])]))
            Nil
        }
        }
            jr.set(l_image, jr.call_static("SwtOpenGLESImageBridge", "addImage_2", [jr.get_field(this, "openGLUtil"), jr.get(l_image)]))
            jr.ret(jr.get(l_image))
        jr.JNull
    })
}

fn c1_m15__createimagewh(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_original_image, l_width, l_height, l_mutable] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.method(fn() {
            let l_original_image2 = jr.cell(l_original_image)
            case jr.truth(jr.not(jr.call(jr.get_field(this, "features"), "isFeature_1", [jr.get_field(jr.get_field(this, "gameFeatureFactory"), "POST_IMAGE_LOADING_MODIFICATION")]))) {
            True -> {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(this, "NO_COPY"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
            jr.ret(l_original_image)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "features"), "isFeature_1", [jr.get_field(jr.get_field(this, "openGLFeatureFactory"), "OPENGL")])) {
            True -> {
            case jr.truth(jr.call_static("SwtOpenGLESImageBridge", "isCustomScaling_2", [jr.get_field(this, "openGLESImageExclusionUtil"), l_original_image])) {
                True -> {
                jr.ret(jr.call(this, "createImage2_4", [l_original_image, l_width, l_height, l_mutable]))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ge(jr.call(l_original_image, "getType_0", []), jr.get_static("OpenGLESImage", "TYPE"))) {
                True -> {
                let l_open_g_l_e_s_image = jr.call_static("SwtOpenGLESImageBridge", "getOpenGLESImage_1", [l_original_image])
                jr.set(l_original_image2, jr.call_static("SwtOpenGLESImageBridge", "getBitmapImage_1", [l_open_g_l_e_s_image]))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            let l_image = jr.cell(jr.JNull)
            case jr.truth(case jr.truth(jr.call(jr.get(l_original_image2), "isMutable_0", [])) { True -> l_mutable False -> jr.JBool(False) }) {
            True -> {
            let l_original_mutable_image = jr.get(l_original_image2)
            case jr.truth(jr.ne(jr.call(l_original_mutable_image, "getImage_0", []), jr.JNull)) {
                True -> {
                let l_image_data2 = jr.call(jr.get_field(l_original_mutable_image, "image"), "getImageData_0", [])
                let l_image_data = jr.call(l_image_data2, "scaledTo_2", [l_width, l_height])
                jr.set(l_image, jr.new("SwtMutableImage", [jr.call_static("SwtDeviceComponent", "createImage_1", [l_image_data])]))
                Nil
            }
                False -> {
                jr.set(l_image, jr.new("SwtMutableImage", [jr.call(l_original_mutable_image, "getName_0", []), jr.new("PostLoadSwtMutableImageProcessor", [l_original_mutable_image])]))
                Nil
            }
            }
            Nil
        }
            False -> {
            let l_original_immutable_image = jr.get(l_original_image2)
            case jr.truth(jr.ne(jr.call(l_original_immutable_image, "getImage_0", []), jr.JNull)) {
                True -> {
                let l_image_data2 = jr.call(jr.get_field(l_original_immutable_image, "image"), "getImageData_0", [])
                case jr.truth(case jr.truth(jr.gt(l_width, jr.JInt(0))) { True -> jr.gt(l_height, jr.JInt(0)) False -> jr.JBool(False) }) {
                    True -> {
                    let l_image_data = jr.call(l_image_data2, "scaledTo_2", [l_width, l_height])
                    jr.set(l_image, jr.new("SwtImmutableImage", [jr.call(l_original_image, "getName_0", []), jr.call_static("SwtDeviceComponent", "createImage_1", [l_image_data])]))
                    Nil
                }
                    False -> {
                    jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(this, "UNABLE"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
                    jr.set(l_image, jr.new("SwtImmutableImage", [jr.call(l_original_immutable_image, "getName_0", []), jr.new("PostLoadSwtImmutableImageProcessor", [l_original_immutable_image])]))
                    Nil
                }
                }
                Nil
            }
                False -> {
                jr.set(l_image, jr.new("SwtImmutableImage", [jr.call(l_original_immutable_image, "getName_0", []), jr.new("PostLoadSwtImmutableImageProcessor", [l_original_immutable_image])]))
                Nil
            }
            }
            Nil
        }
        }
            jr.set(l_image, jr.call_static("SwtOpenGLESImageBridge", "addImage_2", [jr.get_field(this, "openGLUtil"), jr.get(l_image)]))
            jr.ret(jr.get(l_image))
        jr.JNull
    })
}

fn c1_m18__createimage2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_original_image, l_width, l_height, l_mutable] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.method(fn() {
            let l_original_image2 = l_original_image
            case jr.truth(jr.not(jr.call(jr.get_field(this, "features"), "isFeature_1", [jr.get_field(jr.get_field(this, "gameFeatureFactory"), "POST_IMAGE_LOADING_MODIFICATION")]))) {
            True -> {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(this, "NO_COPY"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
            jr.ret(l_original_image)
            Nil
        }
            False -> Nil
        }
            let l_image = jr.cell(jr.JNull)
            case jr.truth(jr.call(jr.get_field(this, "features"), "isFeature_1", [jr.get_field(jr.get_field(this, "openGLFeatureFactory"), "OPENGL")])) {
            True -> {
            let l_display_info_singleton = jr.call_static("DisplayInfoSingleton", "getInstance_0", [])
            case jr.truth(jr.ge(jr.call(l_original_image, "getType_0", []), jr.get_static("OpenGLESImage", "TYPE"))) {
                True -> {
                let l_open_g_l_e_s_image = jr.call_static("SwtOpenGLESImageBridge", "getOpenGLESImage_1", [l_original_image])
                let l_open_g_l_e_s_image_properties = jr.get_field(l_open_g_l_e_s_image, "openGLESImageProperties")
                let l_open_g_l_width = jr.as_i(jr.call(jr.get_field(l_open_g_l_e_s_image, "openGLBitmap"), "getWidth_0", []))
                let l_open_g_l_height = jr.as_i(jr.call(jr.get_field(l_open_g_l_e_s_image, "openGLBitmap"), "getHeight_0", []))
                jr.set_field(l_open_g_l_e_s_image_properties, "scaleX2", jr.as_f(jr.div(jr.to_f(l_width), jr.to_f(l_open_g_l_width))))
                jr.set_field(l_open_g_l_e_s_image_properties, "scaleX", jr.as_f(jr.get_field(l_open_g_l_e_s_image_properties, "scaleX2")))
                jr.set_field(l_open_g_l_e_s_image_properties, "scaleY2", jr.as_f(jr.div(jr.to_f(l_height), jr.to_f(l_open_g_l_height))))
                jr.set_field(l_open_g_l_e_s_image_properties, "scaleY", jr.as_f(jr.get_field(l_open_g_l_e_s_image_properties, "scaleY2")))
                jr.set_field(l_open_g_l_e_s_image_properties, "scaleX", jr.as_f(jr.mul(jr.get_field(l_open_g_l_e_s_image_properties, "scaleX"), jr.JFloat(0.75))))
                jr.set_field(l_open_g_l_e_s_image_properties, "scaleY", jr.as_f(jr.mul(jr.get_field(l_open_g_l_e_s_image_properties, "scaleY"), jr.JFloat(0.75))))
                case jr.truth(jr.ne(jr.rem(jr.call(l_original_image, "getHeight_0", []), jr.JInt(2)), jr.JInt(0))) {
                    True -> {
                    jr.compound(fn() { jr.get_field(l_open_g_l_e_s_image_properties, "scaleX2") }, fn(jv) { jr.add(jv, jr.div(jr.JFloat(1.0), jr.to_f(l_open_g_l_width))) }, fn(jv) { jr.set_field(l_open_g_l_e_s_image_properties, "scaleX2", jv) })
                    jr.compound(fn() { jr.get_field(l_open_g_l_e_s_image_properties, "scaleY2") }, fn(jv) { jr.add(jv, jr.div(jr.JFloat(1.0), jr.to_f(l_open_g_l_height))) }, fn(jv) { jr.set_field(l_open_g_l_e_s_image_properties, "scaleY2", jv) })
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_image, jr.call_static("SwtOpenGLESImageBridge", "asImage_1", [l_open_g_l_e_s_image]))
                Nil
            }
                False -> {
                jr.set(l_image, l_original_image)
                let l_open_g_l_e_s_image = jr.call_static("SwtOpenGLESImageBridge", "getOpenGLESImage_1", [jr.call_static("SwtOpenGLESImageBridge", "addImage_2", [jr.get_field(this, "openGLUtil"), jr.get(l_image)])])
                let l_open_g_l_e_s_image_properties = jr.get_field(l_open_g_l_e_s_image, "openGLESImageProperties")
                jr.set_field(l_open_g_l_e_s_image_properties, "scaleX2", jr.as_f(jr.div(jr.to_f(l_width), jr.to_f(jr.call(l_open_g_l_e_s_image, "getWidth_0", [])))))
                jr.set_field(l_open_g_l_e_s_image_properties, "scaleX", jr.as_f(jr.get_field(l_open_g_l_e_s_image_properties, "scaleX2")))
                jr.set_field(l_open_g_l_e_s_image_properties, "scaleY2", jr.as_f(jr.div(jr.to_f(l_height), jr.to_f(jr.call(l_open_g_l_e_s_image, "getHeight_0", [])))))
                jr.set_field(l_open_g_l_e_s_image_properties, "scaleY", jr.as_f(jr.get_field(l_open_g_l_e_s_image_properties, "scaleY2")))
                case jr.truth(jr.call(jr.call(jr.get(l_image), "getName_0", []), "startsWith_1", [jr.get_field(this, "INFORMATION")])) {
                    True -> {
                    jr.set_field(l_open_g_l_e_s_image, "openGLESImageTranslate", jr.new("OpenGLESDeviceImageTranslate", []))
                    let l_open_g_l_e_s_device_image_translate = jr.get_field(l_open_g_l_e_s_image, "openGLESImageTranslate")
                    jr.set_field(l_open_g_l_e_s_device_image_translate, "translateX", jr.as_f(jr.div(jr.div(jr.to_f(jr.call(l_display_info_singleton, "getLastWidth_0", [])), jr.JFloat(1.4)), jr.get_field(l_open_g_l_e_s_image_properties, "scaleX"))))
                    jr.set_field(l_open_g_l_e_s_device_image_translate, "translateY", jr.as_f(jr.div(jr.to_f(jr.div(jr.call(l_display_info_singleton, "getLastHeight_0", []), jr.JInt(4))), jr.get_field(l_open_g_l_e_s_image_properties, "scaleY"))))
                    jr.set_field(l_open_g_l_e_s_image_properties, "scaleX", jr.as_f(jr.mul(jr.get_field(l_open_g_l_e_s_image_properties, "scaleX"), jr.JFloat(0.25))))
                    jr.set_field(l_open_g_l_e_s_image_properties, "scaleY", jr.as_f(jr.mul(jr.get_field(l_open_g_l_e_s_image_properties, "scaleY"), jr.JFloat(0.25))))
                    Nil
                }
                    False -> {
                    jr.set_field(l_open_g_l_e_s_image_properties, "scaleX", jr.as_f(jr.mul(jr.get_field(l_open_g_l_e_s_image_properties, "scaleX"), jr.JFloat(0.75))))
                    jr.set_field(l_open_g_l_e_s_image_properties, "scaleY", jr.as_f(jr.mul(jr.get_field(l_open_g_l_e_s_image_properties, "scaleY"), jr.JFloat(0.75))))
                    case jr.truth(jr.call(jr.call(jr.get(l_image), "getName_0", []), "startsWith_1", [jr.get_field(this, "LEADERBOARD")])) {
                        True -> {
                        jr.set_field(l_open_g_l_e_s_image, "openGLESImageTranslate", jr.new("OpenGLESDeviceImageTranslate", []))
                        let l_open_g_l_e_s_device_image_translate = jr.get_field(l_open_g_l_e_s_image, "openGLESImageTranslate")
                        jr.set_field(l_open_g_l_e_s_device_image_translate, "translateX", jr.as_f(jr.div(jr.to_f(jr.div(jr.neg(jr.call(l_display_info_singleton, "getLastWidth_0", [])), jr.JInt(40))), jr.get_field(l_open_g_l_e_s_image_properties, "scaleX"))))
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.call(jr.call(jr.get(l_image), "getName_0", []), "startsWith_1", [jr.get_field(this, "LEADERBOARD")])) {
                        True -> {
                        Nil
                    }
                        False -> {
                        jr.set_field(l_open_g_l_e_s_image_properties, "scaleX", jr.as_f(jr.JFloat(1.0)))
                        jr.set_field(l_open_g_l_e_s_image_properties, "scaleY", jr.as_f(jr.JFloat(1.0)))
                        Nil
                    }
                    }
                    Nil
                }
                }
                jr.set(l_image, jr.call_static("SwtOpenGLESImageBridge", "asImage_1", [l_open_g_l_e_s_image]))
                Nil
            }
            }
            Nil
        }
            False -> {
            case jr.truth(case jr.truth(jr.call(l_original_image2, "isMutable_0", [])) { True -> l_mutable False -> jr.JBool(False) }) {
                True -> {
                let l_original_mutable_image = l_original_image2
                case jr.truth(jr.ne(jr.call(l_original_mutable_image, "getImage_0", []), jr.JNull)) {
                    True -> {
                    let l_image_data2 = jr.call(jr.get_field(l_original_mutable_image, "image"), "getImageData_0", [])
                    let l_image_data = jr.call(l_image_data2, "scaledTo_2", [l_width, l_height])
                    jr.set(l_image, jr.new("SwtMutableImage", [jr.call_static("SwtDeviceComponent", "createImage_1", [l_image_data])]))
                    Nil
                }
                    False -> {
                    jr.set(l_image, jr.new("SwtMutableImage", [jr.call(l_original_mutable_image, "getName_0", []), jr.new("PostLoadSwtMutableImageProcessor", [l_original_mutable_image])]))
                    Nil
                }
                }
                Nil
            }
                False -> {
                let l_original_immutable_image = l_original_image2
                case jr.truth(jr.ne(jr.call(l_original_immutable_image, "getImage_0", []), jr.JNull)) {
                    True -> {
                    let l_image_data2 = jr.call(jr.get_field(l_original_immutable_image, "image"), "getImageData_0", [])
                    let l_image_data = jr.call(l_image_data2, "scaledTo_2", [l_width, l_height])
                    jr.set(l_image, jr.new("SwtImmutableImage", [jr.call(l_original_image, "getName_0", []), jr.call_static("SwtDeviceComponent", "createImage_1", [l_image_data])]))
                    Nil
                }
                    False -> {
                    jr.set(l_image, jr.new("SwtImmutableImage", [jr.call(l_original_immutable_image, "getName_0", []), jr.new("PostLoadSwtImmutableImageProcessor", [l_original_immutable_image])]))
                    Nil
                }
                }
                Nil
            }
            }
            jr.set(l_image, jr.call_static("SwtOpenGLESImageBridge", "addImage_2", [jr.get_field(this, "openGLUtil"), jr.get(l_image)]))
            Nil
        }
        }
            jr.ret(jr.get(l_image))
        jr.JNull
    })
}

fn c1_m19__createimagescale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_original_image, l_canvas_scale, l_resize] = jargs
    let l_canvas_scale = jr.as_f(l_canvas_scale)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "features"), "isFeature_1", [jr.get_field(jr.get_field(this, "gameFeatureFactory"), "POST_IMAGE_LOADING_MODIFICATION")]))) {
            True -> {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(this, "NO_COPY"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
            jr.ret(l_original_image)
            Nil
        }
            False -> Nil
        }
            let l_new_width = jr.cell(jr.as_i(jr.to_i(jr.mul(jr.to_f(jr.call(l_original_image, "getWidth_0", [])), l_canvas_scale))))
            let l_new_height = jr.cell(jr.as_i(jr.to_i(jr.mul(jr.to_f(jr.call(l_original_image, "getHeight_0", [])), l_canvas_scale))))
            case jr.truth(l_resize) {
            True -> {
            case jr.truth(jr.lt(jr.get(l_new_width), jr.get(l_new_height))) {
                True -> {
                jr.set(l_new_width, jr.as_i(jr.get(l_new_height)))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.lt(jr.get(l_new_height), jr.get(l_new_width))) {
                True -> {
                jr.set(l_new_height, jr.as_i(jr.get(l_new_width)))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            let l_image = jr.call(this, "createImageWH_4", [l_original_image, jr.get(l_new_width), jr.get(l_new_height), jr.JBool(True)])
            case jr.truth(jr.call(l_image, "isMutable_0", [])) {
            True -> {
            let l_original_image_data = jr.call(jr.call(l_original_image, "getImage_0", []), "getImageData_0", [])
            let l_mutable_image2 = l_image
            let l_half_width_delta = jr.as_i(jr.div(jr.sub(jr.get(l_new_width), jr.call(l_original_image, "getWidth_0", [])), jr.JInt(2)))
            let l_half_height_delta = jr.as_i(jr.div(jr.sub(jr.get(l_new_height), jr.call(l_original_image, "getHeight_0", [])), jr.JInt(2)))
            let l_original_pixel_array = jr.new_array("I", 1, [jr.mul(jr.call(l_original_image, "getWidth_0", []), jr.call(l_original_image, "getHeight_0", []))])
            let l_new_pixel_array = jr.new_array("I", 1, [jr.mul(jr.call(l_image, "getWidth_0", []), jr.call(l_image, "getHeight_0", []))])
            let l_width = jr.as_i(jr.call(l_original_image, "getWidth_0", []))
            let l_height = jr.as_i(jr.call(l_original_image, "getHeight_0", []))
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), l_height) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                jr.call(l_original_image_data, "getPixels_5", [jr.JInt(0), jr.get(l_i), l_width, l_original_pixel_array, jr.mul(jr.get(l_i), l_width)])
                Nil
            })
                Nil
            }
            {
                let l_index = jr.cell(jr.as_i(l_half_width_delta))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_width) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                {
                    let l_index2 = jr.cell(jr.as_i(l_half_height_delta))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_height) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                    jr.aset(l_new_pixel_array, jr.add(jr.get(l_index), jr.mul(jr.get(l_index2), l_width)), jr.as_i(jr.aget(l_original_pixel_array, jr.add(jr.sub(jr.get(l_index), l_half_width_delta), jr.mul(jr.sub(jr.get(l_index2), l_half_height_delta), l_width)))))
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
            jr.call(jr.call(jr.call(l_mutable_image2, "getImage_0", []), "getImageData_0", []), "setPixels_5", [jr.JInt(0), jr.JInt(0), jr.call(l_image, "getWidth_0", []), l_new_pixel_array, jr.JInt(0)])
            jr.ret(l_image)
            Nil
        }
            False -> {
            let l_original_immutable_image = l_image
            let l_original_image_data = jr.call(jr.call(l_original_image, "getImage_0", []), "getImageData_0", [])
            let l_half_width_delta = jr.as_i(jr.div(jr.sub(jr.get(l_new_width), jr.call(l_original_image, "getWidth_0", [])), jr.JInt(2)))
            let l_half_height_delta = jr.as_i(jr.div(jr.sub(jr.get(l_new_height), jr.call(l_original_image, "getHeight_0", [])), jr.JInt(2)))
            let l_original_pixel_array = jr.new_array("I", 1, [jr.mul(jr.call(l_original_image, "getWidth_0", []), jr.call(l_original_image, "getHeight_0", []))])
            let l_new_pixel_array = jr.new_array("I", 1, [jr.mul(jr.call(l_image, "getWidth_0", []), jr.call(l_image, "getHeight_0", []))])
            let l_width = jr.as_i(jr.call(l_original_image, "getWidth_0", []))
            let l_height = jr.as_i(jr.call(l_original_image, "getHeight_0", []))
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), l_height) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                jr.call(l_original_image_data, "getPixels_5", [jr.JInt(0), jr.get(l_i), l_width, l_original_pixel_array, jr.mul(jr.get(l_i), l_width)])
                Nil
            })
                Nil
            }
            {
                let l_index = jr.cell(jr.as_i(l_half_width_delta))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_width) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                {
                    let l_index2 = jr.cell(jr.as_i(l_half_height_delta))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_height) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                    jr.aset(l_new_pixel_array, jr.add(jr.get(l_index), jr.mul(jr.get(l_index2), l_width)), jr.as_i(jr.aget(l_original_pixel_array, jr.add(jr.sub(jr.get(l_index), l_half_width_delta), jr.mul(jr.sub(jr.get(l_index2), l_half_height_delta), l_width)))))
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
            jr.call(jr.call(jr.call(l_original_immutable_image, "getImage_0", []), "getImageData_0", []), "setPixels_5", [jr.JInt(0), jr.JInt(0), jr.call(l_image, "getWidth_0", []), l_new_pixel_array, jr.JInt(0)])
            jr.ret(l_image)
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ImageCopyUtil",
        "org.allbinary.media.image.ImageCopyUtil",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("gameFeatureFactory", jr.JNull), #("features", jr.JNull), #("openGLFeatureFactory", jr.JNull), #("openGLUtil", jr.JNull), #("openGLESImageExclusionUtil", jr.JNull), #("NO_COPY", jr.JNull), #("UNABLE", jr.JNull), #("INFORMATION", jr.JNull), #("LEADERBOARD", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("createImageForRotation_1", ["MidpImage"], False, c1_m13__createimageforrotation), 
            jr.Method("createImage_1", ["MidpImage"], False, c1_m14__createimage), 
            jr.Method("createImageWH_4", ["MidpImage", "int", "int", "boolean"], False, c1_m15__createimagewh), 
            jr.Method("createImage2_4", ["MidpImage", "int", "int", "boolean"], False, c1_m18__createimage2), 
            jr.Method("createImageScale_3", ["MidpImage", "float", "boolean"], False, c1_m19__createimagescale), 
            jr.Method("jinit_0", [], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

