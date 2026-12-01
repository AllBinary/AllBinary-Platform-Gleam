// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class OpenGLESStrings

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m2__initfont(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_width, l_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m3__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_width, l_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m4__drawchar(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_graphics, l_character, l_x, l_y, l_anchor] = jargs
    let l_character = jr.as_c(l_character)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_anchor = jr.as_i(l_anchor)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m5__drawchars(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_graphics, l_data, l_offset, l_length, l_x, l_y, l_anchor] = jargs
    let l_offset = jr.as_i(l_offset)
    let l_length = jr.as_i(l_length)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_anchor = jr.as_i(l_anchor)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m6__drawstring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_graphics, l_string, l_x, l_y, l_anchor] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_anchor = jr.as_i(l_anchor)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m7__drawsubstring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_graphics, l_string, l_offset, l_len, l_x, l_y, l_anchor] = jargs
    let l_offset = jr.as_i(l_offset)
    let l_len = jr.as_i(l_len)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_anchor = jr.as_i(l_anchor)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m8__charwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_ch] = jargs
    let l_ch = jr.as_c(l_ch)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m9__charswidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_ch, l_offset, l_length] = jargs
    let l_offset = jr.as_i(l_offset)
    let l_length = jr.as_i(l_length)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m10__stringwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_string] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m11__stringwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_string, l_offset, l_len] = jargs
    let l_offset = jr.as_i(l_offset)
    let l_len = jr.as_i(l_len)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "OpenGLESStrings",
        "org.allbinary.graphics.opengles.OpenGLESStrings",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("set_1", ["GL10"], False, c1_m1__set), 
            jr.Method("initFont_3", ["GL10", "int", "int"], False, c1_m2__initfont), 
            jr.Method("update_3", ["GL10", "int", "int"], False, c1_m3__update), 
            jr.Method("drawChar_6", ["GL10", "Graphics", "char", "int", "int", "int"], False, c1_m4__drawchar), 
            jr.Method("drawChars_8", ["GL10", "Graphics", "charArr", "int", "int", "int", "int", "int"], False, c1_m5__drawchars), 
            jr.Method("drawString_6", ["GL10", "Graphics", "String", "int", "int", "int"], False, c1_m6__drawstring), 
            jr.Method("drawSubstring_8", ["GL10", "Graphics", "String", "int", "int", "int", "int", "int"], False, c1_m7__drawsubstring), 
            jr.Method("charWidth_1", ["char"], False, c1_m8__charwidth), 
            jr.Method("charsWidth_3", ["charArr", "int", "int"], False, c1_m9__charswidth), 
            jr.Method("stringWidth_1", ["String"], False, c1_m10__stringwidth), 
            jr.Method("stringWidth_3", ["String", "int", "int"], False, c1_m11__stringwidth), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

