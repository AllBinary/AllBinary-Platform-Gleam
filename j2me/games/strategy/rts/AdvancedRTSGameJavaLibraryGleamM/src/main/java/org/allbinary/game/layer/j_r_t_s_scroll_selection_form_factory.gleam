// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RTSScrollSelectionFormFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_form_label, l_items] = jargs
        let l_basic_color_factory = jr.call_static("BasicColorFactory", "getInstance_0", [])
        let l_touch_button_location_helper = jr.new("TouchButtonLocationHelper", [])
        let l_display_info = jr.call_static("DisplayInfoSingleton", "getInstance_0", [])
        let l_menu_x = jr.as_i(jr.add(jr.get_field(jr.call_static("CommonButtons", "getInstance_0", []), "STANDARD_BUTTON_SIZE"), jr.call(l_touch_button_location_helper, "getColumnsRemainderHalf_0", [])))
        let l_width = jr.as_i(jr.sub(jr.call(l_display_info, "getLastWidth_0", []), jr.mul(l_menu_x, jr.JInt(2))))
        let l_menu_rectangle = jr.new("Rectangle", [jr.call(jr.call_static("PointFactory", "getInstance_0", []), "createXY_2", [l_menu_x, jr.JInt(16)]), l_width, jr.get_field(jr.call_static("CommonButtons", "getInstance_0", []), "STANDARD_BUTTON_SIZE")])
    jr.call_static("MultipleScrollSelectionHorizontalForm", "createForm_7", [l_form_label, l_items, l_menu_rectangle, jr.get_field(jr.call_static("FormTypeFactory", "getInstance_0", []), "HORIZONTAL_FORM"), jr.JInt(0), jr.get_field(l_basic_color_factory, "BLACK"), jr.get_field(l_basic_color_factory, "WHITE")])
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RTSScrollSelectionFormFactory",
        "org.allbinary.game.layer.RTSScrollSelectionFormFactory",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("getInstance_2", ["String", "ABCustomItemArr"], True, c1_m1__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

