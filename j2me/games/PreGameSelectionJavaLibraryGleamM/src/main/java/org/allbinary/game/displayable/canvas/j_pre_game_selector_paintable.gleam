// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PreGameSelectorPaintable

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_display_info = jr.call_static("DisplayInfoSingleton", "getInstance_0", [])
        jr.set_field(this, "canvasDrawLineString", jr.new("CanvasDrawLineString", [jr.call(l_display_info, "getLastHalfWidth_0", []), jr.JInt(0)]))
    jr.JNull
}

fn c1_m6__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call(l_graphics, "setColor_1", [jr.call(jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "WHITE"), "intValue_0", [])])
        jr.call(jr.get_field(this, "canvasDrawLineString"), "paint_3", [l_graphics, jr.get_field(this, "title"), jr.JInt(0)])
        jr.call(jr.call(this, "getPreGameSelectionForm_0", []), "paint_1", [l_graphics])
    jr.JNull
}

fn c1_m7__getpregameselectionform(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "preGameScrollSelectionForm")
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_title, l_pre_game_scroll_selection_form] = jargs
    jr.super_init("InitUpdatePaintable", this, [])
    c1_jfields(this)
        jr.set_field(this, "title", l_title)
        let l_display_info = jr.call_static("DisplayInfoSingleton", "getInstance_0", [])
        jr.set_field(this, "canvasDrawLineString", jr.new("CanvasDrawLineString", [jr.call(l_display_info, "getLastHalfWidth_0", []), jr.JInt(0)]))
        jr.set_field(this, "preGameScrollSelectionForm", l_pre_game_scroll_selection_form)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PreGameSelectorPaintable",
        "org.allbinary.game.displayable.canvas.PreGameSelectorPaintable",
        "InitUpdatePaintable",
        [],
        False,
        [#("title", jr.JNull), #("canvasDrawLineString", jr.JNull), #("preGameScrollSelectionForm", jr.JNull)],
        [],
        [
            jr.Method("update_0", [], False, c1_m5__update), 
            jr.Method("paint_1", ["Graphics"], False, c1_m6__paint), 
            jr.Method("getPreGameSelectionForm_0", [], False, c1_m7__getpregameselectionform), 
            jr.Method("jinit_2", ["String", "PreGameScrollSelectionForm"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

