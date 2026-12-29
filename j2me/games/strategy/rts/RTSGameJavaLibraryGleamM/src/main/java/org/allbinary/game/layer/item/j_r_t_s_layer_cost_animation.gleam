// Generated Code Do Not Modify
// package org.allbinary.game.layer.item
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RTSLayerCostAnimation

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "primitiveLongUtil", jr.call_static("PrimitiveLongUtil", "createPowerOfTen_1", [jr.JInt(10000)]))
    jr.set_field(this, "DOLLAR", jr.JStr("$"))
    jr.set_field(this, "myFontProcessor", jr.new("UpdateMyFontProcessor", [this]))
    jr.set_field(this, "costString", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_CHAR_ARRAY"))
    jr.set_field(this, "fontHeight", jr.as_i(jr.JInt(0)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m12__updatemeasurement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        let l_font = jr.call(l_graphics, "getFont_0", [])
        jr.set_field(this, "fontHeight", jr.as_i(jr.call(l_font, "getHeight_0", [])))
        jr.set_field(this, "adjustedCostX", jr.as_i(jr.call(l_font, "stringWidth_1", [jr.get_field(this, "DOLLAR")])))
        jr.set_field(this, "myFontProcessor", jr.call_static("MyFontProcessor", "getInstance_0", []))
    jr.JNull
}

fn c1_m13__onevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event] = jargs
        jr.call_static("ForcedLogUtil", "log_2", [jr.get_field(jr.call_static("EventStrings", "getInstance_0", []), "PERFORMANCE_MESSAGE"), this])
    jr.JNull
}

fn c1_m14__ontechevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event] = jargs
        jr.try_catch(fn() {
            jr.call(this, "update_0", [])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.JStr("onTechEvent"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m15__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "len", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "costString", jr.call(jr.get_field(this, "primitiveLongUtil"), "getCharArray_1", [jr.call(jr.get_field(this, "layerInterfaceFactoryInterface"), "getCost_0", [])]))
        jr.set_field(this, "len", jr.as_i(jr.call(jr.get_field(this, "primitiveLongUtil"), "getCurrentTotalDigits_0", [])))
    jr.JNull
}

fn c1_m16__paintxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.call(jr.get_field(this, "myFontProcessor"), "process_1", [l_graphics])
        jr.call_super("Animation", this, "paintXY_3", [l_graphics, l_x, l_y])
        let l_adjusted_cost_y = jr.as_i(jr.sub(jr.call(jr.get_field(this, "image"), "getHeight_0", []), jr.get_field(this, "fontHeight")))
        let l_xa = jr.as_i(jr.add(l_x, jr.JInt(2)))
        jr.call(l_graphics, "drawString_4", [jr.get_field(this, "DOLLAR"), l_xa, jr.add(l_y, l_adjusted_cost_y), jr.JInt(0)])
        jr.call(l_graphics, "drawChars_6", [jr.get_field(this, "costString"), jr.JInt(0), jr.get_field(this, "len"), jr.add(l_x, jr.get_field(this, "adjustedCostX")), jr.add(l_y, l_adjusted_cost_y), jr.JInt(0)])
    jr.JNull
}

fn c1_jinit11(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image, l_layer_interface_factory_interface] = jargs
    jr.super_init("Animation", this, [])
    c1_jfields(this)
        jr.set_field(this, "image", l_image)
        jr.set_field(this, "layerInterfaceFactoryInterface", l_layer_interface_factory_interface)
        jr.call(this, "update_0", [])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RTSLayerCostAnimation",
        "org.allbinary.game.layer.item.RTSLayerCostAnimation",
        "Animation",
        ["TechEventListenerInterface", "UpdateMyFontInterface"],
        False,
        [#("logUtil", jr.JNull), #("primitiveLongUtil", jr.JNull), #("DOLLAR", jr.JNull), #("image", jr.JNull), #("layerInterfaceFactoryInterface", jr.JNull), #("myFontProcessor", jr.JNull), #("costString", jr.JNull), #("len", jr.JInt(0)), #("adjustedCostX", jr.JInt(0)), #("fontHeight", jr.JInt(0))],
        [],
        [
            jr.Method("updateMeasurement_1", ["Graphics"], False, c1_m12__updatemeasurement), 
            jr.Method("onEvent_1", ["AllBinaryEventObject"], False, c1_m13__onevent), 
            jr.Method("onTechEvent_1", ["AllBinaryEventObject"], False, c1_m14__ontechevent), 
            jr.Method("update_0", [], False, c1_m15__update), 
            jr.Method("paintXY_3", ["Graphics", "int", "int"], False, c1_m16__paintxy), 
            jr.Method("jinit_2", ["MidpImage", "CostLayerInterfaceFactoryInterface"], False, c1_jinit11)],
        c1_jfields,
        c1_jclinit,
    )
}

