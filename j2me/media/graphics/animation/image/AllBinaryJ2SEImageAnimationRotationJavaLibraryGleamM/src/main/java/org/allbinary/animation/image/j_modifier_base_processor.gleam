// Generated Code Do Not Modify
// package org.allbinary.animation.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ModifierBaseProcessor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ModifierBaseProcessor", "instance", jr.new("ModifierBaseProcessor", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ModifierBaseProcessor", "instance")
}

fn c1_m3__updatecolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image_modifier_util, l_original_image, l_image_to_show, l_index, l_basic_color] = jargs
    let l_index = jr.as_i(l_index)
    jr.JNull
}

fn c1_m4__updatealpha(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image_modifier_util, l_original_image, l_image_to_show, l_index, l_alpha] = jargs
    let l_index = jr.as_i(l_index)
    let l_alpha = jr.as_i(l_alpha)
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ModifierBaseProcessor",
        "org.allbinary.animation.image.ModifierBaseProcessor",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("updateColor_5", ["ImageModifierUtil", "MidpImage", "MidpImage", "int", "BasicColor"], False, c1_m3__updatecolor), 
            jr.Method("updateAlpha_5", ["ImageModifierUtil", "MidpImage", "MidpImage", "int", "int"], False, c1_m4__updatealpha), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

