// Generated Code Do Not Modify
// package org.allbinary.animation.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ScaleBaseProcessor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ScaleBaseProcessor", "instance", jr.new("ScaleBaseProcessor", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ScaleBaseProcessor", "instance")
}

fn c1_m3__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_original_image, l_original_image_array, l_image_to_show_array, l_index, l_scale_x, l_scale_y, l_max_scale_x, l_max_scale_y] = jargs
    let l_index = jr.as_i(l_index)
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
    let l_max_scale_x = jr.as_f(l_max_scale_x)
    let l_max_scale_y = jr.as_f(l_max_scale_y)
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ScaleBaseProcessor",
        "org.allbinary.animation.image.ScaleBaseProcessor",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("update_8", ["MidpImage", "MidpImageArr", "MidpImageArr", "int", "float", "float", "float", "float"], False, c1_m3__update), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

