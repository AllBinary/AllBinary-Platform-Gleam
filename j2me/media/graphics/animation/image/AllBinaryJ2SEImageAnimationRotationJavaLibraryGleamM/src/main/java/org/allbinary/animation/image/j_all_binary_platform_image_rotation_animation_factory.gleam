// Generated Code Do Not Modify
// package org.allbinary.animation.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class AllBinaryPlatformImageRotationAnimationFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image, l_width, l_height, l_angle_increment, l_animation_behavior_factory, l_resize_canvas_for_rotation] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_angle_increment = jr.as_s(l_angle_increment)
        jr.super_init("AllBinaryJ2SEImageRotationAnimationFactory", this, [l_image, l_width, l_height, l_angle_increment, l_animation_behavior_factory, l_resize_canvas_for_rotation])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "AllBinaryPlatformImageRotationAnimationFactory",
        "org.allbinary.animation.image.AllBinaryPlatformImageRotationAnimationFactory",
        "AllBinaryJ2SEImageRotationAnimationFactory",
        [],
        False,
        [],
        [],
        [
            jr.Method("jinit_6", ["MidpImage", "int", "int", "short", "AnimationBehaviorFactory", "boolean"], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

