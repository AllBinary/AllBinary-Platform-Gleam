// Generated Code Do Not Modify
// package org.allbinary.image.opengles
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class OpenGLESGL11ExtImageFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image, l_bitmap_factory, l_texture_factory] = jargs
    jr.new("OpenGLESGL11ExtImage", [l_image, l_bitmap_factory, l_texture_factory])
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("OpenGLImageFactory", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "OpenGLESGL11ExtImageFactory",
        "org.allbinary.image.opengles.OpenGLESGL11ExtImageFactory",
        "OpenGLImageFactory",
        [],
        False,
        [],
        [],
        [
            jr.Method("getInstance_3", ["MidpImage", "PlatformBitmapBaseFactory", "PlatformTextureBaseFactory"], False, c1_m1__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

