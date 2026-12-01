// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PreGameLockablePaintable

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_current_index, l_x, l_y] = jargs
    let l_current_index = jr.as_i(l_current_index)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        case jr.truth(case jr.truth(jr.call(jr.call_static("LockedUtil", "getInstance_0", []), "isLocked_0", [])) { True -> jr.ge(jr.call(jr.call(this, "getPaintableForm_0", []), "getSelectedIndex_0", []), jr.call_inherited(this, "PreGameLockablePaintable", "getLockedIndex_0", [])) False -> jr.JBool(False) }) {
            True -> {
            jr.call(jr.call_inherited(this, "PreGameLockablePaintable", "getAnimation_0", []), "paintXY_3", [l_graphics, jr.sub(jr.call(jr.call(this, "getPaintableForm_0", []), "getDx_0", []), jr.get_field(this, "halfWidth")), jr.add(jr.call(jr.call(this, "getPaintableForm_0", []), "getDy_0", []), jr.JInt(34))])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m5__getpaintableform(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "paintableForm")
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_paintable_form, l_locked_index] = jargs
    let l_locked_index = jr.as_i(l_locked_index)
        jr.super_init("LockablePaintable", this, [l_locked_index])
        c1_jfields(this)
        jr.set_field(this, "paintableForm", l_paintable_form)
        jr.set_field(this, "halfWidth", jr.as_i(jr.div(jr.call(jr.call(jr.call_static("GameFeatureImageCacheFactory", "getInstance_0", []), "getWithKey_1", [jr.get_field(jr.call_static("LockedResources", "getInstance_0", []), "LOCKED_DEMO_GAME_FEATURE_RESOURCE")]), "getWidth_0", []), jr.JInt(2))))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PreGameLockablePaintable",
        "org.allbinary.game.displayable.canvas.PreGameLockablePaintable",
        "LockablePaintable",
        [],
        False,
        [#("halfWidth", jr.JInt(0)), #("paintableForm", jr.JNull)],
        [],
        [
            jr.Method("paint_4", ["Graphics", "int", "int", "int"], False, c1_m4__paint), 
            jr.Method("getPaintableForm_0", [], False, c1_m5__getpaintableform), 
            jr.Method("jinit_2", ["ScrollCurrentSelectionForm", "int"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

