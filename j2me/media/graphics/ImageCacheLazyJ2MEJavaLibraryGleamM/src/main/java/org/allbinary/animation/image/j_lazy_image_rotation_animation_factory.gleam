// Generated Code Do Not Modify
// package org.allbinary.animation.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class LazyImageRotationAnimationFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "scaleProperties", jr.get_static("ScaleProperties", "instance"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_instance_id] = jargs
    let l_instance_id = jr.as_i(l_instance_id)
    jr.method(fn() {
            case jr.truth(jr.call(jr.call(jr.get_field(this, "animationInterfaceFactoryInterface"), "getImage_0", []), "isReady_0", [])) {
            True -> {
            jr.call(jr.get_field(this, "animationInterfaceFactoryInterface"), "setInitialScale_1", [jr.get_field(this, "scaleProperties")])
            jr.ret(jr.call(jr.get_field(this, "animationInterfaceFactoryInterface"), "getInstance_1", [l_instance_id]))
            Nil
        }
            False -> {
            jr.ret(jr.new("LazyImageRotationAnimation", [jr.get_field(this, "layoutIndex"), l_instance_id, jr.get_field(this, "scaleProperties"), jr.get_field(this, "animationInterfaceFactoryInterface"), jr.call(jr.get_field(jr.get_field(this, "animationInterfaceFactoryInterface"), "animationBehaviorFactory"), "getOrCreateInstance_0", [])]))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m6__setinitialscale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scale_properties] = jargs
        jr.set_field(this, "scaleProperties", l_scale_properties)
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layout_index, l_associated_lazy_animation_id, l_animation_interface_factory_interface] = jargs
    let l_layout_index = jr.as_i(l_layout_index)
    let l_associated_lazy_animation_id = jr.as_i(l_associated_lazy_animation_id)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "layoutIndex", jr.as_i(l_layout_index))
        jr.set_field(this, "animationInterfaceFactoryInterface", l_animation_interface_factory_interface)
        jr.set_field(jr.call_static("ImageCacheFactory", "getInstance_0", []), "hasAnyLazyAnimationFactories", jr.JBool(True))
        case jr.truth(jr.eq(jr.get_field(jr.get_field(this, "animationInterfaceFactoryInterface"), "animationBehaviorFactory"), jr.call_static("AnimationBehaviorFactory", "getInstance_0", []))) {
            True -> {
            jr.call_static("ForcedLogUtil", "log_2", [jr.JStr("Using default AnimationBehaviorFactory with IndexedAnimationFactory"), this])
            Nil
        }
            False -> Nil
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "LazyImageRotationAnimationFactory",
        "org.allbinary.animation.image.LazyImageRotationAnimationFactory",
        "Object",
        ["AnimationInterfaceFactoryInterface"],
        False,
        [#("layoutIndex", jr.JInt(0)), #("animationInterfaceFactoryInterface", jr.JNull), #("scaleProperties", jr.JNull)],
        [],
        [
            jr.Method("getInstance_1", ["int"], False, c1_m5__getinstance), 
            jr.Method("setInitialScale_1", ["ScaleProperties"], False, c1_m6__setinitialscale), 
            jr.Method("jinit_3", ["int", "int", "BaseImageAnimationFactory"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

