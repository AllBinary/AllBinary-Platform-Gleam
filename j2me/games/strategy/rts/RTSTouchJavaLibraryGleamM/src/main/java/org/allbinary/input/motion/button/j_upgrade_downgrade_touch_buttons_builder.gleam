// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class UpgradeDowngradeTouchButtonsBuilder

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__getlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.try_catch(fn() {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "UpgradeDowngradeTouchButtonsBuilder", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "UpgradeDowngradeTouchButtonsBuilder", "commonStrings"), "CONSTRUCTOR")])
            let l_list = jr.new("BasicArrayListD", [])
            let l_touch_button_location_helper = jr.new("TouchButtonLocationHelper", [])
            let l_cell_position_factory = jr.call_static("CellPositionFactory", "getInstance_0", [])
            let l_basic_touch_button_cell_position_factory = jr.new("BasicTouchButtonCellPositionFactory", [])
            case jr.truth(case jr.truth(jr.ne(jr.get_field(l_basic_touch_button_cell_position_factory, "SECOND_FROM_TOP_LEFT"), jr.get_field(l_cell_position_factory, "NONE"))) { True -> jr.ne(jr.get_field(l_basic_touch_button_cell_position_factory, "SECOND_FROM_TOP_RIGHT"), jr.get_field(l_cell_position_factory, "NONE")) False -> jr.JBool(False) }) {
                True -> {
                let l_common_buttons = jr.call_static("CommonButtons", "getInstance_0", [])
                let l__u_p = jr.call_static("TouchButton", "createButton_6", [jr.get_field(jr.call_static("BasicTouchInputFactory", "getInstance_0", []), "SPECIAL_BUTTON_TWO"), jr.call_static("TouchButtonUpgradeResource", "getInstance_0", []), jr.get_field(l_common_buttons, "NORMAL_BUTTON"), jr.get_field(l_basic_touch_button_cell_position_factory, "SECOND_FROM_TOP_LEFT"), jr.call(l_touch_button_location_helper, "getColumnsRemainderHalf_0", []), jr.call(l_touch_button_location_helper, "getRowsRemainderHalf_0", [])])
                let l__d_o_w_n = jr.call_static("TouchButton", "createButton_6", [jr.get_field(jr.call_static("BasicTouchInputFactory", "getInstance_0", []), "SPECIAL_BUTTON_ONE"), jr.call_static("TouchButtonDowngradeResource", "getInstance_0", []), jr.get_field(l_common_buttons, "NORMAL_BUTTON"), jr.get_field(l_basic_touch_button_cell_position_factory, "SECOND_FROM_TOP_RIGHT"), jr.call(l_touch_button_location_helper, "getColumnsRemainderHalf_0", []), jr.call(l_touch_button_location_helper, "getRowsRemainderHalf_0", [])])
                jr.call(l_list, "add_1", [l__u_p])
                jr.call(l_list, "add_1", [l__d_o_w_n])
                Nil
            }
                False -> Nil
            }
            jr.ret(l_list)
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "UpgradeDowngradeTouchButtonsBuilder", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "UpgradeDowngradeTouchButtonsBuilder", "commonStrings"), "CONSTRUCTOR"), l_e])
            jr.ret(jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getImmutableInstance_0", []))
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BaseTouchInput", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "UpgradeDowngradeTouchButtonsBuilder",
        "org.allbinary.input.motion.button.UpgradeDowngradeTouchButtonsBuilder",
        "BaseTouchInput",
        [],
        False,
        [#("logUtil", jr.JNull)],
        [],
        [
            jr.Method("getList_0", [], False, c1_m2__getlist), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

