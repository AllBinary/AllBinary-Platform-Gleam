// Generated Code Do Not Modify
// package org.allbinary.game.layer.item
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RTSLayerTextAnimation

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "myFontProcessor", jr.new("UpdateMyFontProcessor", [this]))
    jr.set_field(this, "fontHeight", jr.as_i(jr.JInt(0)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m6__updatemeasurement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        let l_font = jr.call(l_graphics, "getFont_0", [])
        jr.set_field(this, "fontHeight", jr.as_i(jr.call(l_font, "getHeight_0", [])))
        jr.set_field(this, "myFontProcessor", jr.call_static("MyFontProcessor", "getInstance_0", []))
    jr.JNull
}

fn c1_m7__paintxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.call(jr.get_field(this, "myFontProcessor"), "process_1", [l_graphics])
        jr.call_super("Animation", this, "paintXY_3", [l_graphics, l_x, l_y])
        let l_adjusted_cost_y = jr.as_i(jr.sub(jr.call(jr.get_field(this, "image"), "getHeight_0", []), jr.get_field(this, "fontHeight")))
        jr.call(l_graphics, "drawString_4", [jr.get_field(this, "text"), l_x, jr.add(l_y, l_adjusted_cost_y), jr.JInt(0)])
    jr.JNull
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_text, l_image] = jargs
    jr.super_init("Animation", this, [])
    c1_jfields(this)
        jr.set_field(this, "text", l_text)
        jr.set_field(this, "image", l_image)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RTSLayerTextAnimation",
        "org.allbinary.game.layer.item.RTSLayerTextAnimation",
        "Animation",
        ["UpdateMyFontInterface"],
        False,
        [#("image", jr.JNull), #("text", jr.JNull), #("myFontProcessor", jr.JNull), #("fontHeight", jr.JInt(0))],
        [],
        [
            jr.Method("updateMeasurement_1", ["Graphics"], False, c1_m6__updatemeasurement), 
            jr.Method("paintXY_3", ["Graphics", "int", "int"], False, c1_m7__paintxy), 
            jr.Method("jinit_2", ["String", "MidpImage"], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

