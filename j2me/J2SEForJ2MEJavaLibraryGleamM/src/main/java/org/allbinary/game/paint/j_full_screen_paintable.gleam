// Generated Code Do Not Modify
// package org.allbinary.game.paint
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class FullScreenPaintable

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "displayInfo", jr.call_static("DisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "myFontProcessor", jr.new("UpdateMyFontProcessor", [this]))
    jr.set_field(this, "FULLSCREEN_TEXT", jr.JStr("F11 - Toggle Fullscreen"))
    jr.set_field(this, "anchor", jr.as_i(jr.get_static("Anchor", "TOP_LEFT")))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.new("FullScreenPaintable", [])
}

fn c1_m9__updatemeasurement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        let l_font = jr.call(l_graphics, "getFont_0", [])
        jr.set_field(this, "Y", jr.as_i(jr.mul(jr.JInt(4), jr.call(l_font, "getHeight_0", []))))
        jr.set_field(this, "beginWidth", jr.as_i(jr.shr(jr.call(l_font, "stringWidth_1", [jr.get_field(this, "FULLSCREEN_TEXT")]), jr.JInt(1))))
        jr.set_field(this, "myFontProcessor", jr.call_static("MyFontProcessor", "getInstance_0", []))
    jr.JNull
}

fn c1_m10__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call(jr.get_field(this, "myFontProcessor"), "process_1", [l_graphics])
        let l_half_width = jr.as_i(jr.call(jr.get_field(this, "displayInfo"), "getLastHalfWidth_0", []))
        let l_height = jr.as_i(jr.call(jr.get_field(this, "displayInfo"), "getLastHeight_0", []))
        jr.call(l_graphics, "drawString_4", [jr.get_field(this, "FULLSCREEN_TEXT"), jr.sub(l_half_width, jr.get_field(this, "beginWidth")), jr.sub(l_height, jr.get_field(this, "Y")), jr.get_field(this, "anchor")])
    jr.JNull
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Paintable", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "FullScreenPaintable",
        "org.allbinary.game.paint.FullScreenPaintable",
        "Paintable",
        ["UpdateMyFontInterface"],
        False,
        [#("displayInfo", jr.JNull), #("myFontProcessor", jr.JNull), #("FULLSCREEN_TEXT", jr.JNull), #("anchor", jr.JInt(0)), #("Y", jr.JInt(0)), #("beginWidth", jr.JInt(0))],
        [],
        [
            jr.Method("getInstance_0", [], True, c1_m1__getinstance), 
            jr.Method("updateMeasurement_1", ["Graphics"], False, c1_m9__updatemeasurement), 
            jr.Method("paint_1", ["Graphics"], False, c1_m10__paint), 
            jr.Method("jinit_0", [], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}

