// Generated Code Do Not Modify
// package org.allbinary.animation.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ChangeColorProcessor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ChangeColorProcessor", "instanceC", jr.new("ChangeColorProcessor", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ChangeColorProcessor", "instanceC")
}

fn c1_m3__updatecolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image_modifier_util, l_original_image, l_image_to_show, l_index, l_basic_color] = jargs
    let l_index = jr.as_i(l_index)
        jr.call(l_image_modifier_util, "changeColor_4", [l_original_image, l_image_to_show, l_index, l_basic_color])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("ModifierBaseProcessor", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ChangeColorProcessor",
        "org.allbinary.animation.image.ChangeColorProcessor",
        "ModifierBaseProcessor",
        [],
        False,
        [],
        [#("instanceC", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("updateColor_5", ["ImageModifierUtil", "MidpImage", "MidpImage", "int", "BasicColor"], False, c1_m3__updatecolor), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

