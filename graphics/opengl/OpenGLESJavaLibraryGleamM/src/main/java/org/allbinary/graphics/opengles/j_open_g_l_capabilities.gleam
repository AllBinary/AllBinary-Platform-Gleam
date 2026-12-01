// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class OpenGLCapabilities

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "CUSTOM_GL_SURFACE_VIEW", jr.JBool(True))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "initialized", jr.JBool(False))
    jr.set_field(this, "glVersionString", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
    jr.set_field(this, "glShaderVersionString", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
    jr.set_field(this, "shaderVersion", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "glRenderer", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
    jr.set_field(this, "glVendor", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
    jr.set_field(this, "glExtensions", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
    jr.set_field(this, "acceleratedString", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
    jr.set_field(this, "maxTextureSize", jr.as_i(jr.JInt(64)))
    jr.set_field(this, "VERSION_1_0", jr.JStr("1.0"))
    jr.set_field(this, "VERSION_1_1", jr.JStr("1.1"))
    jr.set_field(this, "VERSION_2_0", jr.JStr("2.0"))
    jr.set_field(this, "VERSION_3_0", jr.JStr("3.0"))
    jr.set_field(this, "VERSION_3_1", jr.JStr("3.1"))
    jr.set_field(this, "VERSION_3_2", jr.JStr("3.2"))
    jr.set_field(this, "VERSION_HIGHER_THAN_EXISTS", jr.JStr("999.999"))
    jr.set_field(this, "VERSION_UNK", jr.JStr("Unk"))
    jr.set_field(this, "GL_EXT_GPU_SHADER_100", jr.JStr("GL_ARB_shading_language_100"))
    jr.set_field(this, "GL_EXT_GPU_SHADER4", jr.JStr("GL_EXT_gpu_shader4"))
    jr.set_field(this, "glVersion", jr.get_field(this, "glVersionString"))
    jr.set_field(this, "glInstanceVersion", jr.get_field(this, "VERSION_UNK"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("OpenGLCapabilities", "instance", jr.new("OpenGLCapabilities", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("OpenGLCapabilities", "instance")
}

fn c1_m34__isinitialized(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "initialized")
}

fn c1_m35__requireinitialization(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m36__initcapabilities(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl] = jargs
        let l__m_e_t_h_o_d___n_a_m_e = jr.JStr("initGLCapabilities")
        jr.try_catch(fn() {
            let l_features = jr.call_static("Features", "getInstance_0", [])
            let l_open_g_l_feature_factory = jr.call_static("OpenGLFeatureFactory", "getInstance_0", [])
            let l_open_g_l_image_specific_factory = jr.call_static("OpenGLImageSpecificFactory", "getInstance_0", [])
            let l_string_buffer = jr.new("StringMaker", [])
            jr.set_field(this, "glVersionString", jr.call(l_gl, "glGetString_1", [jr.get_static("GL10", "GL_VERSION")]))
            let l__g_l___s_h_a_d_i_n_g___l_a_n_g_u_a_g_e___v_e_r_s_i_o_n = jr.as_i(jr.JInt(jr.wrap_i(0x8b8c)))
            jr.set_field(this, "glShaderVersionString", jr.call(l_gl, "glGetString_1", [l__g_l___s_h_a_d_i_n_g___l_a_n_g_u_a_g_e___v_e_r_s_i_o_n]))
            case jr.truth(jr.eq(jr.get_field(this, "glShaderVersionString"), jr.JNull)) {
                True -> {
                jr.set_field(this, "glShaderVersionString", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
                Nil
            }
                False -> Nil
            }
            jr.try_catch(fn() {
                case jr.truth(case jr.truth(jr.ne(jr.get_field(this, "glShaderVersionString"), jr.JNull)) { True -> jr.ge(jr.call(jr.get_field(this, "glShaderVersionString"), "indexOf_1", [jr.JChar(46)]), jr.JInt(0)) False -> jr.JBool(False) }) {
                    True -> {
                    let l_start_index = jr.as_i(jr.call(jr.get_field(this, "glShaderVersionString"), "lastIndexOf_1", [jr.JChar(32)]))
                    case jr.truth(jr.ge(l_start_index, jr.JInt(0))) {
                        True -> {
                        jr.set_field(this, "glShaderVersionString", jr.call(jr.get_field(this, "glShaderVersionString"), "substring_1", [jr.add(l_start_index, jr.JInt(1))]))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.set_field(this, "shaderVersion", jr.as_i(jr.call_static("Integer", "parseInt_1", [jr.call(jr.get_field(this, "glShaderVersionString"), "replace_2", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "PERIOD"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")])])))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
                jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, l__m_e_t_h_o_d___n_a_m_e, l_e])
                Nil
            } })], fn() { Nil })
            jr.set_field(this, "glRenderer", jr.call(l_gl, "glGetString_1", [jr.get_static("GL10", "GL_RENDERER")]))
            jr.set_field(this, "glVendor", jr.call(l_gl, "glGetString_1", [jr.get_static("GL10", "GL_VENDOR")]))
            jr.set_field(this, "glExtensions", jr.call(l_gl, "glGetString_1", [jr.get_static("GL10", "GL_EXTENSIONS")]))
            case jr.truth(jr.ge(jr.call(jr.get_field(this, "glExtensions"), "indexOf_1", [jr.get_field(this, "GL_EXT_GPU_SHADER_100")]), jr.JInt(0))) {
                True -> {
                jr.set_field(this, "glExtensionGPUShader100", jr.JBool(True))
                Nil
            }
                False -> {
                jr.set_field(this, "glExtensionGPUShader100", jr.JBool(False))
                Nil
            }
            }
            case jr.truth(jr.ge(jr.call(jr.get_field(this, "glExtensions"), "indexOf_1", [jr.get_field(this, "GL_EXT_GPU_SHADER4")]), jr.JInt(0))) {
                True -> {
                jr.set_field(this, "glExtensionGPUShader4", jr.JBool(True))
                Nil
            }
                False -> {
                jr.set_field(this, "glExtensionGPUShader4", jr.JBool(False))
                Nil
            }
            }
            case jr.truth(jr.eq(jr.get_field(this, "glRenderer"), jr.JNull)) {
                True -> {
                jr.set_field(this, "glRenderer", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ge(jr.call(jr.call(jr.get_field(this, "glRenderer"), "toLowerCase_0", []), "indexOf_1", [jr.JStr("pixelflinger")]), jr.JInt(0))) {
                True -> {
                jr.set_field(this, "acceleratedString", jr.concat(jr.JStr("Probably Not for "), jr.get_field(this, "glRenderer")))
                jr.set_field(this, "possiblyAccelerated", jr.JBool(False))
                Nil
            }
                False -> {
                jr.set_field(this, "acceleratedString", jr.concat(jr.JStr("Probably for "), jr.get_field(this, "glRenderer")))
                jr.set_field(this, "possiblyAccelerated", jr.JBool(True))
                Nil
            }
            }
            jr.set_field(this, "glExtensionDrawTexture", jr.JBool(False))
            case jr.truth(jr.eq(jr.get_field(this, "glVersionString"), jr.JNull)) {
                True -> {
                jr.set_field(this, "glVersionString", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
                jr.set_field(this, "glVersion", jr.get_field(this, "VERSION_UNK"))
                Nil
            }
                False -> case jr.truth(jr.ge(jr.call(jr.get_field(this, "glVersionString"), "indexOf_1", [jr.JStr(" 1.0")]), jr.JInt(0))) {
                True -> {
                jr.set_field(this, "glVersion", jr.get_field(this, "VERSION_1_0"))
                Nil
            }
                False -> case jr.truth(jr.ge(jr.call(jr.get_field(this, "glVersionString"), "indexOf_1", [jr.JStr(" 1.1")]), jr.JInt(0))) {
                True -> {
                jr.set_field(this, "glVersion", jr.get_field(this, "VERSION_1_1"))
                Nil
            }
                False -> {
                jr.set_field(this, "glVersion", jr.get_field(this, "VERSION_UNK"))
                Nil
            }
            }
            }
            }
            case jr.truth(jr.instance_of(l_gl, "GL11")) {
                True -> {
                jr.set_field(this, "glInstanceVersion", jr.get_field(this, "VERSION_1_1"))
                Nil
            }
                False -> case jr.truth(jr.instance_of(l_gl, "GL10")) {
                True -> {
                jr.set_field(this, "glInstanceVersion", jr.get_field(this, "VERSION_1_0"))
                Nil
            }
                False -> Nil
            }
            }
            case jr.truth(jr.eq(jr.get_field(this, "glVendor"), jr.JNull)) {
                True -> {
                jr.set_field(this, "glVendor", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.eq(jr.get_field(this, "glExtensions"), jr.JNull)) {
                True -> {
                jr.set_field(this, "glExtensions", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.get_field(this, "possiblyAccelerated")) {
                True -> {
                jr.call_static("PreLogUtil", "put_3", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("VBO:?")]), "appendboolean_1", [jr.eq(jr.get_field(this, "glInstanceVersion"), jr.get_field(this, "VERSION_1_1"))]), "append_1", [jr.JStr("||")]), "appendboolean_1", [jr.call(this, "isExtension_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_VERTEX_BUFFER_OBJECT")])]), "toString_0", []), this, l__m_e_t_h_o_d___n_a_m_e])
                case jr.truth(case jr.truth(jr.eq(jr.get_field(this, "glInstanceVersion"), jr.get_field(this, "VERSION_1_1"))) { True -> jr.JBool(True) False -> jr.call(this, "isExtension_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_VERTEX_BUFFER_OBJECT")]) }) {
                    True -> {
                    case jr.truth(jr.call_static("AndroidUtil", "isAndroid_0", [])) {
                        True -> {
                        jr.call_static("PreLogUtil", "put_3", [jr.JStr("VBO implementation was detected, but disabled by default for Android"), this, l__m_e_t_h_o_d___n_a_m_e])
                        Nil
                    }
                        False -> {
                        jr.call_static("PreLogUtil", "put_3", [jr.JStr("VBO implementation was detected, but disabled for now"), this, l__m_e_t_h_o_d___n_a_m_e])
                        Nil
                    }
                    }
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            let l_string_util = jr.call_static("StringUtil", "getInstance_0", [])
            case jr.truth(jr.call(l_features, "isDefault_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_AUTO_SELECT")])) {
                True -> {
                case jr.truth(jr.get_field(this, "vertexBufferObjectSupport")) {
                    True -> {
                    jr.call(l_open_g_l_image_specific_factory, "setImageFactory_1", [jr.new("OpenGLESGL11VBOImageFactory", [])])
                    Nil
                }
                    False -> {
                    jr.call(l_string_buffer, "append_1", [jr.JStr("OpenGL is on but ")])
                    jr.call(l_string_buffer, "append_1", [jr.call(l_string_util, "toString_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_DRAW_TEXTURE")])])
                    jr.call(l_string_buffer, "append_1", [jr.JStr(" was not available")])
                    jr.call_static("PreLogUtil", "put_3", [jr.call(l_string_buffer, "toString_0", []), this, l__m_e_t_h_o_d___n_a_m_e])
                    jr.call(l_open_g_l_image_specific_factory, "setImageFactory_1", [jr.new("OpenGLESGL10ImageFactory", [])])
                    Nil
                }
                }
                Nil
            }
                False -> {
                jr.call(l_string_buffer, "append_1", [jr.call(l_string_util, "toString_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_AUTO_SELECT")])])
                jr.call(l_string_buffer, "append_1", [jr.JStr(" is not on")])
                jr.call_static("PreLogUtil", "put_3", [jr.call(l_string_buffer, "toString_0", []), this, l__m_e_t_h_o_d___n_a_m_e])
                jr.call(l_open_g_l_image_specific_factory, "setImageFactory_1", [jr.new("OpenGLESGL10ImageFactory", [])])
                Nil
            }
            }
            let l_max_texture_size_array = jr.new_array("I", 1, [jr.JInt(1)])
            jr.call(l_gl, "glGetIntegerv_3", [jr.get_static("GL10", "GL_MAX_TEXTURE_SIZE"), l_max_texture_size_array, jr.JInt(0)])
            jr.set_field(this, "maxTextureSize", jr.as_i(jr.aget(l_max_texture_size_array, jr.JInt(0))))
            jr.set_field(this, "initialized", jr.JBool(True))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, l__m_e_t_h_o_d___n_a_m_e, l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m37__isextension(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_feature] = jargs
    jr.method(fn() {
            let l_index = jr.as_i(jr.call(jr.get_field(this, "glExtensions"), "indexOf_1", [jr.call(l_game_feature, "getName_0", [])]))
            case jr.truth(jr.ge(l_index, jr.JInt(0))) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(False))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m38__isglextensiondrawtexture(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "requireInitialization_0", [])
    jr.get_field(this, "glExtensionDrawTexture")
}

fn c1_m39__isglextensiongpushader100(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "glExtensionGPUShader100")
}

fn c1_m40__isglextensiongpushader4(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "requireInitialization_0", [])
    jr.get_field(this, "glExtensionGPUShader4")
}

fn c1_m41__getglversion(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "requireInitialization_0", [])
    jr.get_field(this, "glVersion")
}

fn c1_m42__getglversionstring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "requireInitialization_0", [])
    jr.get_field(this, "glVersionString")
}

fn c1_m43__getglshaderversion(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "requireInitialization_0", [])
    jr.get_field(this, "glShaderVersionString")
}

fn c1_m44__isglthreeddrawtexture(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "requireInitialization_0", [])
    jr.get_field(this, "glThreedDrawTexture")
}

fn c1_m45__getglrenderer(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "requireInitialization_0", [])
    jr.get_field(this, "glRenderer")
}

fn c1_m46__isvertexbufferobjectsupport(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "requireInitialization_0", [])
    jr.get_field(this, "vertexBufferObjectSupport")
}

fn c1_m47__istexturesizevalid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width_and_height] = jargs
    let l_width_and_height = jr.as_i(l_width_and_height)
    jr.method(fn() {
            jr.call(this, "requireInitialization_0", [])
            case jr.truth(jr.ge(jr.get_field(this, "maxTextureSize"), l_width_and_height)) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m48__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_common_seps = jr.call_static("CommonSeps", "getInstance_0", [])
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.JStr("GL_VERSION: ")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(this, "glVersionString")])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" GL_SHADING_LANGUAGE_VERSION: ")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(this, "glShaderVersionString")])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" GL_RENDERER: ")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(this, "glRenderer")])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" GL_VENDOR: ")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(this, "glVendor")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(l_common_seps, "NEW_LINE")])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Is Accelerated: ")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(this, "acceleratedString")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(l_common_seps, "NEW_LINE")])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" VBO Support: ")])
        jr.call(l_string_buffer, "appendboolean_1", [jr.call(this, "isVertexBufferObjectSupport_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(l_common_seps, "NEW_LINE")])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Max Texture Size: ")])
        jr.call(l_string_buffer, "appendint_1", [jr.get_field(this, "maxTextureSize")])
        jr.call(l_string_buffer, "append_1", [jr.get_field(l_common_seps, "NEW_LINE")])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" GL_EXTENSIONS: ")])
        jr.try_catch(fn() {
            let l_tokenizer = jr.new("Tokenizer", [jr.get_field(l_common_seps, "SPACE")])
            let l_list = jr.call(l_tokenizer, "getTokensFromString_2", [jr.get_field(this, "glExtensions"), jr.new("BasicArrayListD", [])])
            let l_size = jr.as_i(jr.call(l_list, "size_0", []))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.call(l_string_buffer, "append_1", [jr.get_field(l_common_seps, "NEW_LINE")])
                jr.call(l_string_buffer, "append_1", [jr.call(jr.get_field(this, "stringUtil"), "toString_1", [jr.aget(jr.get_field(l_list, "objectArray"), jr.get(l_index))])])
                Nil
            })
                Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call_static("PreLogUtil", "putOE_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.get_field(l_common_strings, "TOSTRING"), l_e])
            Nil
        } })], fn() { Nil })
    jr.call(l_string_buffer, "toString_0", [])
}

fn c1_jinit33(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "OpenGLCapabilities",
        "org.allbinary.graphics.opengles.OpenGLCapabilities",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("CUSTOM_GL_SURFACE_VIEW", jr.JBool(False)), #("stringUtil", jr.JNull), #("initialized", jr.JBool(False)), #("glVersionString", jr.JNull), #("glShaderVersionString", jr.JNull), #("shaderVersion", jr.JInt(0)), #("glRenderer", jr.JNull), #("glVendor", jr.JNull), #("glExtensions", jr.JNull), #("possiblyAccelerated", jr.JBool(False)), #("acceleratedString", jr.JNull), #("maxTextureSize", jr.JInt(0)), #("VERSION_1_0", jr.JNull), #("VERSION_1_1", jr.JNull), #("VERSION_2_0", jr.JNull), #("VERSION_3_0", jr.JNull), #("VERSION_3_1", jr.JNull), #("VERSION_3_2", jr.JNull), #("VERSION_HIGHER_THAN_EXISTS", jr.JNull), #("VERSION_UNK", jr.JNull), #("GL_EXT_GPU_SHADER_100", jr.JNull), #("GL_EXT_GPU_SHADER4", jr.JNull), #("glVersion", jr.JNull), #("glInstanceVersion", jr.JNull), #("glExtensionDrawTexture", jr.JBool(False)), #("glThreedDrawTexture", jr.JBool(False)), #("glExtensionGPUShader4", jr.JBool(False)), #("glExtensionGPUShader100", jr.JBool(False)), #("vertexBufferObjectSupport", jr.JBool(False))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("isInitialized_0", [], False, c1_m34__isinitialized), 
            jr.Method("requireInitialization_0", [], False, c1_m35__requireinitialization), 
            jr.Method("initCapabilities_1", ["GL10"], False, c1_m36__initcapabilities), 
            jr.Method("isExtension_1", ["OpenGLFeature"], False, c1_m37__isextension), 
            jr.Method("isGlExtensionDrawTexture_0", [], False, c1_m38__isglextensiondrawtexture), 
            jr.Method("isGlExtensionGPUShader100_0", [], False, c1_m39__isglextensiongpushader100), 
            jr.Method("isGlExtensionGPUShader4_0", [], False, c1_m40__isglextensiongpushader4), 
            jr.Method("getGlVersion_0", [], False, c1_m41__getglversion), 
            jr.Method("getGlVersionString_0", [], False, c1_m42__getglversionstring), 
            jr.Method("getGlShaderVersion_0", [], False, c1_m43__getglshaderversion), 
            jr.Method("isGlThreedDrawTexture_0", [], False, c1_m44__isglthreeddrawtexture), 
            jr.Method("getGlRenderer_0", [], False, c1_m45__getglrenderer), 
            jr.Method("isVertexBufferObjectSupport_0", [], False, c1_m46__isvertexbufferobjectsupport), 
            jr.Method("isTextureSizeValid_1", ["int"], False, c1_m47__istexturesizevalid), 
            jr.Method("toString_0", [], False, c1_m48__tostring), 
            jr.Method("jinit_0", [], False, c1_jinit33)],
        c1_jfields,
        c1_jclinit,
    )
}

