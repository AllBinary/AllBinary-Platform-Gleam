// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PreGameScrollSelectionForm

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rectangle] = jargs
        jr.call_super("ScrollCurrentSelectionForm", this, "init_2", [l_rectangle, jr.get_field(jr.call_static("FormTypeFactory", "getInstance_0", []), "TEMP_HORIZONTAL_FORM")])
    jr.JNull
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_title, l_items, l_form_paintable_factory, l_background_basic_color, l_foreground_basic_color] = jargs
        jr.super_init("ScrollCurrentSelectionForm", this, [l_title, l_items, l_form_paintable_factory, jr.JInt(0), jr.JInt(3), jr.JBool(False), l_background_basic_color, l_foreground_basic_color])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PreGameScrollSelectionForm",
        "org.allbinary.game.displayable.canvas.PreGameScrollSelectionForm",
        "ScrollCurrentSelectionForm",
        [],
        False,
        [],
        [],
        [
            jr.Method("init_1", ["GameRectangle"], False, c1_m2__init), 
            jr.Method("jinit_5", ["String", "ABCustomItemArr", "ItemPaintableFactory", "BasicColor", "BasicColor"], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

