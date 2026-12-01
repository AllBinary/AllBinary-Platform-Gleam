// Generated Code Do Not Modify
// package org.allbinary.game.layer.building
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class BuildingInfoHudPaintable

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "HEALTH", jr.JStr("Health:"))
    jr.set_field(this, "rtsLayer", jr.get_static("NullPathFindingLayer", "NULL_PATH_FINDING_LAYER"))
    jr.set_field(this, "currentHealth", jr.as_i(jr.JInt(0)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("BuildingInfoHudPaintable", "instance", jr.new("BuildingInfoHudPaintable", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("BuildingInfoHudPaintable", "instance")
}

fn c1_m13__updatemeasurement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        let l_font = jr.call(l_graphics, "getFont_0", [])
        let l_total_length = jr.as_i(jr.add(jr.call(jr.get_field(this, "HEALTH"), "length_0", []), jr.call(jr.call_static("MathUtil", "getInstance_0", []), "getTotalDigits_1", [jr.get_field(this, "currentHealth")])))
        jr.call(jr.get_field(this, "maxHealthHud"), "setX_1", [jr.add(jr.get_inherited(this, "BuildingInfoHudPaintable", "textX"), jr.call_static("MyFontProcessor", "defaultStringWidth_2", [l_font, l_total_length]))])
        jr.set_inherited(this, "BuildingInfoHudPaintable", "myFontProcessor", jr.call_static("MyFontProcessor", "getInstance_0", []))
    jr.JNull
}

fn c1_m14__setbasiccolorp(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_basic_color] = jargs
        jr.call_super("SelectionHudPaintable", this, "setBasicColorP_1", [l_basic_color])
        jr.call(jr.get_field(this, "productivityHud"), "setBasicColorP_1", [l_basic_color])
        jr.call(jr.get_field(this, "efficiencyHud"), "setBasicColorP_1", [l_basic_color])
        jr.call(jr.get_field(this, "healthHud"), "setBasicColorP_1", [l_basic_color])
        jr.call(jr.get_field(this, "maxHealthHud"), "setBasicColorP_1", [l_basic_color])
    jr.JNull
}

fn c1_m15__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call_super("SelectionHudPaintable", this, "paint_1", [l_graphics])
        jr.call(jr.get_inherited(this, "BuildingInfoHudPaintable", "myFontProcessor"), "process_1", [l_graphics])
        jr.call(jr.get_field(this, "productivityHud"), "paint_1", [l_graphics])
        jr.call(jr.get_field(this, "efficiencyHud"), "paint_1", [l_graphics])
        jr.call(jr.get_field(this, "healthHud"), "paint_1", [l_graphics])
        jr.call(jr.get_field(this, "maxHealthHud"), "paint_1", [l_graphics])
        jr.call(jr.call_inherited(this, "BuildingInfoHudPaintable", "getAnimationInterface_0", []), "paintXY_3", [l_graphics, jr.get_inherited(this, "BuildingInfoHudPaintable", "imageX"), jr.get_inherited(this, "BuildingInfoHudPaintable", "y")])
    jr.JNull
}

fn c1_m16__updateselectioninfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_building_layer = jr.get_field(this, "rtsLayer")
        jr.call_inherited(this, "BuildingInfoHudPaintable", "setName_1", [jr.call(l_building_layer, "getName_0", [])])
        jr.call_inherited(this, "BuildingInfoHudPaintable", "setAnimationInterface_1", [jr.call(l_building_layer, "getVerticleBuildAnimationInterface_0", [])])
        jr.call(jr.get_field(this, "productivityHud"), "set_1", [jr.call(l_building_layer, "getProductivity_0", [])])
        jr.call(jr.get_field(this, "efficiencyHud"), "set_1", [jr.div(jr.call(l_building_layer, "getEfficiency_0", []), jr.JInt(100))])
        jr.set_field(this, "currentHealth", jr.as_i(jr.call(jr.call(l_building_layer, "getHealthInterface_0", []), "getHealth_0", [])))
        jr.call(jr.get_field(this, "healthHud"), "set_1", [jr.get_field(this, "currentHealth")])
        jr.set_inherited(this, "BuildingInfoHudPaintable", "myFontProcessor", jr.get_inherited(this, "BuildingInfoHudPaintable", "updateMyFontProcessor"))
        jr.call(jr.get_field(this, "maxHealthHud"), "set_1", [jr.call(jr.call(l_building_layer, "getHealthInterface_0", []), "getMaxHealth_0", [])])
    jr.JNull
}

fn c1_m17__setrtslayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        jr.set_field(this, "rtsLayer", l_rts_layer)
    jr.JNull
}

fn c1_jinit11(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("SelectionHudPaintable", this, [])
    c1_jfields(this)
        let l_number_string_hud_factory = jr.call_static("NumberStringHudFactory", "getInstance_0", [])
        let l_productivity_hud = jr.cell(jr.get_field(l_number_string_hud_factory, "NULL_NUMBER_STRING_HUD"))
        let l_efficiency_hud = jr.cell(jr.get_field(l_number_string_hud_factory, "NULL_NUMBER_STRING_HUD"))
        let l_health_hud = jr.cell(jr.get_field(l_number_string_hud_factory, "NULL_NUMBER_STRING_HUD"))
        let l_max_health_hud = jr.cell(jr.get_field(l_number_string_hud_factory, "NULL_NUMBER_STRING_HUD"))
        jr.try_catch(fn() {
            let l_basic_hud_factory = jr.call_static("BasicHudFactory", "getInstance_0", [])
            let l_basic_color = jr.call_inherited(this, "BuildingInfoHudPaintable", "getBasicColorP_0", [])
            let l_text_x = jr.as_i(jr.get_inherited(this, "BuildingInfoHudPaintable", "textX"))
            let l_y = jr.as_i(jr.get_inherited(this, "BuildingInfoHudPaintable", "y"))
            jr.set(l_productivity_hud, jr.new("BuildingInfoHudPaintable$BuildingNumberHud", [jr.JStr("Productivity:"), jr.JInt(999), l_basic_hud_factory, l_basic_color, l_text_x, l_y, jr.JInt(1), jr.JInt(0), jr.JBool(True)]))
            jr.set(l_efficiency_hud, jr.new("BuildingInfoHudPaintable$BuildingNumberHud", [jr.JStr("Efficiency:"), jr.JInt(999), l_basic_hud_factory, l_basic_color, l_text_x, l_y, jr.JInt(2), jr.JInt(0), jr.JBool(False)]))
            jr.set(l_health_hud, jr.new("BuildingInfoHudPaintable$BuildingNumberHud", [jr.get_field(this, "HEALTH"), jr.JInt(99999), l_basic_hud_factory, l_basic_color, l_text_x, l_y, jr.JInt(3), jr.JInt(0), jr.JBool(True)]))
            jr.set(l_max_health_hud, jr.new("BuildingInfoHudPaintable$BuildingNumberHud", [jr.JStr("/ "), jr.JInt(99999), l_basic_hud_factory, l_basic_color, l_text_x, l_y, jr.JInt(3), jr.add(jr.call(jr.get_field(this, "HEALTH"), "length_0", []), jr.JInt(1)), jr.JBool(False)]))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.get_field(l_common_strings, "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
        jr.set_field(this, "productivityHud", jr.get(l_productivity_hud))
        jr.set_field(this, "efficiencyHud", jr.get(l_efficiency_hud))
        jr.set_field(this, "healthHud", jr.get(l_health_hud))
        jr.set_field(this, "maxHealthHud", jr.get(l_max_health_hud))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BuildingInfoHudPaintable",
        "org.allbinary.game.layer.building.BuildingInfoHudPaintable",
        "SelectionHudPaintable",
        [],
        False,
        [#("logUtil", jr.JNull), #("HEALTH", jr.JNull), #("productivityHud", jr.JNull), #("efficiencyHud", jr.JNull), #("healthHud", jr.JNull), #("maxHealthHud", jr.JNull), #("rtsLayer", jr.JNull), #("currentHealth", jr.JInt(0))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("updateMeasurement_1", ["Graphics"], False, c1_m13__updatemeasurement), 
            jr.Method("setBasicColorP_1", ["BasicColor"], False, c1_m14__setbasiccolorp), 
            jr.Method("paint_1", ["Graphics"], False, c1_m15__paint), 
            jr.Method("updateSelectionInfo_0", [], False, c1_m16__updateselectioninfo), 
            jr.Method("setRtsLayer_1", ["PathFindingLayerInterface"], False, c1_m17__setrtslayer), 
            jr.Method("jinit_0", [], False, c1_jinit11)],
        c1_jfields,
        c1_jclinit,
    )
}

// class BuildingInfoHudPaintable$BuildingNumberHud

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m7__updatemeasurement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
            case jr.truth(jr.not(jr.get_field(this, "positionBeforeMeasurement"))) {
                True -> {
                jr.call_super("NumberStringHud", this, "updateMeasurement_1", [l_graphics])
                Nil
            }
                False -> Nil
            }
            let l_font = jr.call(l_graphics, "getFont_0", [])
            jr.set_inherited(this, "BuildingInfoHudPaintable$BuildingNumberHud", "updateMaxWidth", jr.add(jr.get_field(this, "baseTextX"), jr.mul(jr.get_field(this, "prefixLength"), jr.call(l_font, "getHeight_0", []))))
            jr.set_inherited(this, "BuildingInfoHudPaintable$BuildingNumberHud", "updateMaxHeight", jr.add(jr.get_field(this, "baseY"), jr.mul(jr.get_field(this, "row"), jr.call(l_font, "getHeight_0", []))))
            case jr.truth(jr.get_field(this, "positionBeforeMeasurement")) {
                True -> {
                jr.call_super("NumberStringHud", this, "updateMeasurement_1", [l_graphics])
                Nil
            }
                False -> Nil
            }
    jr.JNull
}

fn c2_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_label, l_maximum, l_basic_hud_factory, l_basic_color, l_base_text_x, l_base_y, l_row, l_prefix_length, l_position_before_measurement] = jargs
    let l_maximum = jr.as_i(l_maximum)
    let l_base_text_x = jr.as_i(l_base_text_x)
    let l_base_y = jr.as_i(l_base_y)
    let l_row = jr.as_i(l_row)
    let l_prefix_length = jr.as_i(l_prefix_length)
            jr.super_init("NumberStringHud", this, [l_label, l_maximum, jr.get_field(l_basic_hud_factory, "ABSOLUTE"), jr.get_field(l_basic_hud_factory, "HORIZONTAL"), jr.JInt(0), l_basic_color])
            c2_jfields(this)
            jr.set_field(this, "baseTextX", jr.as_i(l_base_text_x))
            jr.set_field(this, "baseY", jr.as_i(l_base_y))
            jr.set_field(this, "row", jr.as_i(l_row))
            jr.set_field(this, "prefixLength", jr.as_i(l_prefix_length))
            jr.set_field(this, "positionBeforeMeasurement", l_position_before_measurement)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "BuildingInfoHudPaintable$BuildingNumberHud",
        "org.allbinary.game.layer.building.BuildingInfoHudPaintable$BuildingNumberHud",
        "NumberStringHud",
        [],
        False,
        [#("baseTextX", jr.JInt(0)), #("baseY", jr.JInt(0)), #("row", jr.JInt(0)), #("prefixLength", jr.JInt(0)), #("positionBeforeMeasurement", jr.JBool(False))],
        [],
        [
            jr.Method("updateMeasurement_1", ["Graphics"], False, c2_m7__updatemeasurement), 
            jr.Method("jinit_9", ["String", "int", "BasicHudFactory", "BasicColor", "int", "int", "int", "int", "boolean"], False, c2_jinit6)],
        c2_jfields,
        c2_jclinit,
    )
}

