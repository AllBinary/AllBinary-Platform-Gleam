// Generated Code Do Not Modify
// package org.allbinary.graphics.form
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class CommandCurrentSelectionForm

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "commandFormColors", jr.call_static("CommandFormColors", "getInstance_0", []))
    jr.set_field(this, "selectedAnimationArray", jr.new_array("L", 1, [jr.JInt(16)]))
    jr.set_field(this, "unSelectedAnimationArray", jr.new_array("L", 1, [jr.JInt(16)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__centeredleft(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width] = jargs
    let l_width = jr.as_i(l_width)
    jr.as_i(jr.div(jr.sub(jr.call(jr.get_inherited(this, "CommandCurrentSelectionForm", "rectangle"), "getMaxX_0", []), l_width), jr.JInt(2)))
}

fn c1_m4__getxverticalform(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_item, l_dx, l_dy] = jargs
    let l_index = jr.as_i(l_index)
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
        let l_button_width = jr.as_i(jr.sub(jr.add(jr.call(l_item, "getMinimumWidth_0", []), jr.get_inherited(this, "CommandCurrentSelectionForm", "border")), jr.get_static("CommandCurrentSelectionForm", "BUTTON_GAP")))
    jr.as_i(jr.add(jr.add(jr.sub(jr.call(this, "centeredLeft_1", [l_button_width]), l_dx), jr.get_inherited(this, "CommandCurrentSelectionForm", "halfBorder")), jr.get_static("CommandCurrentSelectionForm", "BUTTON_GAP")))
}

fn c1_m5__getselectedindexforpointverticaldx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_item, l_dx, l_dy] = jargs
    let l_index = jr.as_i(l_index)
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
    jr.as_i(jr.call(this, "centeredLeft_1", [jr.add(jr.call(l_item, "getMinimumWidth_0", []), jr.get_inherited(this, "CommandCurrentSelectionForm", "border"))]))
}

fn c1_m9__updatemeasurement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call(this, "updateAll_2", [l_graphics, jr.call_inherited(this, "CommandCurrentSelectionForm", "getAllitems_0", [])])
        jr.call_super("ScrollCurrentSelectionForm", this, "updateMeasurement_1", [l_graphics])
    jr.JNull
}

fn c1_m10__initanimations(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_null_animation = jr.call(jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), "getInstance_1", [jr.JInt(0)])
        {
            let l_index = jr.cell(jr.as_i(jr.alen(jr.get_field(this, "selectedAnimationArray"))))
            jr.for_simple(fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.aset(jr.get_field(this, "selectedAnimationArray"), jr.get(l_index), l_null_animation)
            Nil
        })
            Nil
        }
        {
            let l_index = jr.cell(jr.as_i(jr.alen(jr.get_field(this, "unSelectedAnimationArray"))))
            jr.for_simple(fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.aset(jr.get_field(this, "unSelectedAnimationArray"), jr.get(l_index), l_null_animation)
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m11__addall(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_items] = jargs
        {
            let l_index = jr.cell(jr.as_i(jr.alen(l_items)))
            jr.for_simple(fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.call(this, "addAt_2", [jr.get(l_index), jr.aget(l_items, jr.get(l_index))])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m12__addat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_item] = jargs
    let l_index = jr.as_i(l_index)
        let l_basic_color_factory = jr.call_static("BasicColorFactory", "getInstance_0", [])
        let l_button_color = jr.get_field(l_basic_color_factory, "TRANSPARENT_GREY")
        let l_selected_button_color = jr.get_field(l_basic_color_factory, "TRANSPARENT_RED")
        let l_width = jr.as_i(jr.call(l_item, "getMinimumWidth_0", []))
        let l_height = jr.as_i(jr.call(l_item, "getMinimumHeight_0", []))
        let l_adjusted_border = jr.cell(jr.as_i(jr.get_static("CommandCurrentSelectionForm", "BUTTON_GAP")))
        let l_offset = jr.as_i(jr.neg(jr.add(jr.get_inherited(this, "CommandCurrentSelectionForm", "halfBorder"), jr.get(l_adjusted_border))))
        let l_rect_width = jr.as_i(jr.sub(jr.add(l_width, jr.get_inherited(this, "CommandCurrentSelectionForm", "border")), jr.get(l_adjusted_border)))
        let l_rect_height = jr.as_i(jr.sub(jr.add(l_height, jr.get_inherited(this, "CommandCurrentSelectionForm", "border")), jr.get(l_adjusted_border)))
        case jr.truth(case jr.truth(jr.call_static("J2MEUtil", "isJ2ME_0", [])) { True -> jr.JBool(True) False -> jr.call_static("J2MEUtil", "isHTML_0", []) }) {
            True -> {
            jr.aset(jr.get_field(this, "selectedAnimationArray"), l_index, jr.new("RectangleAdjustedAnimation", [l_rect_width, l_rect_height, l_offset, l_offset, l_selected_button_color]))
            Nil
        }
            False -> {
            jr.aset(jr.get_field(this, "selectedAnimationArray"), l_index, jr.new("RectangleFilledAdjustedAnimation", [l_rect_width, l_rect_height, l_offset, l_offset, l_selected_button_color]))
            Nil
        }
        }
        jr.set(l_adjusted_border, jr.as_i(jr.JInt(4)))
        case jr.truth(case jr.truth(jr.call_static("J2MEUtil", "isJ2ME_0", [])) { True -> jr.JBool(True) False -> jr.call_static("J2MEUtil", "isHTML_0", []) }) {
            True -> {
            jr.aset(jr.get_field(this, "unSelectedAnimationArray"), l_index, jr.new("RectangleAdjustedAnimation", [l_rect_width, l_rect_height, l_offset, l_offset, l_button_color]))
            Nil
        }
            False -> {
            jr.aset(jr.get_field(this, "unSelectedAnimationArray"), l_index, jr.new("RectangleFilledAdjustedAnimation", [l_rect_width, l_rect_height, l_offset, l_offset, l_button_color]))
            Nil
        }
        }
    jr.JNull
}

fn c1_m13__updateall(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_items] = jargs
        {
            let l_index = jr.cell(jr.as_i(jr.alen(l_items)))
            jr.for_simple(fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.call(jr.aget(l_items, jr.get(l_index)), "preMeasurement_1", [l_graphics])
            jr.call(this, "updateAt_2", [jr.get(l_index), jr.aget(l_items, jr.get(l_index))])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m14__updateat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_item] = jargs
    let l_index = jr.as_i(l_index)
        let l_basic_color_factory = jr.call_static("BasicColorFactory", "getInstance_0", [])
        let l_button_color = jr.get_field(l_basic_color_factory, "TRANSPARENT_GREY")
        let l_selected_button_color = jr.get_field(l_basic_color_factory, "TRANSPARENT_RED")
        let l_width = jr.as_i(jr.call(l_item, "getMinimumWidth_0", []))
        let l_height = jr.as_i(jr.call(l_item, "getMinimumHeight_0", []))
        let l_adjusted_border = jr.cell(jr.as_i(jr.get_static("CommandCurrentSelectionForm", "BUTTON_GAP")))
        let l_offset = jr.as_i(jr.neg(jr.add(jr.get_inherited(this, "CommandCurrentSelectionForm", "halfBorder"), jr.get(l_adjusted_border))))
        let l_rect_width = jr.as_i(jr.sub(jr.add(l_width, jr.get_inherited(this, "CommandCurrentSelectionForm", "border")), jr.get(l_adjusted_border)))
        let l_rect_height = jr.as_i(jr.sub(jr.add(l_height, jr.get_inherited(this, "CommandCurrentSelectionForm", "border")), jr.get(l_adjusted_border)))
        case jr.truth(case jr.truth(jr.call_static("J2MEUtil", "isJ2ME_0", [])) { True -> jr.JBool(True) False -> jr.call_static("J2MEUtil", "isHTML_0", []) }) {
            True -> {
            let l_rectangle_adjusted_animation = jr.aget(jr.get_field(this, "selectedAnimationArray"), l_index)
            jr.call(l_rectangle_adjusted_animation, "setWidth_1", [l_rect_width])
            jr.call(l_rectangle_adjusted_animation, "setHeight_1", [l_rect_height])
            jr.call(l_rectangle_adjusted_animation, "setOffsetX_1", [l_offset])
            jr.call(l_rectangle_adjusted_animation, "setOffsetY_1", [l_offset])
            jr.call(l_rectangle_adjusted_animation, "setBasicColorP_1", [l_selected_button_color])
            Nil
        }
            False -> {
            let l_rectangle_adjusted_animation = jr.aget(jr.get_field(this, "selectedAnimationArray"), l_index)
            jr.call(l_rectangle_adjusted_animation, "setWidth_1", [l_rect_width])
            jr.call(l_rectangle_adjusted_animation, "setHeight_1", [l_rect_height])
            jr.call(l_rectangle_adjusted_animation, "setOffsetX_1", [l_offset])
            jr.call(l_rectangle_adjusted_animation, "setOffsetY_1", [l_offset])
            jr.call(l_rectangle_adjusted_animation, "setBasicColorP_1", [l_selected_button_color])
            Nil
        }
        }
        jr.set(l_adjusted_border, jr.as_i(jr.JInt(4)))
        case jr.truth(case jr.truth(jr.call_static("J2MEUtil", "isJ2ME_0", [])) { True -> jr.JBool(True) False -> jr.call_static("J2MEUtil", "isHTML_0", []) }) {
            True -> {
            let l_rectangle_adjusted_animation = jr.aget(jr.get_field(this, "unSelectedAnimationArray"), l_index)
            jr.call(l_rectangle_adjusted_animation, "setWidth_1", [l_rect_width])
            jr.call(l_rectangle_adjusted_animation, "setHeight_1", [l_rect_height])
            jr.call(l_rectangle_adjusted_animation, "setOffsetX_1", [l_offset])
            jr.call(l_rectangle_adjusted_animation, "setOffsetY_1", [l_offset])
            jr.call(l_rectangle_adjusted_animation, "setBasicColorP_1", [l_button_color])
            Nil
        }
            False -> {
            let l_rectangle_adjusted_animation = jr.aget(jr.get_field(this, "unSelectedAnimationArray"), l_index)
            jr.call(l_rectangle_adjusted_animation, "setWidth_1", [l_rect_width])
            jr.call(l_rectangle_adjusted_animation, "setHeight_1", [l_rect_height])
            jr.call(l_rectangle_adjusted_animation, "setOffsetX_1", [l_offset])
            jr.call(l_rectangle_adjusted_animation, "setOffsetY_1", [l_offset])
            jr.call(l_rectangle_adjusted_animation, "setBasicColorP_1", [l_button_color])
            Nil
        }
        }
    jr.JNull
}

fn c1_m15__getselectedcommand(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_index = jr.as_i(jr.call_super("ScrollCurrentSelectionForm", this, "getSelectedIndex_0", []))
        let l_command_text_item = jr.call_inherited(this, "CommandCurrentSelectionForm", "get_1", [l_index])
    jr.call(l_command_text_item, "getCommand_0", [])
}

fn c1_m16__append(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_item] = jargs
        let l_result = jr.as_i(jr.call_super("ScrollCurrentSelectionForm", this, "append_1", [l_item]))
        jr.call(this, "addAt_2", [l_result, l_item])
    jr.as_i(l_result)
}

fn c1_m17__delete(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_item_num] = jargs
    let l_item_num = jr.as_i(l_item_num)
        jr.call_super("ScrollCurrentSelectionForm", this, "delete_1", [l_item_num])
    jr.JNull
}

fn c1_m18__deleteall(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "initAnimations_0", [])
        jr.call_super("ScrollCurrentSelectionForm", this, "deleteAll_0", [])
    jr.JNull
}

fn c1_m19__insert(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_item_num, l_item] = jargs
    let l_item_num = jr.as_i(l_item_num)
        jr.call_super("ScrollCurrentSelectionForm", this, "insert_2", [l_item_num, l_item])
    jr.JNull
}

fn c1_m20__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_item_num, l_item] = jargs
    let l_item_num = jr.as_i(l_item_num)
        jr.call_super("ScrollCurrentSelectionForm", this, "set_2", [l_item_num, l_item])
    jr.JNull
}

fn c1_m21__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call(jr.get_inherited(this, "CommandCurrentSelectionForm", "myFontProcessor"), "process_1", [l_graphics])
        jr.call_super("ScrollCurrentSelectionForm", this, "paint_1", [l_graphics])
    jr.JNull
}

fn c1_m22__paintbutton(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_index, l_item, l_x, l_y, l_button_basic_color] = jargs
    let l_index = jr.as_i(l_index)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_offset = jr.as_i(jr.add(jr.get_inherited(this, "CommandCurrentSelectionForm", "halfBorder"), jr.get_static("CommandCurrentSelectionForm", "BUTTON_GAP")))
        let l_width = jr.as_i(jr.sub(jr.add(jr.call(l_item, "getMinimumWidth_0", []), jr.get_inherited(this, "CommandCurrentSelectionForm", "border")), jr.get_static("CommandCurrentSelectionForm", "BUTTON_GAP")))
        let l_height = jr.as_i(jr.sub(jr.add(jr.call(l_item, "getMinimumHeight_0", []), jr.get_inherited(this, "CommandCurrentSelectionForm", "border")), jr.get_static("CommandCurrentSelectionForm", "BUTTON_GAP")))
        jr.call(l_graphics, "setColor_1", [jr.call(l_button_basic_color, "intValue_0", [])])
        jr.call(l_graphics, "fillRect_4", [jr.sub(l_x, l_offset), jr.sub(l_y, l_offset), l_width, l_height])
        jr.call(l_graphics, "setColor_1", [jr.call(jr.call(jr.get_field(this, "commandFormColors"), "getTextBasicColor_0", []), "intValue_0", [])])
        jr.call(l_graphics, "drawRect_4", [jr.sub(l_x, l_offset), jr.sub(l_y, l_offset), l_width, l_height])
        jr.call(l_item, "paintUnselected_3", [l_graphics, jr.add(jr.sub(l_x, l_offset), jr.shr(jr.sub(l_width, jr.call(jr.call(l_graphics, "getFont_0", []), "stringWidth_1", [jr.call(l_item, "getLabel_0", [])])), jr.JInt(1))), jr.add(jr.sub(l_y, l_offset), jr.shr(jr.sub(l_height, jr.call(l_item, "getMinimumHeight_0", [])), jr.JInt(1)))])
    jr.as_i(jr.call(jr.get_inherited(this, "CommandCurrentSelectionForm", "scrollSelectionFormFormTypeItemIndexPaintable"), "paint_5", [l_graphics, l_index, l_item, l_x, l_y]))
}

fn c1_m23__paintitem(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_index, l_item, l_x, l_y] = jargs
    let l_index = jr.as_i(l_index)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "commandFormColors"), "isSet_0", [])) {
            True -> {
            jr.ret(jr.as_i(jr.call(this, "paintButton_6", [l_graphics, l_index, l_item, l_x, l_y, jr.call(jr.get_field(this, "commandFormColors"), "getSelectedButtonBasicColor_0", [])])))
            Nil
        }
            False -> Nil
        }
            jr.call(jr.aget(jr.get_field(this, "selectedAnimationArray"), l_index), "paintXY_3", [l_graphics, l_x, l_y])
            jr.ret(jr.as_i(jr.call_super("ScrollCurrentSelectionForm", this, "paintItem_5", [l_graphics, l_index, l_item, l_x, l_y])))
        jr.JNull
    })
}

fn c1_m24__paintunselecteditem(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_index, l_item, l_x, l_y] = jargs
    let l_index = jr.as_i(l_index)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "commandFormColors"), "isSet_0", [])) {
            True -> {
            jr.ret(jr.as_i(jr.call(this, "paintButton_6", [l_graphics, l_index, l_item, l_x, l_y, jr.call(jr.get_field(this, "commandFormColors"), "getButtonBasicColor_0", [])])))
            Nil
        }
            False -> Nil
        }
            jr.call(jr.aget(jr.get_field(this, "unSelectedAnimationArray"), l_index), "paintXY_3", [l_graphics, l_x, l_y])
            jr.ret(jr.as_i(jr.call_super("ScrollCurrentSelectionForm", this, "paintUnselectedItem_5", [l_graphics, l_index, l_item, l_x, l_y])))
        jr.JNull
    })
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_title, l_items, l_border, l_move_for_small_screen, l_background_basic_color, l_foreground_basic_color] = jargs
    let l_border = jr.as_i(l_border)
        jr.super_init("ScrollCurrentSelectionForm", this, [l_title, l_items, jr.call_static("ItemPaintableFactory", "getInstance_0", []), l_border, jr.JInt(-3), l_move_for_small_screen, l_background_basic_color, l_foreground_basic_color])
        c1_jfields(this)
        jr.call(this, "initAnimations_0", [])
        jr.call(this, "addAll_1", [l_items])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "CommandCurrentSelectionForm",
        "org.allbinary.graphics.form.CommandCurrentSelectionForm",
        "ScrollCurrentSelectionForm",
        ["UpdateMyFontInterface"],
        False,
        [#("commandFormColors", jr.JNull), #("selectedAnimationArray", jr.JNull), #("unSelectedAnimationArray", jr.JNull)],
        [#("BUTTON_GAP", jr.as_i(jr.JInt(3)))],
        [
            jr.Method("centeredLeft_1", ["int"], False, c1_m3__centeredleft), 
            jr.Method("getXVerticalForm_4", ["int", "ABCustomItem", "int", "int"], False, c1_m4__getxverticalform), 
            jr.Method("getSelectedIndexForPointVerticalDx_4", ["int", "ABCustomItem", "int", "int"], False, c1_m5__getselectedindexforpointverticaldx), 
            jr.Method("updateMeasurement_1", ["Graphics"], False, c1_m9__updatemeasurement), 
            jr.Method("initAnimations_0", [], False, c1_m10__initanimations), 
            jr.Method("addAll_1", ["ABCustomItemArr"], False, c1_m11__addall), 
            jr.Method("addAt_2", ["int", "ABCustomItem"], False, c1_m12__addat), 
            jr.Method("updateAll_2", ["Graphics", "ABCustomItemArr"], False, c1_m13__updateall), 
            jr.Method("updateAt_2", ["int", "ABCustomItem"], False, c1_m14__updateat), 
            jr.Method("getSelectedCommand_0", [], False, c1_m15__getselectedcommand), 
            jr.Method("append_1", ["ABCustomItem"], False, c1_m16__append), 
            jr.Method("delete_1", ["int"], False, c1_m17__delete), 
            jr.Method("deleteAll_0", [], False, c1_m18__deleteall), 
            jr.Method("insert_2", ["int", "ABCustomItem"], False, c1_m19__insert), 
            jr.Method("set_2", ["int", "ABCustomItem"], False, c1_m20__set), 
            jr.Method("paint_1", ["Graphics"], False, c1_m21__paint), 
            jr.Method("paintButton_6", ["Graphics", "int", "ABCustomItem", "int", "int", "BasicColor"], False, c1_m22__paintbutton), 
            jr.Method("paintItem_5", ["Graphics", "int", "ABCustomItem", "int", "int"], False, c1_m23__paintitem), 
            jr.Method("paintUnselectedItem_5", ["Graphics", "int", "ABCustomItem", "int", "int"], False, c1_m24__paintunselecteditem), 
            jr.Method("jinit_6", ["String", "ABCustomItemArr", "int", "boolean", "BasicColor", "BasicColor"], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}

