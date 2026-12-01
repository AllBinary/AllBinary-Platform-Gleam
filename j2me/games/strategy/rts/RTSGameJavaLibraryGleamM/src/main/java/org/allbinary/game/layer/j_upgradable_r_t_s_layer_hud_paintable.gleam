// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class UpgradableRTSLayerHudPaintable

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "PERCENT", jr.JStr("%"))
    jr.set_field(this, "rtsLayer", jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
    jr.set_field(this, "percentCompleteArray", jr.call(jr.call_static("CharArrayFactory", "getInstance_0", []), "getZeroCharArray_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("UpgradableRTSLayerHudPaintable", "instance", jr.new("UpgradableRTSLayerHudPaintable", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("UpgradableRTSLayerHudPaintable", "instance")
}

fn c1_m12__updatemeasurement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call_super("SelectionHudPaintable", this, "updateMeasurement_1", [l_graphics])
        let l_font = jr.call(l_graphics, "getFont_0", [])
        jr.set_field(this, "charHeight", jr.as_i(jr.call(l_font, "getHeight_0", [])))
        jr.set_field(this, "charWidth", jr.as_i(jr.call_static("MyFontProcessor", "defaultCharWidth_1", [l_font])))
    jr.JNull
}

fn c1_m13__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_super("SelectionHudPaintable", this, "update_0", [])
        let l_common_buttons = jr.call_static("CommonButtons", "getInstance_0", [])
        jr.set_field(this, "costY", jr.as_i(jr.add(jr.get_inherited(this, "UpgradableRTSLayerHudPaintable", "y"), jr.get_field(l_common_buttons, "STANDARD_BUTTON_SIZE"))))
        jr.set_field(this, "costY1", jr.as_i(jr.sub(jr.add(jr.get_inherited(this, "UpgradableRTSLayerHudPaintable", "y"), jr.get_field(l_common_buttons, "STANDARD_BUTTON_SIZE")), jr.get_field(this, "charHeight"))))
        jr.set_field(this, "percentCompleteX2", jr.as_i(jr.sub(jr.add(jr.get_inherited(this, "UpgradableRTSLayerHudPaintable", "imageX"), jr.get_field(l_common_buttons, "STANDARD_BUTTON_SIZE")), jr.get_field(this, "charWidth"))))
        let l_display_info_singleton = jr.call_static("DisplayInfoSingleton", "getInstance_0", [])
        case jr.truth(jr.gt(jr.call(l_display_info_singleton, "getLastWidth_0", []), jr.JInt(320))) {
            True -> {
            jr.set_field(this, "rtsLayerCompositePaintableLateInit", jr.new("UpgradableWideRTSLayerPaintable", [this]))
            Nil
        }
            False -> {
            jr.set_field(this, "rtsLayerCompositePaintableLateInit", jr.new("RTSLayerCompositePaintable", [this]))
            Nil
        }
        }
    jr.JNull
}

fn c1_m14__updateselectioninfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_rts_layer = jr.call(this, "getRtsLayer_0", [])
        jr.call(jr.get_field(this, "rtsLayerCompositePaintableLateInit"), "update_1", [l_rts_layer])
        jr.call_inherited(this, "UpgradableRTSLayerHudPaintable", "setAnimationInterface_1", [jr.call(l_rts_layer, "getVerticleBuildAnimationInterface_0", [])])
        jr.call_inherited(this, "UpgradableRTSLayerHudPaintable", "setName_1", [jr.call(l_rts_layer, "getName_0", [])])
    jr.JNull
}

fn c1_m19__updateinfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_rts_layer = jr.call(this, "getRtsLayer_0", [])
        jr.set_field(this, "percentComplete", jr.as_i(jr.call(l_rts_layer, "getPercentComplete_0", [])))
        case jr.truth(jr.lt(jr.get_field(this, "percentComplete"), jr.JInt(10))) {
            True -> {
            jr.set_field(this, "percentCompleteX", jr.as_i(jr.JInt(32)))
            Nil
        }
            False -> case jr.truth(jr.lt(jr.get_field(this, "percentComplete"), jr.JInt(100))) {
            True -> {
            jr.set_field(this, "percentCompleteX", jr.as_i(jr.JInt(24)))
            Nil
        }
            False -> {
            jr.set_field(this, "percentCompleteX", jr.as_i(jr.JInt(16)))
            Nil
        }
        }
        }
        jr.set_field(this, "percentCompleteArray", jr.call(jr.call_inherited(this, "UpgradableRTSLayerHudPaintable", "getPrimitiveLongUtil_0", []), "getCharArray_1", [jr.get_field(this, "percentComplete")]))
        jr.set_field(this, "currentTotalDigits", jr.as_i(jr.call(jr.call_inherited(this, "UpgradableRTSLayerHudPaintable", "getPrimitiveLongUtil_0", []), "getCurrentTotalDigits_0", [])))
    jr.JNull
}

fn c1_m20__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call_super("SelectionHudPaintable", this, "paint_1", [l_graphics])
        jr.call(jr.get_field(this, "rtsLayerCompositePaintableLateInit"), "paint_1", [l_graphics])
        jr.call(l_graphics, "drawChars_6", [jr.get_field(this, "percentCompleteArray"), jr.JInt(0), jr.get_field(this, "currentTotalDigits"), jr.add(jr.get_inherited(this, "UpgradableRTSLayerHudPaintable", "imageX"), jr.get_field(this, "percentCompleteX")), jr.get_field(this, "costY"), jr.JInt(0)])
        jr.call(l_graphics, "drawString_4", [jr.get_field(this, "PERCENT"), jr.get_field(this, "percentCompleteX2"), jr.get_field(this, "costY"), jr.JInt(0)])
        jr.call(jr.call_inherited(this, "UpgradableRTSLayerHudPaintable", "getAnimationInterface_0", []), "paintXY_3", [l_graphics, jr.get_inherited(this, "UpgradableRTSLayerHudPaintable", "imageX"), jr.get_inherited(this, "UpgradableRTSLayerHudPaintable", "y")])
    jr.JNull
}

fn c1_m21__setrtslayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        jr.set_field(this, "rtsLayer", l_rts_layer)
    jr.JNull
}

fn c1_m22__getrtslayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "rtsLayer")
}

fn c1_jinit11(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("SelectionHudPaintable", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "UpgradableRTSLayerHudPaintable",
        "org.allbinary.game.layer.UpgradableRTSLayerHudPaintable",
        "SelectionHudPaintable",
        [],
        False,
        [#("PERCENT", jr.JNull), #("rtsLayer", jr.JNull), #("costY", jr.JInt(0)), #("costY1", jr.JInt(0)), #("percentCompleteX2", jr.JInt(0)), #("rtsLayerCompositePaintableLateInit", jr.JNull), #("charHeight", jr.JInt(0)), #("charWidth", jr.JInt(0)), #("percentComplete", jr.JInt(0)), #("percentCompleteX", jr.JInt(0)), #("percentCompleteArray", jr.JNull), #("currentTotalDigits", jr.JInt(0))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("updateMeasurement_1", ["Graphics"], False, c1_m12__updatemeasurement), 
            jr.Method("update_0", [], False, c1_m13__update), 
            jr.Method("updateSelectionInfo_0", [], False, c1_m14__updateselectioninfo), 
            jr.Method("updateInfo_0", [], False, c1_m19__updateinfo), 
            jr.Method("paint_1", ["Graphics"], False, c1_m20__paint), 
            jr.Method("setRtsLayer_1", ["RTSLayer"], False, c1_m21__setrtslayer), 
            jr.Method("getRtsLayer_0", [], False, c1_m22__getrtslayer), 
            jr.Method("jinit_0", [], False, c1_jinit11)],
        c1_jfields,
        c1_jclinit,
    )
}

