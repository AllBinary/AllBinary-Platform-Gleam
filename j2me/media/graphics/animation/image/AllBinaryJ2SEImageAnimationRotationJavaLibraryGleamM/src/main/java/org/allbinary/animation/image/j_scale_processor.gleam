// Generated Code Do Not Modify
// package org.allbinary.animation.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ScaleProcessor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "imageScaleUtil", jr.call_static("ImageScaleUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ScaleProcessor", "instanceC", jr.new("ScaleProcessor", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ScaleProcessor", "instanceC")
}

fn c1_m6__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_original_image, l_original_image_array, l_ximage_to_show_array, l_unused, l_scale_x, l_scale_y, l_max_scale_x, l_max_scale_y] = jargs
    let l_unused = jr.as_i(l_unused)
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
    let l_max_scale_x = jr.as_f(l_max_scale_x)
    let l_max_scale_y = jr.as_f(l_max_scale_y)
        jr.try_catch(fn() {
            jr.call(jr.get_field(this, "imageScaleUtil"), "scale2_8", [l_original_image, l_original_image_array, l_ximage_to_show_array, l_unused, l_scale_x, l_scale_y, l_max_scale_x, l_max_scale_y])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "UPDATE"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("ScaleBaseProcessor", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ScaleProcessor",
        "org.allbinary.animation.image.ScaleProcessor",
        "ScaleBaseProcessor",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("imageScaleUtil", jr.JNull)],
        [#("instanceC", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("update_8", ["MidpImage", "MidpImageArr", "MidpImageArr", "int", "float", "float", "float", "float"], False, c1_m6__update), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

