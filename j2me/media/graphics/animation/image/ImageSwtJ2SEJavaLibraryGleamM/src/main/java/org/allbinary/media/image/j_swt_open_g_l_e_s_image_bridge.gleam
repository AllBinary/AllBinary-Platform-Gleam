// Generated Code Do Not Modify
// package org.allbinary.media.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class SwtOpenGLESImageBridge

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__addimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_util, l_image] = jargs
    jr.call(l_util, "addImage_1", [l_image])
}

fn c1_m3__iscustomscaling(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_util, l_image] = jargs
    jr.call(l_util, "isCustomScaling_1", [l_image])
}

fn c1_m4__getopenglesimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image] = jargs
    l_image
}

fn c1_m5__getbitmapimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image] = jargs
    jr.call(jr.get_field(l_image, "openGLBitmap"), "getImage_0", [])
}

fn c1_m6__asimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image] = jargs
    l_image
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "SwtOpenGLESImageBridge",
        "org.allbinary.media.image.SwtOpenGLESImageBridge",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("addImage_2", ["OpenGLUtil", "MidpImage"], True, c1_m2__addimage), 
            jr.Method("isCustomScaling_2", ["OpenGLESImageExclusionUtil", "MidpImage"], True, c1_m3__iscustomscaling), 
            jr.Method("getOpenGLESImage_1", ["MidpImage"], True, c1_m4__getopenglesimage), 
            jr.Method("getBitmapImage_1", ["OpenGLESImage"], True, c1_m5__getbitmapimage), 
            jr.Method("asImage_1", ["OpenGLESImage"], True, c1_m6__asimage), 
            jr.Method("jinit_0", [], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

