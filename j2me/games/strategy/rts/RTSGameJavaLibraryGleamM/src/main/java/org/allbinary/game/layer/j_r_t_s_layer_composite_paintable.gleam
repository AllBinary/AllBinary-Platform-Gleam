// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RTSLayerCompositePaintable

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "upgradeCost", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "downGradeCost", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "UPGRADE", jr.JStr("Up: $"))
    jr.set_field(this, "DOWNGRADE", jr.JStr("Down: $-"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m7__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        case jr.truth(jr.call(l_rts_layer, "isUpgradeable_0", [])) {
            True -> {
            jr.call(this, "setUpgradeCost_1", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.get_field(this, "UPGRADE")]), "appendint_1", [jr.to_i(jr.call(l_rts_layer, "getUpgradeCost_0", []))]), "toString_0", [])])
            Nil
        }
            False -> {
            jr.call(this, "setUpgradeCost_1", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")])
            Nil
        }
        }
        case jr.truth(jr.call(l_rts_layer, "isDowngradeable_0", [])) {
            True -> {
            jr.call(this, "setDownGradeCost_1", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.get_field(this, "DOWNGRADE")]), "appendint_1", [jr.to_i(jr.call(l_rts_layer, "getDowngradeCost_0", []))]), "toString_0", [])])
            Nil
        }
            False -> {
            jr.call(this, "setDownGradeCost_1", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")])
            Nil
        }
        }
    jr.JNull
}

fn c1_m8__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call(l_graphics, "drawString_4", [jr.call(this, "getDownGradeCost_0", []), jr.get_field(jr.get_field(this, "upgradableRTSLayerHudPaintable"), "textX"), jr.get_field(jr.get_field(this, "upgradableRTSLayerHudPaintable"), "costY1"), jr.JInt(0)])
        jr.call(l_graphics, "drawString_4", [jr.call(this, "getUpgradeCost_0", []), jr.get_field(jr.get_field(this, "upgradableRTSLayerHudPaintable"), "textX"), jr.get_field(jr.get_field(this, "upgradableRTSLayerHudPaintable"), "costY"), jr.JInt(0)])
    jr.JNull
}

fn c1_m9__setupgradecost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_upgrade_cost] = jargs
        jr.set_field(this, "upgradeCost", l_upgrade_cost)
    jr.JNull
}

fn c1_m10__getupgradecost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "upgradeCost")
}

fn c1_m11__setdowngradecost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_down_grade_cost] = jargs
        jr.set_field(this, "downGradeCost", l_down_grade_cost)
    jr.JNull
}

fn c1_m12__getdowngradecost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "downGradeCost")
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_upgradable_r_t_s_layer_hud_paintable] = jargs
    jr.super_init("Paintable", this, [])
    c1_jfields(this)
        jr.set_field(this, "upgradableRTSLayerHudPaintable", l_upgradable_r_t_s_layer_hud_paintable)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RTSLayerCompositePaintable",
        "org.allbinary.game.layer.RTSLayerCompositePaintable",
        "Paintable",
        [],
        False,
        [#("upgradeCost", jr.JNull), #("downGradeCost", jr.JNull), #("UPGRADE", jr.JNull), #("DOWNGRADE", jr.JNull), #("upgradableRTSLayerHudPaintable", jr.JNull)],
        [],
        [
            jr.Method("update_1", ["RTSLayer"], False, c1_m7__update), 
            jr.Method("paint_1", ["Graphics"], False, c1_m8__paint), 
            jr.Method("setUpgradeCost_1", ["String"], False, c1_m9__setupgradecost), 
            jr.Method("getUpgradeCost_0", [], False, c1_m10__getupgradecost), 
            jr.Method("setDownGradeCost_1", ["String"], False, c1_m11__setdowngradecost), 
            jr.Method("getDownGradeCost_0", [], False, c1_m12__getdowngradecost), 
            jr.Method("jinit_1", ["UpgradableRTSLayerHudPaintable"], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

