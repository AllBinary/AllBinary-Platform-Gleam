// Generated Code Do Not Modify
// package org.allbinary.image.opengles
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class OpenGLImageCache

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "imageCache", jr.call_static("ImageCacheFactory", "getInstance_0", []))
    jr.set_field(this, "preResourceImageUtil", jr.call_static("PreResourceImageUtil", "getInstance_0", []))
    jr.set_field(this, "gl", jr.get_static("NullGL10", "NULL_GL10"))
    jr.set_field(this, "lock_OpenGLImageCache", jr.new("SynchObject", []))
    jr.set_field(this, "list", jr.new("BasicArrayListD", []))
    jr.set_field(this, "renderer", jr.new("AllBinaryRendererBase3", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m8__addlistener(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_renderer] = jargs
        jr.set_field(this, "renderer", l_renderer)
    jr.JNull
}

fn c1_m9__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl] = jargs
        jr.set_field(this, "gl", l_gl)
        jr.monitor(jr.get_field(this, "lock_OpenGLImageCache"), fn() {
            {
                let l_index = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(this, "list"), "size_0", []), jr.JInt(1))))
                jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
                let l_open_g_l_e_s_image = jr.aget(jr.get_field(jr.get_field(this, "list"), "objectArray"), jr.get(l_index))
                case jr.truth(jr.ne(l_open_g_l_e_s_image, jr.get_static("OpenGLESImage", "NULL_OPENGL_IMAGE"))) {
                    True -> {
                    jr.call(l_open_g_l_e_s_image, "set_1", [l_gl])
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
    jr.JNull
}

fn c1_m10__createimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_caller, l_width, l_height] = jargs
    let l_width = jr.cell(jr.as_i(l_width))
    let l_height = jr.cell(jr.as_i(l_height))
        let l_texture_size = jr.cell(jr.as_i(jr.get(l_width)))
        case jr.truth(jr.gt(jr.get(l_height), jr.get(l_width))) {
            True -> {
            jr.set(l_texture_size, jr.as_i(jr.get(l_height)))
            Nil
        }
            False -> Nil
        }
        jr.while_simple(fn() { jr.ne(jr.rem(jr.get(l_texture_size), jr.JInt(4)), jr.JInt(0)) }, fn() {
            jr.incr(fn() { jr.get(l_texture_size) }, fn(jv) { jr.set(l_texture_size, jv) }, 1, True)
            Nil
        })
        jr.set(l_width, jr.as_i(jr.get(l_texture_size)))
        jr.set(l_height, jr.as_i(jr.get(l_texture_size)))
        let l_image2 = jr.call(jr.get_field(this, "imageCache"), "get_3", [l_caller, jr.get(l_width), jr.get(l_height)])
        let l_image = jr.call(jr.get_field(this, "preResourceImageUtil"), "encapsulate_1", [l_image2])
        jr.monitor(jr.get_field(this, "lock_OpenGLImageCache"), fn() {
            case jr.truth(jr.ne(l_image, jr.get_static("NullImage", "NULL_IMAGE"))) {
                True -> {
                jr.call(jr.get_field(this, "list"), "add_1", [l_image])
                Nil
            }
                False -> Nil
            }
            Nil
        })
    l_image
}

fn c1_m11__createimagefrominputstream(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key, l_input_stream] = jargs
        let l_cached_image = jr.call(jr.get_field(this, "imageCache"), "getWithKey_1", [l_key])
        let l_image = jr.call(jr.get_field(this, "preResourceImageUtil"), "encapsulate_1", [l_cached_image])
        jr.monitor(jr.get_field(this, "lock_OpenGLImageCache"), fn() {
            case jr.truth(jr.ne(l_image, jr.get_static("NullImage", "NULL_IMAGE"))) {
                True -> {
                jr.call(jr.get_field(this, "list"), "add_1", [l_image])
                Nil
            }
                False -> Nil
            }
            Nil
        })
    l_image
}

fn c1_m12__getglp(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "gl")
}

fn c1_m13__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image] = jargs
        jr.try_catch(fn() {
            jr.monitor(jr.get_field(this, "lock_OpenGLImageCache"), fn() {
                case jr.truth(jr.call(jr.get_field(this, "list"), "contains_1", [l_image])) {
                    True -> {
                    jr.throw(jr.new("RuntimeException", []))
                    Nil
                }
                    False -> Nil
                }
                jr.call(jr.get_field(this, "list"), "add_1", [l_image])
                Nil
            })
            jr.call(jr.get_field(this, "renderer"), "add_1", [l_image])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "OpenGLImageCache", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "OpenGLImageCache", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "OpenGLImageCache", "commonStrings"), "INIT"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("ImageCache", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "OpenGLImageCache",
        "org.allbinary.image.opengles.OpenGLImageCache",
        "ImageCache",
        [],
        False,
        [#("imageCache", jr.JNull), #("preResourceImageUtil", jr.JNull), #("gl", jr.JNull), #("lock_OpenGLImageCache", jr.JNull), #("list", jr.JNull), #("renderer", jr.JNull)],
        [],
        [
            jr.Method("addListener_1", ["Object"], False, c1_m8__addlistener), 
            jr.Method("update_1", ["GL10"], False, c1_m9__update), 
            jr.Method("createImage_3", ["String", "int", "int"], False, c1_m10__createimage), 
            jr.Method("createImageFromInputStream_2", ["Object", "InputStream"], False, c1_m11__createimagefrominputstream), 
            jr.Method("getGlP_0", [], False, c1_m12__getglp), 
            jr.Method("init_1", ["MidpImage"], False, c1_m13__init), 
            jr.Method("jinit_0", [], False, c1_jinit7)],
        c1_jfields,
        c1_jclinit,
    )
}

