// Generated Code Do Not Modify
// package org.allbinary.animation.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class AllBinaryJ2SEImageRotationAnimationFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__createdxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image, l_width, l_height, l_dx, l_dy, l_angle_increment, l_animation_behavior_factory, l_resize_canvas_for_rotation] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
    let l_angle_increment = jr.as_s(l_angle_increment)
        let l_image_rotation_animation_factory = jr.new("AllBinaryJ2SEImageRotationAnimationFactory", [l_image, l_width, l_height, l_angle_increment, l_animation_behavior_factory, l_resize_canvas_for_rotation])
        jr.set_field(jr.get_field(l_image_rotation_animation_factory, "animationFactoryInitializationVisitor"), "dx", jr.as_i(l_dx))
        jr.set_field(jr.get_field(l_image_rotation_animation_factory, "animationFactoryInitializationVisitor"), "dy", jr.as_i(l_dy))
        jr.set_field(jr.get_field(l_image_rotation_animation_factory, "animationFactoryInitializationVisitor"), "originalDx", l_dx)
        jr.set_field(jr.get_field(l_image_rotation_animation_factory, "animationFactoryInitializationVisitor"), "originalDy", l_dy)
    l_image_rotation_animation_factory
}

fn c1_m5__getcanvasimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_features = jr.call_static("Features", "getInstance_0", [])
            case jr.truth(case jr.truth(jr.get_field(this, "resizeCanvasForRotation")) { True -> jr.not(jr.call(l_features, "isDefault_1", [jr.get_field(jr.call_static("OpenGLFeatureFactory", "getInstance_0", []), "OPENGL")])) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.call(jr.call_static("ImageCopyUtil", "getInstance_0", []), "createImageScale_3", [jr.call_inherited(this, "AllBinaryJ2SEImageRotationAnimationFactory", "getImage_0", []), jr.JFloat(1.44), jr.JBool(False)]))
            Nil
        }
            False -> {
            jr.ret(jr.call_inherited(this, "AllBinaryJ2SEImageRotationAnimationFactory", "getImage_0", []))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m6__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_instance_id] = jargs
    let l_instance_id = jr.as_i(l_instance_id)
    jr.method(fn() {
            let l_image_copy_util = jr.call_static("ImageCopyUtil", "getInstance_0", [])
            let l_canvas_image = jr.call(this, "getCanvasImage_0", [])
            let l_scaled_image = jr.cell(jr.call(jr.get_inherited(this, "AllBinaryJ2SEImageRotationAnimationFactory", "animationFactoryImageScaleUtil"), "createImage_5", [l_canvas_image, jr.get_field(jr.get_inherited(this, "AllBinaryJ2SEImageRotationAnimationFactory", "animationFactoryInitializationVisitor"), "width"), jr.get_field(jr.get_inherited(this, "AllBinaryJ2SEImageRotationAnimationFactory", "animationFactoryInitializationVisitor"), "height"), jr.get_field(jr.get_inherited(this, "AllBinaryJ2SEImageRotationAnimationFactory", "scaleProperties"), "scaleWidth"), jr.get_field(jr.get_inherited(this, "AllBinaryJ2SEImageRotationAnimationFactory", "scaleProperties"), "scaleHeight")]))
            let l_open_g_l_util = jr.call_static("OpenGLUtil", "getInstance_0", [])
            jr.set(l_scaled_image, jr.call(l_open_g_l_util, "addImage_1", [jr.get(l_scaled_image)]))
            let l_copy_of_scaled_image = jr.call(l_image_copy_util, "createImageForRotation_1", [jr.get(l_scaled_image)])
            case jr.truth(case jr.truth(jr.ne(jr.get_field(jr.get_inherited(this, "AllBinaryJ2SEImageRotationAnimationFactory", "animationFactoryInitializationVisitor"), "dx"), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(jr.get_inherited(this, "AllBinaryJ2SEImageRotationAnimationFactory", "animationFactoryInitializationVisitor"), "dy"), jr.JInt(0)) }) {
            True -> {
            jr.call(jr.get_inherited(this, "AllBinaryJ2SEImageRotationAnimationFactory", "animationFactoryImageScaleUtil"), "processAdjust_1", [this])
            jr.ret(jr.new("AllBinaryAdjustedJ2SEImageRotationAnimation", [jr.get(l_scaled_image), l_copy_of_scaled_image, jr.call_static("AngleInfo", "getInstance_1", [jr.get_field(this, "angleIncrementP")]), jr.get_field(jr.call_static("AngleFactory", "getInstance_0", []), "TOTAL_ANGLE"), jr.get_field(jr.get_inherited(this, "AllBinaryJ2SEImageRotationAnimationFactory", "animationFactoryInitializationVisitor"), "dx"), jr.get_field(jr.get_inherited(this, "AllBinaryJ2SEImageRotationAnimationFactory", "animationFactoryInitializationVisitor"), "dy"), jr.call(jr.get_inherited(this, "AllBinaryJ2SEImageRotationAnimationFactory", "animationBehaviorFactory"), "getOrCreateInstance_0", [])]))
            Nil
        }
            False -> {
            jr.ret(jr.new("AllBinaryJ2SEImageRotationAnimation", [jr.get(l_scaled_image), l_copy_of_scaled_image, jr.call_static("AngleInfo", "getInstance_1", [jr.get_field(this, "angleIncrementP")]), jr.get_field(jr.call_static("AngleFactory", "getInstance_0", []), "TOTAL_ANGLE"), jr.call(jr.get_inherited(this, "AllBinaryJ2SEImageRotationAnimationFactory", "animationBehaviorFactory"), "getOrCreateInstance_0", [])]))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m7__getangleincrement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_s(jr.get_field(this, "angleIncrementP"))
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image, l_width, l_height, l_angle_increment, l_animation_behavior_factory, l_resize_canvas_for_rotation] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_angle_increment = jr.as_s(l_angle_increment)
        jr.super_init("BaseImageAnimationFactory", this, [l_image, jr.call_static("PrimitiveIntUtil", "getArrayInstance_0", []), l_width, l_height, jr.JInt(0), jr.JInt(0), l_animation_behavior_factory])
        c1_jfields(this)
        jr.set_field(this, "angleIncrementP", jr.as_s(l_angle_increment))
        jr.set_field(this, "resizeCanvasForRotation", l_resize_canvas_for_rotation)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "AllBinaryJ2SEImageRotationAnimationFactory",
        "org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory",
        "BaseImageAnimationFactory",
        [],
        False,
        [#("angleIncrementP", jr.JShort(0)), #("resizeCanvasForRotation", jr.JBool(False))],
        [],
        [
            jr.Method("createDXY_8", ["MidpImage", "int", "int", "int", "int", "short", "AnimationBehaviorFactory", "boolean"], True, c1_m3__createdxy), 
            jr.Method("getCanvasImage_0", [], False, c1_m5__getcanvasimage), 
            jr.Method("getInstance_1", ["int"], False, c1_m6__getinstance), 
            jr.Method("getAngleIncrement_0", [], False, c1_m7__getangleincrement), 
            jr.Method("jinit_6", ["MidpImage", "int", "int", "short", "AnimationBehaviorFactory", "boolean"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

