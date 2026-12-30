// Generated Code Do Not Modify
// package org.allbinary.graphics.font
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class MyFontProcessor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "fontLoaded", jr.JBool(False))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("MyFontProcessor", "instance", jr.new("MyFontProcessor", []))
    jr.JNull
}

fn c1_m1__defaultcharwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_font] = jargs
    jr.as_i(jr.call(l_font, "charWidth_1", [jr.JChar(67)]))
}

fn c1_m2__defaultstringwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_font, l_size] = jargs
    let l_size = jr.as_i(l_size)
    jr.as_i(jr.mul(jr.call_static("MyFontProcessor", "defaultCharWidth_1", [l_font]), l_size))
}

fn c1_m4__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("MyFontProcessor", "instance")
}

fn c1_m6__isfontloaded(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "fontLoaded")
}

fn c1_m7__setfontloaded(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_font_loaded] = jargs
        jr.set_field(this, "fontLoaded", l_font_loaded)
    jr.JNull
}

fn c1_m8__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "MyFontProcessor",
        "org.allbinary.graphics.font.MyFontProcessor",
        "Object",
        [],
        False,
        [#("fontLoaded", jr.JBool(False))],
        [#("instance", jr.JNull)],
        [
            jr.Method("defaultCharWidth_1", ["MidpFont"], True, c1_m1__defaultcharwidth), 
            jr.Method("defaultStringWidth_2", ["MidpFont", "int"], True, c1_m2__defaultstringwidth), 
            jr.Method("getInstance_0", [], True, c1_m4__getinstance), 
            jr.Method("isFontLoaded_0", [], False, c1_m6__isfontloaded), 
            jr.Method("setFontLoaded_1", ["boolean"], False, c1_m7__setfontloaded), 
            jr.Method("process_1", ["Graphics"], False, c1_m8__process), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

