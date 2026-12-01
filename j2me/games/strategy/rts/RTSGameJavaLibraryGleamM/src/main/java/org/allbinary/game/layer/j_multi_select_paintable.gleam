// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class MultiSelectPaintable

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "rootNameList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "totalCharArray", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_CHAR_ARRAY"))
    jr.set_field(this, "rootNamesString", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "TOTAL", jr.JStr("Total Selected: "))
    jr.set_field(this, "backgroundColor_MultiSelectPaintable", jr.as_i(jr.call(jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "GREY"), "intValue_0", [])))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m9__updatemeasurement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call_super("SelectionHudPaintable", this, "updateMeasurement_1", [l_graphics])
        let l_font = jr.call(l_graphics, "getFont_0", [])
        jr.set_field(this, "totalWidth", jr.as_i(jr.call(l_font, "stringWidth_1", [jr.get_field(this, "TOTAL")])))
        jr.set_field(this, "textLine2Y", jr.as_i(jr.add(jr.get_inherited(this, "MultiSelectPaintable", "y"), jr.call(l_font, "getHeight_0", []))))
    jr.JNull
}

fn c1_m10__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_list] = jargs
        jr.call(this, "clear_0", [])
        let l_size = jr.as_i(jr.call(l_list, "size_0", []))
        jr.set_field(this, "totalCharArray", jr.call(jr.call_inherited(this, "MultiSelectPaintable", "getPrimitiveLongUtil_0", []), "getCharArray_1", [l_size]))
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_list, "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_rts_layer = jr.call(l_list, "get_1", [jr.get(l_index)])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "rootNameList"), "contains_1", [jr.call(l_rts_layer, "getRootName_0", [])]))) {
                True -> {
                jr.call(jr.get_field(this, "rootNameList"), "add_1", [jr.call(l_rts_layer, "getRootName_0", [])])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
        let l__c_o_m_m_a___s_e_p = jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "COMMA_SEP")
        let l_string_buffer = jr.new("StringMaker", [])
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(this, "rootNameList"), "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_root_name = jr.call(jr.get_field(this, "rootNameList"), "get_1", [jr.get(l_index)])
            jr.call(l_string_buffer, "append_1", [l_root_name])
            case jr.truth(jr.ne(jr.get(l_index), jr.JInt(0))) {
                True -> {
                jr.call(l_string_buffer, "append_1", [l__c_o_m_m_a___s_e_p])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
        jr.set_field(this, "rootNamesString", jr.call(l_string_buffer, "toString_0", []))
    jr.JNull
}

fn c1_m11__clear(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "rootNameList"), "clear_0", [])
    jr.JNull
}

fn c1_m12__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call(l_graphics, "setColor_1", [jr.get_field(this, "backgroundColor_MultiSelectPaintable")])
        jr.call(l_graphics, "drawRect_4", [jr.call_inherited(this, "MultiSelectPaintable", "getX_0", []), jr.get_inherited(this, "MultiSelectPaintable", "y"), jr.call_inherited(this, "MultiSelectPaintable", "getWidth_0", []), jr.call_inherited(this, "MultiSelectPaintable", "getHeight_0", [])])
        jr.call(l_graphics, "setColor_1", [jr.call_inherited(this, "MultiSelectPaintable", "getColor_0", [])])
        jr.call(l_graphics, "drawString_4", [jr.get_field(this, "TOTAL"), jr.get_inherited(this, "MultiSelectPaintable", "textX"), jr.get_inherited(this, "MultiSelectPaintable", "y"), jr.JInt(0)])
        jr.call(l_graphics, "drawChars_6", [jr.get_field(this, "totalCharArray"), jr.JInt(0), jr.call(jr.call_inherited(this, "MultiSelectPaintable", "getPrimitiveLongUtil_0", []), "getCurrentTotalDigits_0", []), jr.add(jr.get_inherited(this, "MultiSelectPaintable", "textX"), jr.get_field(this, "totalWidth")), jr.get_inherited(this, "MultiSelectPaintable", "y"), jr.JInt(0)])
        jr.call(l_graphics, "drawString_4", [jr.get_field(this, "rootNamesString"), jr.get_inherited(this, "MultiSelectPaintable", "textX"), jr.get_field(this, "textLine2Y"), jr.JInt(0)])
    jr.JNull
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("SelectionHudPaintable", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "MultiSelectPaintable",
        "org.allbinary.game.layer.MultiSelectPaintable",
        "SelectionHudPaintable",
        [],
        False,
        [#("rootNameList", jr.JNull), #("totalCharArray", jr.JNull), #("rootNamesString", jr.JNull), #("TOTAL", jr.JNull), #("backgroundColor_MultiSelectPaintable", jr.JInt(0)), #("totalWidth", jr.JInt(0)), #("textLine2Y", jr.JInt(0))],
        [],
        [
            jr.Method("updateMeasurement_1", ["Graphics"], False, c1_m9__updatemeasurement), 
            jr.Method("update_1", ["BasicArrayList"], False, c1_m10__update), 
            jr.Method("clear_0", [], False, c1_m11__clear), 
            jr.Method("paint_1", ["Graphics"], False, c1_m12__paint), 
            jr.Method("jinit_0", [], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}

