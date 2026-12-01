// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class OpenGLLogUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "MAX_TEXTURE", jr.JStr(" Max Texture Size: "))
    jr.set_field(this, "LOG_ERROR", jr.JStr("logError"))
    jr.set_field(this, "IMAGE", jr.JStr(" Image: "))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("OpenGLLogUtil", "instance", jr.new("OpenGLLogUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("OpenGLLogUtil", "instance")
}

fn c1_m4__logerror(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl] = jargs
        let l_error = jr.as_i(jr.call(l_gl, "glGetError_0", []))
        case jr.truth(jr.ne(l_error, jr.get_static("GL10", "GL_NO_ERROR"))) {
            True -> {
            let l_string_buffer = jr.new("StringMaker", [])
            jr.call(l_string_buffer, "append_1", [jr.get_field(jr.call_static("OpenGLStrings", "getInstance_0", []), "GL_ERROR_LABEL")])
            jr.call(l_string_buffer, "appendint_1", [l_error])
            case jr.truth(jr.eq(l_error, jr.JInt(1281))) {
                True -> {
                jr.call(l_string_buffer, "append_1", [jr.get_field(this, "MAX_TEXTURE")])
                let l_max_texture_size = jr.new_array("I", 1, [jr.JInt(1)])
                jr.call(l_gl, "glGetIntegerv_3", [jr.get_static("GL10", "GL_MAX_TEXTURE_SIZE"), l_max_texture_size, jr.JInt(0)])
                jr.call(l_string_buffer, "appendint_1", [jr.aget(l_max_texture_size, jr.JInt(0))])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.eq(l_error, jr.JInt(1280))) {
                True -> {
                jr.call_static("PreLogUtil", "put_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.get_field(jr.call_static("OpenGLStrings", "getInstance_0", []), "SET")])
                Nil
            }
                False -> {
                jr.call_static("ForcedLogUtil", "log_2", [jr.call(l_string_buffer, "toString_0", []), this])
                Nil
            }
            }
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m7__logerror(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_image] = jargs
        let l_error = jr.as_i(jr.call(l_gl, "glGetError_0", []))
        case jr.truth(jr.ne(l_error, jr.get_static("GL10", "GL_NO_ERROR"))) {
            True -> {
            let l_string_buffer = jr.new("StringMaker", [])
            jr.call(l_string_buffer, "append_1", [jr.get_field(jr.call_static("OpenGLStrings", "getInstance_0", []), "GL_ERROR_LABEL")])
            jr.call(l_string_buffer, "appendint_1", [l_error])
            case jr.truth(jr.eq(l_error, jr.JInt(1281))) {
                True -> {
                jr.call(l_string_buffer, "append_1", [jr.get_field(this, "MAX_TEXTURE")])
                let l_max_texture_size = jr.new_array("I", 1, [jr.JInt(1)])
                jr.call(l_gl, "glGetIntegerv_3", [jr.get_static("GL10", "GL_MAX_TEXTURE_SIZE"), l_max_texture_size, jr.JInt(0)])
                jr.call(l_string_buffer, "appendint_1", [jr.aget(l_max_texture_size, jr.JInt(0))])
                Nil
            }
                False -> Nil
            }
            jr.call(l_string_buffer, "append_1", [jr.get_field(this, "IMAGE")])
            jr.call(l_string_buffer, "append_1", [jr.call(l_image, "toString_0", [])])
            jr.call_static("PreLogUtil", "put_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.get_field(this, "LOG_ERROR")])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "OpenGLLogUtil",
        "org.allbinary.graphics.opengles.OpenGLLogUtil",
        "Object",
        [],
        False,
        [#("MAX_TEXTURE", jr.JNull), #("LOG_ERROR", jr.JNull), #("IMAGE", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("logError_1", ["GL10"], False, c1_m4__logerror), 
            jr.Method("logError_2", ["GL10", "MidpImage"], False, c1_m7__logerror), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

