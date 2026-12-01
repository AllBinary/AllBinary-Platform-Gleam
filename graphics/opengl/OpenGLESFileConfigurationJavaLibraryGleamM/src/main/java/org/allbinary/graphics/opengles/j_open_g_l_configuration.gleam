// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class OpenGLConfiguration

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "FILE", jr.JStr("OpenGLConfiguration.dat"))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.set_field(this, "opengl", jr.JBool(False))
    jr.set_field(this, "type", jr.get_field(jr.call_static("OpenGLFeatureFactory", "getInstance_0", []), "OPENGL_AS_GAME_THREAD"))
    jr.set_field(this, "imageColor", jr.get_field(jr.call_static("OpenGLFeatureFactory", "getInstance_0", []), "IMAGE_COLOR_DEPTH_4444"))
    jr.set_field(this, "color", jr.get_field(jr.call_static("OpenGLFeatureFactory", "getInstance_0", []), "IMAGE_COLOR_DEPTH_4444"))
    jr.set_field(this, "versionSelector", jr.get_field(jr.call_static("OpenGLFeatureFactory", "getInstance_0", []), "OPENGL_AUTO_SELECT"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("OpenGLConfiguration", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_static("OpenGLConfiguration", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -> {
            jr.set_static("OpenGLConfiguration", "instance", jr.new("OpenGLConfiguration", []))
            Nil
        }
            False -> Nil
        }
    jr.get_static("OpenGLConfiguration", "instance")
}

fn c1_m13__read(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_open_g_l_feature_factory = jr.call_static("OpenGLFeatureFactory", "getInstance_0", [])
        let l_file_input_stream_factory = jr.call_static("FileStreamFactory", "getInstance_0", [])
        let l_file_input_stream = jr.call(l_file_input_stream_factory, "getFileInputStreamInstance_2", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), jr.get_field(this, "FILE")])
        let l_data_input_stream = jr.new("DataInputStream", [l_file_input_stream])
        let l_open_g_l_value = jr.as_i(jr.call(l_data_input_stream, "readInt_0", []))
        case jr.truth(jr.eq(l_open_g_l_value, jr.JInt(0))) {
            True -> {
            jr.call(this, "setOpenGL_1", [jr.JBool(False)])
            Nil
        }
            False -> case jr.truth(jr.eq(l_open_g_l_value, jr.JInt(1))) {
            True -> {
            jr.call(this, "setOpenGL_1", [jr.JBool(True)])
            Nil
        }
            False -> {
            jr.throw(jr.new("Exception", [jr.JStr("Invalid OpenGL Setting")]))
            Nil
        }
        }
        }
        let l_version = jr.call(l_data_input_stream, "readUTF_0", [])
        case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [l_version, jr.call(jr.get_field(l_open_g_l_feature_factory, "OPENGL_AUTO_SELECT"), "getName_0", [])]), jr.JInt(0))) {
            True -> {
            jr.call(this, "setVersionSelector_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_AUTO_SELECT")])
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [l_version, jr.call(jr.get_field(l_open_g_l_feature_factory, "OPENGL_MINIMUM"), "getName_0", [])]), jr.JInt(0))) {
            True -> {
            jr.call(this, "setVersionSelector_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_MINIMUM")])
            Nil
        }
            False -> {
            jr.throw(jr.new("Exception", [jr.concat(jr.JStr("OpenGLConfiguration: Error reading version selector: "), l_version)]))
            Nil
        }
        }
        }
        let l_type = jr.call(l_data_input_stream, "readUTF_0", [])
        case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [l_type, jr.call(jr.get_field(l_open_g_l_feature_factory, "OPENGL_AS_GAME_THREAD"), "getName_0", [])]), jr.JInt(0))) {
            True -> {
            jr.call(this, "setType_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_AS_GAME_THREAD")])
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [l_type, jr.call(jr.get_field(l_open_g_l_feature_factory, "OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS"), "getName_0", [])]), jr.JInt(0))) {
            True -> {
            jr.call(this, "setType_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS")])
            Nil
        }
            False -> {
            jr.throw(jr.new("Exception", [jr.JStr("OpenGLConfiguration: Error reading image color")]))
            Nil
        }
        }
        }
        let l_image_color = jr.call(l_data_input_stream, "readUTF_0", [])
        case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [l_image_color, jr.call(jr.get_field(l_open_g_l_feature_factory, "IMAGE_COLOR_DEPTH_4444"), "getName_0", [])]), jr.JInt(0))) {
            True -> {
            jr.call(this, "setImageColor_1", [jr.get_field(l_open_g_l_feature_factory, "IMAGE_COLOR_DEPTH_4444")])
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [l_image_color, jr.call(jr.get_field(l_open_g_l_feature_factory, "IMAGE_COLOR_DEPTH_4444"), "getName_0", [])]), jr.JInt(0))) {
            True -> {
            jr.call(this, "setImageColor_1", [jr.get_field(l_open_g_l_feature_factory, "IMAGE_COLOR_DEPTH_4444")])
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [l_image_color, jr.call(jr.get_field(l_open_g_l_feature_factory, "IMAGE_COLOR_DEPTH_4444"), "getName_0", [])]), jr.JInt(0))) {
            True -> {
            jr.call(this, "setImageColor_1", [jr.get_field(l_open_g_l_feature_factory, "IMAGE_COLOR_DEPTH_4444")])
            Nil
        }
            False -> {
            jr.throw(jr.new("Exception", [jr.concat(jr.JStr("OpenGLConfiguration: Error reading image color: "), l_image_color)]))
            Nil
        }
        }
        }
        }
        let l_color = jr.call(l_data_input_stream, "readUTF_0", [])
        case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [l_color, jr.call(jr.get_field(l_open_g_l_feature_factory, "OPENGL_COLOR_DEPTH_4444"), "getName_0", [])]), jr.JInt(0))) {
            True -> {
            jr.call(this, "setColor_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_COLOR_DEPTH_4444")])
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [l_color, jr.call(jr.get_field(l_open_g_l_feature_factory, "OPENGL_COLOR_DEPTH_565"), "getName_0", [])]), jr.JInt(0))) {
            True -> {
            jr.call(this, "setColor_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_COLOR_DEPTH_565")])
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(jr.get_field(this, "tsUtil"), "compareTo_2", [l_color, jr.call(jr.get_field(l_open_g_l_feature_factory, "OPENGL_COLOR_DEPTH_8888"), "getName_0", [])]), jr.JInt(0))) {
            True -> {
            jr.call(this, "setColor_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_COLOR_DEPTH_8888")])
            Nil
        }
            False -> {
            jr.throw(jr.new("Exception", [jr.concat(jr.JStr("OpenGLConfiguration: Error reading color: "), l_color)]))
            Nil
        }
        }
        }
        }
        jr.call_static("PreLogUtil", "put_3", [jr.concat(jr.JStr("Read Configuration: "), jr.call(this, "toString_0", [])), this, jr.JStr("read")])
    jr.JNull
}

fn c1_m14__write(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_closeable = jr.cell(jr.get_static("NullCloseable", "NULL_CLOSEABLE"))
        jr.try_catch(fn() {
            jr.call_static("PreLogUtil", "put_3", [jr.concat(jr.JStr("Write Configuration: "), jr.call(this, "toString_0", [])), this, jr.JStr("write")])
            let l_file_input_stream_factory = jr.call_static("FileStreamFactory", "getInstance_0", [])
            let l_file_output_stream = jr.call(l_file_input_stream_factory, "getFileOutputStreamInstance_2", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), jr.get_field(this, "FILE")])
            let l_data_output_stream = jr.new("AbDataOutputStream", [l_file_output_stream])
            jr.set(l_closeable, l_data_output_stream)
            case jr.truth(jr.call(this, "isOpenGL_0", [])) {
                True -> {
                jr.call(l_data_output_stream, "writeInt_1", [jr.JInt(1)])
                Nil
            }
                False -> {
                jr.call(l_data_output_stream, "writeInt_1", [jr.JInt(0)])
                Nil
            }
            }
            jr.call(l_data_output_stream, "writeUTF_1", [jr.call(jr.call(this, "getVersionSelector_0", []), "getName_0", [])])
            jr.call(l_data_output_stream, "writeUTF_1", [jr.call(jr.call(this, "getType_0", []), "getName_0", [])])
            jr.call(l_data_output_stream, "writeUTF_1", [jr.call(jr.call(this, "getImageColor_0", []), "getName_0", [])])
            jr.call(l_data_output_stream, "writeUTF_1", [jr.call(jr.call(this, "getColor_0", []), "getName_0", [])])
            jr.call(l_data_output_stream, "flush_0", [])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.throw(l_e)
            Nil
        } })], fn() {
            jr.call(jr.call_static("StreamUtil", "getInstance_0", []), "close_1", [jr.get(l_closeable)])
            Nil
        })
    jr.JNull
}

fn c1_m15__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_features = jr.call_static("Features", "getInstance_0", [])
        case jr.truth(jr.call(jr.call_static("ChangedGameFeatureListener", "getInstance_0", []), "isChangedFeature_1", [jr.get_field(jr.call_static("MainFeatureFactory", "getInstance_0", []), "STATIC")])) {
            True -> {
            let l_open_g_l_feature_factory = jr.call_static("OpenGLFeatureFactory", "getInstance_0", [])
            case jr.truth(jr.call(this, "isOpenGL_0", [])) {
                True -> {
                case jr.truth(case jr.truth(case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_2D")])) { True -> jr.JBool(True) False -> jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_3D")]) }) { True -> jr.JBool(True) False -> jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_2D_AND_3D")]) }) {
                    True -> {
                    case jr.truth(jr.not(jr.call(l_features, "isDefault_1", [jr.get_field(jr.call_static("OpenGLFeatureFactory", "getInstance_0", []), "OPENGL")]))) {
                        True -> {
                        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.JStr("Turning on OpenGL as Default"), this, jr.get_field(jr.get_field(this, "commonStrings"), "INIT")])
                        jr.call(l_features, "addDefault_1", [jr.get_field(jr.call_static("OpenGLFeatureFactory", "getInstance_0", []), "OPENGL")])
                        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.concat(jr.JStr("Using OpenGL Type Feature: "), jr.call(this, "getType_0", [])), this, jr.get_field(jr.get_field(this, "commonStrings"), "INIT")])
                        jr.call(l_features, "addDefault_1", [jr.call(this, "getType_0", [])])
                        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.concat(jr.JStr("Using OpenGL ImageColor Feature: "), jr.call(this, "getImageColor_0", [])), this, jr.get_field(jr.get_field(this, "commonStrings"), "INIT")])
                        jr.call(l_features, "addDefault_1", [jr.call(this, "getImageColor_0", [])])
                        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.concat(jr.JStr("Using OpenGL Color Feature: "), jr.call(this, "getColor_0", [])), this, jr.get_field(jr.get_field(this, "commonStrings"), "INIT")])
                        jr.call(l_features, "addDefault_1", [jr.call(this, "getColor_0", [])])
                        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.concat(jr.JStr("Using OpenGL Version Selector Feature: "), jr.call(this, "getVersionSelector_0", [])), this, jr.get_field(jr.get_field(this, "commonStrings"), "INIT")])
                        jr.call(l_features, "addDefault_1", [jr.call(this, "getVersionSelector_0", [])])
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                    False -> {
                    jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.JStr("OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)"), this, jr.get_field(jr.get_field(this, "commonStrings"), "INIT")])
                    Nil
                }
                }
                Nil
            }
                False -> {
                jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.JStr("OpenGL is Off"), this, jr.get_field(jr.get_field(this, "commonStrings"), "INIT")])
                Nil
            }
            }
            Nil
        }
            False -> {
            case jr.truth(case jr.truth(jr.call(this, "isOpenGL_0", [])) { True -> jr.not(jr.call(l_features, "isDefault_1", [jr.get_field(jr.call_static("OpenGLFeatureFactory", "getInstance_0", []), "OPENGL")])) False -> jr.JBool(False) }) {
                True -> {
                jr.call_static("PreLogUtil", "put_3", [jr.JStr("OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)"), this, jr.get_field(jr.get_field(this, "commonStrings"), "INIT")])
                Nil
            }
                False -> Nil
            }
            Nil
        }
        }
        jr.call_static("PreLogUtil", "put_3", [jr.call(this, "toString_0", []), this, jr.get_field(jr.get_field(this, "commonStrings"), "INIT")])
    jr.JNull
}

fn c1_m16__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_feature, l_color_locked] = jargs
        let l_features = jr.call_static("Features", "getInstance_0", [])
        let l_open_g_l_feature_factory = jr.call_static("OpenGLFeatureFactory", "getInstance_0", [])
        let l_modified = jr.cell(jr.JBool(False))
        case jr.truth(jr.eq(l_game_feature, jr.get_field(l_open_g_l_feature_factory, "OPENGL"))) {
            True -> {
            case jr.truth(jr.call(l_features, "isFeature_1", [l_game_feature])) {
                True -> {
                case jr.truth(jr.not(jr.call(this, "isOpenGL_0", []))) {
                    True -> {
                    jr.call(this, "setOpenGL_1", [jr.JBool(True)])
                    jr.set(l_modified, jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> {
                case jr.truth(jr.call(this, "isOpenGL_0", [])) {
                    True -> {
                    jr.call(this, "setOpenGL_1", [jr.JBool(False)])
                    jr.set(l_modified, jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
            }
            Nil
        }
            False -> Nil
        }
        case jr.truth(case jr.truth(jr.eq(l_game_feature, jr.get_field(l_open_g_l_feature_factory, "OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS"))) { True -> jr.JBool(True) False -> jr.eq(l_game_feature, jr.get_field(l_open_g_l_feature_factory, "OPENGL_AS_GAME_THREAD")) }) {
            True -> {
            case jr.truth(jr.call(l_features, "isFeature_1", [l_game_feature])) {
                True -> {
                case jr.truth(jr.ne(l_game_feature, jr.call(this, "getType_0", []))) {
                    True -> {
                    jr.call(this, "setType_1", [l_game_feature])
                    jr.set(l_modified, jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
        case jr.truth(case jr.truth(case jr.truth(jr.eq(l_game_feature, jr.get_field(l_open_g_l_feature_factory, "IMAGE_COLOR_DEPTH_4444"))) { True -> jr.JBool(True) False -> jr.eq(l_game_feature, jr.get_field(l_open_g_l_feature_factory, "IMAGE_COLOR_DEPTH_565")) }) { True -> jr.JBool(True) False -> jr.eq(l_game_feature, jr.get_field(l_open_g_l_feature_factory, "IMAGE_COLOR_DEPTH_8888")) }) {
            True -> {
            case jr.truth(jr.call(l_features, "isFeature_1", [l_game_feature])) {
                True -> {
                case jr.truth(jr.ne(jr.call(this, "getImageColor_0", []), l_game_feature)) {
                    True -> {
                    jr.call(this, "setImageColor_1", [l_game_feature])
                    case jr.truth(l_color_locked) {
                        True -> {
                        case jr.truth(jr.eq(l_game_feature, jr.get_field(l_open_g_l_feature_factory, "IMAGE_COLOR_DEPTH_4444"))) {
                            True -> {
                            jr.call(this, "setColor_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_COLOR_DEPTH_4444")])
                            Nil
                        }
                            False -> case jr.truth(jr.eq(l_game_feature, jr.get_field(l_open_g_l_feature_factory, "IMAGE_COLOR_DEPTH_565"))) {
                            True -> {
                            jr.call(this, "setColor_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_COLOR_DEPTH_565")])
                            Nil
                        }
                            False -> case jr.truth(jr.eq(l_game_feature, jr.get_field(l_open_g_l_feature_factory, "IMAGE_COLOR_DEPTH_8888"))) {
                            True -> {
                            jr.call(this, "setColor_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_COLOR_DEPTH_8888")])
                            Nil
                        }
                            False -> Nil
                        }
                        }
                        }
                        Nil
                    }
                        False -> Nil
                    }
                    jr.set(l_modified, jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
        case jr.truth(case jr.truth(case jr.truth(jr.eq(l_game_feature, jr.get_field(l_open_g_l_feature_factory, "OPENGL_COLOR_DEPTH_4444"))) { True -> jr.JBool(True) False -> jr.eq(l_game_feature, jr.get_field(l_open_g_l_feature_factory, "OPENGL_COLOR_DEPTH_565")) }) { True -> jr.JBool(True) False -> jr.eq(l_game_feature, jr.get_field(l_open_g_l_feature_factory, "OPENGL_COLOR_DEPTH_8888")) }) {
            True -> {
            case jr.truth(jr.call(l_features, "isFeature_1", [l_game_feature])) {
                True -> {
                case jr.truth(jr.ne(jr.call(this, "getColor_0", []), l_game_feature)) {
                    True -> {
                    jr.call(this, "setColor_1", [l_game_feature])
                    jr.set(l_modified, jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
        case jr.truth(case jr.truth(jr.eq(l_game_feature, jr.get_field(l_open_g_l_feature_factory, "OPENGL_AUTO_SELECT"))) { True -> jr.JBool(True) False -> jr.eq(l_game_feature, jr.get_field(l_open_g_l_feature_factory, "OPENGL_MINIMUM")) }) {
            True -> {
            case jr.truth(jr.call(l_features, "isFeature_1", [l_game_feature])) {
                True -> {
                jr.call(this, "setVersionSelector_1", [l_game_feature])
                Nil
            }
                False -> Nil
            }
            jr.set(l_modified, jr.JBool(True))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.get(l_modified)) {
            True -> {
            jr.call(this, "write_0", [])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m17__setopengl(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_opengl] = jargs
        jr.set_field(this, "opengl", l_opengl)
    jr.JNull
}

fn c1_m18__isopengl(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "opengl")
}

fn c1_m19__setimagecolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image_color] = jargs
        jr.set_field(this, "imageColor", l_image_color)
    jr.JNull
}

fn c1_m20__getimagecolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "imageColor")
}

fn c1_m21__setcolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_color] = jargs
        jr.set_field(this, "color", l_color)
    jr.JNull
}

fn c1_m22__getcolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "color")
}

fn c1_m23__setversionselector(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_version_selector] = jargs
        jr.set_field(this, "versionSelector", l_version_selector)
    jr.JNull
}

fn c1_m24__getversionselector(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "versionSelector")
}

fn c1_m25__settype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type] = jargs
        jr.set_field(this, "type", l_type)
    jr.JNull
}

fn c1_m26__gettype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "type")
}

fn c1_m27__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_string_buffer = jr.new("StringMaker", [])
        let l_string_util = jr.call_static("StringUtil", "getInstance_0", [])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" isOpenGL: ")])
        jr.call(l_string_buffer, "appendboolean_1", [jr.call(this, "isOpenGL_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" VersionSelector: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_string_util, "toString_1", [jr.call(this, "getVersionSelector_0", [])])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Type: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_string_util, "toString_1", [jr.call(this, "getType_0", [])])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Image Color: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_string_util, "toString_1", [jr.call(this, "getImageColor_0", [])])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Color: ")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_string_util, "toString_1", [jr.call(this, "getColor_0", [])])])
    jr.call(l_string_buffer, "toString_0", [])
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.try_catch(fn() {
            case jr.truth(jr.call(jr.call_static("FileFactory", "getInstance_0", []), "isFile_1", [jr.get_field(this, "FILE")])) {
                True -> {
                jr.call(this, "read_0", [])
                Nil
            }
                False -> {
                jr.call(this, "write_0", [])
                Nil
            }
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "OpenGLConfiguration",
        "org.allbinary.graphics.opengles.OpenGLConfiguration",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("FILE", jr.JNull), #("commonStrings", jr.JNull), #("tsUtil", jr.JNull), #("opengl", jr.JBool(False)), #("type", jr.JNull), #("imageColor", jr.JNull), #("color", jr.JNull), #("versionSelector", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("read_0", [], False, c1_m13__read), 
            jr.Method("write_0", [], False, c1_m14__write), 
            jr.Method("init_0", [], False, c1_m15__init), 
            jr.Method("update_2", ["Feature", "boolean"], False, c1_m16__update), 
            jr.Method("setOpenGL_1", ["boolean"], False, c1_m17__setopengl), 
            jr.Method("isOpenGL_0", [], False, c1_m18__isopengl), 
            jr.Method("setImageColor_1", ["OpenGLFeature"], False, c1_m19__setimagecolor), 
            jr.Method("getImageColor_0", [], False, c1_m20__getimagecolor), 
            jr.Method("setColor_1", ["OpenGLFeature"], False, c1_m21__setcolor), 
            jr.Method("getColor_0", [], False, c1_m22__getcolor), 
            jr.Method("setVersionSelector_1", ["OpenGLFeature"], False, c1_m23__setversionselector), 
            jr.Method("getVersionSelector_0", [], False, c1_m24__getversionselector), 
            jr.Method("setType_1", ["OpenGLFeature"], False, c1_m25__settype), 
            jr.Method("getType_0", [], False, c1_m26__gettype), 
            jr.Method("toString_0", [], False, c1_m27__tostring), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

