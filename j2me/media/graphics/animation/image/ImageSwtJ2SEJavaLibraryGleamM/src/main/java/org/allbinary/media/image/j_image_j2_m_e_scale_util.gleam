// Generated Code Do Not Modify
// package org.allbinary.media.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ImageJ2MEScaleUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ImageJ2MEScaleUtil", "instance", jr.new("ImageJ2MEScaleUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ImageJ2MEScaleUtil", "instance")
}

fn c1_m4__scalearray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_images, l_width, l_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        let l_scaled_images = jr.new_array("L", 1, [jr.alen(l_images)])
        {
            let l_index = jr.cell(jr.as_i(jr.alen(l_images)))
            jr.for_loop("", fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.aset(l_scaled_images, jr.get(l_index), jr.call(this, "scale_3", [jr.aget(l_images, jr.get(l_index)), l_width, l_height]))
            Nil
        })
            Nil
        }
    l_scaled_images
}

fn c1_m5__scale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image, l_width, l_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        let l_scaled_image = jr.call(jr.call_static("ImageCopyUtil", "getInstance_0", []), "createImageWH_4", [l_image, l_width, l_height, jr.JBool(True)])
    l_scaled_image
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ImageJ2MEScaleUtil",
        "org.allbinary.media.image.ImageJ2MEScaleUtil",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("scaleArray_3", ["MidpImageArr", "int", "int"], False, c1_m4__scalearray), 
            jr.Method("scale_3", ["MidpImage", "int", "int"], False, c1_m5__scale), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

