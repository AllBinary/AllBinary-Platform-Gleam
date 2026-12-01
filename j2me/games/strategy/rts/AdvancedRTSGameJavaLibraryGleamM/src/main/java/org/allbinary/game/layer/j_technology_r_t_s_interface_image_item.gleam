// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class TechnologyRTSInterfaceImageItem

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "primitiveLongUtil", jr.call_static("PrimitiveLongUtil", "createPowerOfTen_1", [jr.JInt(10000)]))
    jr.set_field(this, "LEVEL", jr.JStr("Level"))
    jr.set_field(this, "COST", jr.JStr("Cost"))
    jr.set_field(this, "DOLLAR", jr.JStr("$"))
    jr.set_field(this, "myFontProcessor", jr.new("UpdateMyFontProcessor", [this]))
    jr.set_field(this, "costString", jr.call(jr.call_static("CharArrayFactory", "getInstance_0", []), "getZeroCharArray_0", []))
    jr.set_field(this, "levelString", jr.call(jr.call_static("CharArrayFactory", "getInstance_0", []), "getZeroCharArray_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m17__updatemeasurement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        let l_font = jr.call(l_graphics, "getFont_0", [])
        let l_font_height = jr.as_i(jr.call(l_font, "getHeight_0", []))
        let l_image_height = jr.cell(jr.as_i(jr.JInt(0)))
        let l_image = jr.call_inherited(this, "TechnologyRTSInterfaceImageItem", "getImage_0", [])
        case jr.truth(jr.ne(l_image, jr.get_static("NullImage", "NULL_IMAGE"))) {
            True -> {
            jr.set(l_image_height, jr.as_i(jr.call(l_image, "getHeight_0", [])))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "adjustedCostLabelY", jr.as_i(jr.sub(jr.add(jr.neg(jr.get_inherited(this, "TechnologyRTSInterfaceImageItem", "yOffset")), jr.get(l_image_height)), jr.mul(jr.JInt(3), l_font_height))))
        jr.set_field(this, "adjustedCostY", jr.as_i(jr.sub(jr.add(jr.neg(jr.get_inherited(this, "TechnologyRTSInterfaceImageItem", "yOffset")), jr.get(l_image_height)), jr.mul(jr.JInt(2), l_font_height))))
        jr.set_field(this, "adjustedCostX", jr.as_i(jr.add(jr.JInt(2), jr.mul(jr.call(jr.get_field(this, "DOLLAR"), "length_0", []), jr.sub(l_font_height, jr.JInt(1))))))
        jr.set_field(this, "adjustedLevelY", jr.as_i(jr.sub(jr.add(jr.neg(jr.get_inherited(this, "TechnologyRTSInterfaceImageItem", "yOffset")), jr.get(l_image_height)), l_font_height)))
        jr.set_field(this, "adjustedLevelX", jr.as_i(jr.add(jr.JInt(2), jr.mul(jr.call(jr.get_field(this, "LEVEL"), "length_0", []), jr.sub(l_font_height, jr.JInt(1))))))
        jr.set_field(this, "myFontProcessor", jr.call_static("MyFontProcessor", "getInstance_0", []))
    jr.JNull
}

fn c1_m18__getrtsinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "rtsInterface")
}

fn c1_m19__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "costString", jr.call(jr.get_field(this, "primitiveLongUtil"), "getCharArray_1", [jr.call(jr.call(this, "getRtsInterface_0", []), "getUpgradeCost_0", [])]))
        jr.set_field(this, "levelString", jr.call(jr.get_field(this, "primitiveLongUtil"), "getCharArray_1", [jr.call(jr.call(this, "getRtsInterface_0", []), "getLevel_0", [])]))
    jr.JNull
}

fn c1_m20__paintxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.call(jr.get_field(this, "myFontProcessor"), "process_1", [l_graphics])
        jr.call_super("ABCustomImageItem", this, "paintXY_3", [l_graphics, l_x, l_y])
        let l_xa = jr.as_i(jr.add(l_x, jr.JInt(2)))
        jr.call(l_graphics, "drawString_4", [jr.get_field(this, "COST"), l_xa, jr.add(l_y, jr.get_field(this, "adjustedCostLabelY")), jr.JInt(0)])
        jr.call(l_graphics, "drawString_4", [jr.get_field(this, "DOLLAR"), l_xa, jr.add(l_y, jr.get_field(this, "adjustedCostY")), jr.JInt(0)])
        jr.call(l_graphics, "drawChars_6", [jr.get_field(this, "costString"), jr.JInt(0), jr.get_field(this, "costLength"), jr.add(l_x, jr.get_field(this, "adjustedCostX")), jr.add(l_y, jr.get_field(this, "adjustedCostY")), jr.JInt(0)])
        jr.call(l_graphics, "drawString_4", [jr.get_field(this, "LEVEL"), l_xa, jr.add(l_y, jr.get_field(this, "adjustedLevelY")), jr.JInt(0)])
        jr.call(l_graphics, "drawChars_6", [jr.get_field(this, "levelString"), jr.JInt(0), jr.get_field(this, "levelLength"), jr.add(l_x, jr.get_field(this, "adjustedLevelX")), jr.add(l_y, jr.get_field(this, "adjustedLevelY")), jr.JInt(0)])
    jr.JNull
}

fn c1_jinit16(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_label, l_img, l_layout, l_alt_text, l_basic_color, l_rts_interface] = jargs
    let l_layout = jr.as_i(l_layout)
        jr.super_init("ABCustomImageItem", this, [l_label, l_img, l_layout, l_alt_text, l_basic_color, jr.JInt(0)])
        c1_jfields(this)
        jr.set_field(this, "rtsInterface", l_rts_interface)
        jr.call(this, "update_0", [])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "TechnologyRTSInterfaceImageItem",
        "org.allbinary.game.layer.TechnologyRTSInterfaceImageItem",
        "ABCustomImageItem",
        ["UpdateMyFontInterface"],
        False,
        [#("rtsInterface", jr.JNull), #("primitiveLongUtil", jr.JNull), #("LEVEL", jr.JNull), #("COST", jr.JNull), #("DOLLAR", jr.JNull), #("myFontProcessor", jr.JNull), #("costString", jr.JNull), #("costLength", jr.JInt(0)), #("levelString", jr.JNull), #("levelLength", jr.JInt(0)), #("adjustedCostLabelY", jr.JInt(0)), #("adjustedCostX", jr.JInt(0)), #("adjustedCostY", jr.JInt(0)), #("adjustedLevelX", jr.JInt(0)), #("adjustedLevelY", jr.JInt(0))],
        [],
        [
            jr.Method("updateMeasurement_1", ["Graphics"], False, c1_m17__updatemeasurement), 
            jr.Method("getRtsInterface_0", [], False, c1_m18__getrtsinterface), 
            jr.Method("update_0", [], False, c1_m19__update), 
            jr.Method("paintXY_3", ["Graphics", "int", "int"], False, c1_m20__paintxy), 
            jr.Method("jinit_6", ["String", "Image", "int", "String", "BasicColor", "RTSInterface"], False, c1_jinit16)],
        c1_jfields,
        c1_jclinit,
    )
}

