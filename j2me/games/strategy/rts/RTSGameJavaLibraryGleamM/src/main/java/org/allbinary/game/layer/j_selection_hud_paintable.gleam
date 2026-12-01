// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class SelectionHudPaintable

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "y", jr.as_i(jr.add(jr.get_field(jr.call_static("CommonButtons", "getInstance_0", []), "STANDARD_BUTTON_SIZE"), jr.JInt(17))))
    jr.set_field(this, "updateMyFontProcessor", jr.new("UpdateMyFontProcessor", [this]))
    jr.set_field(this, "myFontProcessor", jr.get_field(this, "updateMyFontProcessor"))
    jr.set_field(this, "basicColor", jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "BLACK"))
    jr.set_field(this, "name", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "animationInterface", jr.call(jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), "getInstance_1", [jr.JInt(0)]))
    jr.set_field(this, "backgroundColor", jr.as_i(jr.call(jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "GREY"), "intValue_0", [])))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m16__updatemeasurement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        let l_common_buttons = jr.call_static("CommonButtons", "getInstance_0", [])
        let l_font = jr.call(l_graphics, "getFont_0", [])
        jr.call(this, "setHeight_1", [jr.add(jr.get_field(l_common_buttons, "STANDARD_BUTTON_SIZE"), jr.call(l_font, "getHeight_0", []))])
        jr.set_field(this, "myFontProcessor", jr.call_static("MyFontProcessor", "getInstance_0", []))
    jr.JNull
}

fn c1_m17__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_common_buttons = jr.call_static("CommonButtons", "getInstance_0", [])
        let l_touch_button_location_helper = jr.new("TouchButtonLocationHelper", [])
        let l_display_info_singleton = jr.call_static("DisplayInfoSingleton", "getInstance_0", [])
        jr.set_field(this, "x", jr.as_i(jr.add(jr.get_field(l_common_buttons, "STANDARD_BUTTON_SIZE"), jr.call(l_touch_button_location_helper, "getColumnsRemainderHalf_0", []))))
        jr.set_field(this, "textX", jr.as_i(jr.add(jr.call(this, "getX_0", []), jr.JInt(4))))
        jr.set_field(this, "width", jr.as_i(jr.sub(jr.call(l_display_info_singleton, "getLastWidth_0", []), jr.mul(jr.call(this, "getX_0", []), jr.JInt(2)))))
        jr.set_field(this, "imageX", jr.as_i(jr.sub(jr.add(jr.call(this, "getWidth_0", []), jr.call(l_touch_button_location_helper, "getColumnsRemainderHalf_0", [])), jr.JInt(10))))
        jr.set_field(this, "myFontProcessor", jr.get_field(this, "updateMyFontProcessor"))
    jr.JNull
}

fn c1_m18__updateselectioninfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m19__updateinfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m20__getprimitivelongutil(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "primitiveLongUtil")
}

fn c1_m21__setanimationinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation_interface] = jargs
        jr.set_field(this, "animationInterface", l_animation_interface)
    jr.JNull
}

fn c1_m22__getanimationinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "animationInterface")
}

fn c1_m23__setname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
        jr.set_field(this, "name", l_name)
    jr.JNull
}

fn c1_m24__getname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "name")
}

fn c1_m25__setbasiccolorp(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_basic_color] = jargs
        jr.set_field(this, "basicColor", l_basic_color)
        jr.call(this, "setColor_1", [jr.call(l_basic_color, "intValue_0", [])])
    jr.JNull
}

fn c1_m26__getbasiccolorp(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "basicColor")
}

fn c1_m27__setcolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_color] = jargs
    let l_color = jr.as_i(l_color)
        jr.set_field(this, "color", jr.as_i(l_color))
    jr.JNull
}

fn c1_m28__getcolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "color"))
}

fn c1_m29__getwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "width"))
}

fn c1_m30__setheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_height] = jargs
    let l_height = jr.as_i(l_height)
        jr.set_field(this, "height", jr.as_i(l_height))
    jr.JNull
}

fn c1_m31__getheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "height"))
}

fn c1_m32__getx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "x"))
}

fn c1_m33__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call(jr.get_field(this, "myFontProcessor"), "process_1", [l_graphics])
        jr.call(l_graphics, "setColor_1", [jr.get_field(this, "backgroundColor")])
        jr.call(l_graphics, "drawRect_4", [jr.call(this, "getX_0", []), jr.get_field(this, "y"), jr.call(this, "getWidth_0", []), jr.call(this, "getHeight_0", [])])
        jr.call(l_graphics, "setColor_1", [jr.call(this, "getColor_0", [])])
        jr.call(l_graphics, "drawString_4", [jr.call(this, "getName_0", []), jr.get_field(this, "textX"), jr.get_field(this, "y"), jr.JInt(0)])
    jr.JNull
}

fn c1_jinit15(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("InitUpdatePaintable", this, [])
    c1_jfields(this)
        jr.call(this, "update_0", [])
        jr.set_field(this, "primitiveLongUtil", jr.call_static("PrimitiveLongUtil", "createPowerOfTen_1", [jr.JInt(10000)]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "SelectionHudPaintable",
        "org.allbinary.game.layer.SelectionHudPaintable",
        "InitUpdatePaintable",
        ["UpdateMyFontInterface"],
        False,
        [#("y", jr.JInt(0)), #("primitiveLongUtil", jr.JNull), #("updateMyFontProcessor", jr.JNull), #("myFontProcessor", jr.JNull), #("x", jr.JInt(0)), #("textX", jr.JInt(0)), #("imageX", jr.JInt(0)), #("basicColor", jr.JNull), #("color", jr.JInt(0)), #("width", jr.JInt(0)), #("height", jr.JInt(0)), #("name", jr.JNull), #("animationInterface", jr.JNull), #("backgroundColor", jr.JInt(0))],
        [],
        [
            jr.Method("updateMeasurement_1", ["Graphics"], False, c1_m16__updatemeasurement), 
            jr.Method("update_0", [], False, c1_m17__update), 
            jr.Method("updateSelectionInfo_0", [], False, c1_m18__updateselectioninfo), 
            jr.Method("updateInfo_0", [], False, c1_m19__updateinfo), 
            jr.Method("getPrimitiveLongUtil_0", [], False, c1_m20__getprimitivelongutil), 
            jr.Method("setAnimationInterface_1", ["Animation"], False, c1_m21__setanimationinterface), 
            jr.Method("getAnimationInterface_0", [], False, c1_m22__getanimationinterface), 
            jr.Method("setName_1", ["String"], False, c1_m23__setname), 
            jr.Method("getName_0", [], False, c1_m24__getname), 
            jr.Method("setBasicColorP_1", ["BasicColor"], False, c1_m25__setbasiccolorp), 
            jr.Method("getBasicColorP_0", [], False, c1_m26__getbasiccolorp), 
            jr.Method("setColor_1", ["int"], False, c1_m27__setcolor), 
            jr.Method("getColor_0", [], False, c1_m28__getcolor), 
            jr.Method("getWidth_0", [], False, c1_m29__getwidth), 
            jr.Method("setHeight_1", ["int"], False, c1_m30__setheight), 
            jr.Method("getHeight_0", [], False, c1_m31__getheight), 
            jr.Method("getX_0", [], False, c1_m32__getx), 
            jr.Method("paint_1", ["Graphics"], False, c1_m33__paint), 
            jr.Method("jinit_0", [], False, c1_jinit15)],
        c1_jfields,
        c1_jclinit,
    )
}

