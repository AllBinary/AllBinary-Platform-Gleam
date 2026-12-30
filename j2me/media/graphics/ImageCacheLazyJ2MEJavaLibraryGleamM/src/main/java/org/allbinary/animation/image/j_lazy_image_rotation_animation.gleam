// Generated Code Do Not Modify
// package org.allbinary.animation.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class LazyImageRotationAnimation

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "scaleProperties", jr.get_static("ScaleProperties", "instance"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m10__setrealanimation(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.try_catch(fn() {
            let l_animation = jr.get_field(this, "animation")
            jr.call(jr.get_field(this, "animationInterfaceFactoryInterface"), "setInitialScale_1", [jr.get_field(this, "scaleProperties")])
            jr.set_field(this, "animation", jr.call(jr.get_field(this, "animationInterfaceFactoryInterface"), "getInstance_1", [jr.get_field(this, "instanceId")]))
            jr.call(jr.get_field(this, "animation"), "setState_1", [l_animation])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "LazyImageRotationAnimation", "commonStrings"), "EXCEPTION"), this, jr.get_static("LazyImageRotationAnimation", "SET_REAL_ANIMATION"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m11__setscale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scale_x, l_scale_y] = jargs
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
        jr.call(jr.get_field(this, "animation"), "setScale_2", [l_scale_x, l_scale_y])
    jr.JNull
}

fn c1_m12__getanimationbehavior(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "animation"), "getAnimationBehavior_0", [])
}

fn c1_m13__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl] = jargs
        jr.call(jr.get_field(this, "animation"), "set_1", [l_gl])
    jr.JNull
}

fn c1_m14__setalpha(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_alpha] = jargs
    let l_alpha = jr.as_i(l_alpha)
        jr.call(jr.get_field(this, "animation"), "setAlpha_1", [l_alpha])
    jr.JNull
}

fn c1_m15__setdx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_dx] = jargs
    let l_dx = jr.as_i(l_dx)
        jr.call(jr.get_field(this, "animation"), "setDx_1", [l_dx])
    jr.JNull
}

fn c1_m16__setdy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_dy] = jargs
    let l_dy = jr.as_i(l_dy)
        jr.call(jr.get_field(this, "animation"), "setDy_1", [l_dy])
    jr.JNull
}

fn c1_m17__setmaxscale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_max_scale_x, l_max_scale_y] = jargs
    let l_max_scale_x = jr.as_f(l_max_scale_x)
    let l_max_scale_y = jr.as_f(l_max_scale_y)
        jr.call(jr.get_field(this, "animation"), "setMaxScale_2", [l_max_scale_x, l_max_scale_y])
    jr.JNull
}

fn c1_m18__nextrotation(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_rotation_animation = jr.get_field(this, "animation")
        jr.call(l_rotation_animation, "nextRotation_0", [])
    jr.JNull
}

fn c1_m19__previousrotation(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_rotation_animation = jr.get_field(this, "animation")
        jr.call(l_rotation_animation, "previousRotation_0", [])
    jr.JNull
}

fn c1_m20__nextrotationx(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_rotation_animation = jr.get_field(this, "animation")
        jr.call(l_rotation_animation, "nextRotationX_0", [])
    jr.JNull
}

fn c1_m21__previousrotationx(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_rotation_animation = jr.get_field(this, "animation")
        jr.call(l_rotation_animation, "previousRotationX_0", [])
    jr.JNull
}

fn c1_m22__nextrotationz(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_rotation_animation = jr.get_field(this, "animation")
        jr.call(l_rotation_animation, "nextRotationZ_0", [])
    jr.JNull
}

fn c1_m23__previousrotationz(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_rotation_animation = jr.get_field(this, "animation")
        jr.call(l_rotation_animation, "previousRotationZ_0", [])
    jr.JNull
}

fn c1_m24__changebasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_basic_color] = jargs
        jr.call(jr.get_field(this, "animation"), "changeBasicColor_1", [l_basic_color])
    jr.JNull
}

fn c1_m25__getbasiccolorp(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "animation"), "getBasicColorP_0", [])
}

fn c1_m26__getchangebasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "animation"), "getChangeBasicColor_0", [])
}

fn c1_m27__getchangecolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "animation"), "getChangeColor_0", []))
}

fn c1_m28__getcolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "animation"), "getColor_0", []))
}

fn c1_m29__getdx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "animation"), "getDx_0", []))
}

fn c1_m30__getdy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "animation"), "getDy_0", []))
}

fn c1_m31__isthreed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "animation"), "isThreed_0", [])
}

fn c1_m32__nextframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "animation"), "nextFrame_0", [])
    jr.JNull
}

fn c1_m33__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "animation"), "reset_0", [])
    jr.JNull
}

fn c1_m34__setframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
        jr.call(jr.get_field(this, "animation"), "setFrame_1", [l_index])
    jr.JNull
}

fn c1_m35__getframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "animation"), "getFrame_0", []))
}

fn c1_m36__getanimationsize(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "animation"), "getAnimationSize_0", []))
}

fn c1_m37__getsize(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "animation"), "getSize_0", []))
}

fn c1_m38__previousframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "animation"), "previousFrame_0", [])
    jr.JNull
}

fn c1_m39__islastframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "animation"), "isLastFrame_0", [])
}

fn c1_m40__setsequence(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_sequence] = jargs
        jr.call(jr.get_field(this, "animation"), "setSequence_1", [l_sequence])
    jr.JNull
}

fn c1_m41__getsequence(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "animation"), "getSequence_0", [])
}

fn c1_m42__getwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "animation"), "getWidth_0", []))
}

fn c1_m43__paintxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.try_catch(fn() {
            jr.call(jr.get_field(this, "animation"), "paintXY_3", [l_graphics, l_x, l_y])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "LazyImageRotationAnimation", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "LazyImageRotationAnimation", "commonStrings"), "PROCESS"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m44__paintthreedxyz(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_z] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_z = jr.as_i(l_z)
        jr.try_catch(fn() {
            jr.call(jr.get_field(this, "animation"), "paintThreedXYZ_4", [l_graphics, l_x, l_y, l_z])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "LazyImageRotationAnimation", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "LazyImageRotationAnimation", "commonStrings"), "PROCESS"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m45__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_common_seps = jr.call_static("CommonSeps", "getInstance_0", [])
        let l_image = jr.call(jr.get_field(this, "animationInterfaceFactoryInterface"), "getImage_0", [])
    jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call_super("RotationAnimation", this, "toString_0", [])]), "append_1", [jr.get_field(l_common_seps, "SPACE")]), "append_1", [jr.call(l_image, "getName_0", [])]), "append_1", [jr.get_field(l_common_seps, "SPACE")]), "appendint_1", [jr.to_i(jr.call(l_image, "getWidth_0", []))]), "append_1", [jr.get_field(l_common_seps, "SPACE")]), "appendint_1", [jr.call(l_image, "getHeight_0", [])]), "toString_0", [])
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layout_index, l_instance_id, l_scale_properties, l_animation_interface_factory_interface, l_animation_behavior] = jargs
    let l_layout_index = jr.as_i(l_layout_index)
    let l_instance_id = jr.as_i(l_instance_id)
        jr.super_init("RotationAnimation", this, [jr.call_static("AngleInfo", "getInstance_1", [jr.get_field(jr.call_static("AngleFactory", "getInstance_0", []), "QUARTER_TOTAL_ANGLE")]), jr.call_static("CircularIndexUtil", "createInstance_1", [jr.JInt(4)]), l_animation_behavior])
        c1_jfields(this)
        jr.set_field(this, "layoutIndex", jr.as_i(l_layout_index))
        jr.set_field(this, "instanceId", jr.as_i(l_instance_id))
        jr.set_field(this, "animationInterfaceFactoryInterface", l_animation_interface_factory_interface)
        let l_image_cache = jr.call_static("ImageCacheFactory", "getInstance_0", [])
        jr.call(l_image_cache, "add_1", [this])
        jr.set_field(this, "scaleProperties", l_scale_properties)
        jr.set_field(this, "NULL_INDEX_ANIMATION", jr.call(jr.call_static("NullRotationAnimationFactory", "getFactoryInstance_0", []), "getInstance_1", [jr.JInt(0)]))
        Nil
        jr.set_field(this, "animation", jr.new_with("LazyImageRotationAnimation$1ActualRotationAnimation", this, [#("jc_animationBehavior", l_animation_behavior)], [this]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "LazyImageRotationAnimation",
        "org.allbinary.animation.image.LazyImageRotationAnimation",
        "RotationAnimation",
        [],
        False,
        [#("logUtil", jr.JNull), #("layoutIndex", jr.JInt(0)), #("instanceId", jr.JInt(0)), #("animationInterfaceFactoryInterface", jr.JNull), #("NULL_INDEX_ANIMATION", jr.JNull), #("animation", jr.JNull), #("scaleProperties", jr.JNull)],
        [#("SET_REAL_ANIMATION", jr.JStr("setRealAnimation"))],
        [
            jr.Method("setRealAnimation_0", [], False, c1_m10__setrealanimation), 
            jr.Method("setScale_2", ["float", "float"], False, c1_m11__setscale), 
            jr.Method("getAnimationBehavior_0", [], False, c1_m12__getanimationbehavior), 
            jr.Method("set_1", ["GL"], False, c1_m13__set), 
            jr.Method("setAlpha_1", ["int"], False, c1_m14__setalpha), 
            jr.Method("setDx_1", ["int"], False, c1_m15__setdx), 
            jr.Method("setDy_1", ["int"], False, c1_m16__setdy), 
            jr.Method("setMaxScale_2", ["float", "float"], False, c1_m17__setmaxscale), 
            jr.Method("nextRotation_0", [], False, c1_m18__nextrotation), 
            jr.Method("previousRotation_0", [], False, c1_m19__previousrotation), 
            jr.Method("nextRotationX_0", [], False, c1_m20__nextrotationx), 
            jr.Method("previousRotationX_0", [], False, c1_m21__previousrotationx), 
            jr.Method("nextRotationZ_0", [], False, c1_m22__nextrotationz), 
            jr.Method("previousRotationZ_0", [], False, c1_m23__previousrotationz), 
            jr.Method("changeBasicColor_1", ["BasicColor"], False, c1_m24__changebasiccolor), 
            jr.Method("getBasicColorP_0", [], False, c1_m25__getbasiccolorp), 
            jr.Method("getChangeBasicColor_0", [], False, c1_m26__getchangebasiccolor), 
            jr.Method("getChangeColor_0", [], False, c1_m27__getchangecolor), 
            jr.Method("getColor_0", [], False, c1_m28__getcolor), 
            jr.Method("getDx_0", [], False, c1_m29__getdx), 
            jr.Method("getDy_0", [], False, c1_m30__getdy), 
            jr.Method("isThreed_0", [], False, c1_m31__isthreed), 
            jr.Method("nextFrame_0", [], False, c1_m32__nextframe), 
            jr.Method("reset_0", [], False, c1_m33__reset), 
            jr.Method("setFrame_1", ["int"], False, c1_m34__setframe), 
            jr.Method("getFrame_0", [], False, c1_m35__getframe), 
            jr.Method("getAnimationSize_0", [], False, c1_m36__getanimationsize), 
            jr.Method("getSize_0", [], False, c1_m37__getsize), 
            jr.Method("previousFrame_0", [], False, c1_m38__previousframe), 
            jr.Method("isLastFrame_0", [], False, c1_m39__islastframe), 
            jr.Method("setSequence_1", ["intArr"], False, c1_m40__setsequence), 
            jr.Method("getSequence_0", [], False, c1_m41__getsequence), 
            jr.Method("getWidth_0", [], False, c1_m42__getwidth), 
            jr.Method("paintXY_3", ["Graphics", "int", "int"], False, c1_m43__paintxy), 
            jr.Method("paintThreedXYZ_4", ["Graphics", "int", "int", "int"], False, c1_m44__paintthreedxyz), 
            jr.Method("toString_0", [], False, c1_m45__tostring), 
            jr.Method("jinit_5", ["int", "int", "ScaleProperties", "BaseImageAnimationFactory", "AnimationBehavior"], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}

// class LazyImageRotationAnimation$1ActualRotationAnimation

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m4__setframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
                jr.set_field(this, "index", jr.as_i(l_index))
    jr.JNull
}

fn c2_m5__getframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "index"))
}

fn c2_m6__paintxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
                jr.try_catch(fn() {
                    jr.call(jr.call_static("ImageCacheFactory", "getInstance_0", []), "insertFirst_1", [jr.outer(this, 1)])
                    jr.set_field(jr.get_field(this, "lazyImageRotationAnimation"), "animation", jr.get_field(jr.get_field(this, "lazyImageRotationAnimation"), "NULL_INDEX_ANIMATION"))
                    Nil
                }, [#(["Exception"], fn(l_e) { {
                    let l_log_util = jr.call_static("LogUtil", "getInstance_0", [])
                    jr.call(l_log_util, "put_4", [jr.get_field(jr.get_inherited(this, "LazyImageRotationAnimation$1ActualRotationAnimation", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "LazyImageRotationAnimation$1ActualRotationAnimation", "commonStrings"), "PROCESS"), l_e])
                    Nil
                } })], fn() { Nil })
    jr.JNull
}

fn c2_m7__paintthreedxyz(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_z] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_z = jr.as_i(l_z)
                jr.try_catch(fn() {
                    jr.call(jr.call_static("ImageCacheFactory", "getInstance_0", []), "insertFirst_1", [jr.outer(this, 1)])
                    jr.set_field(jr.get_field(this, "lazyImageRotationAnimation"), "animation", jr.get_field(jr.get_field(this, "lazyImageRotationAnimation"), "NULL_INDEX_ANIMATION"))
                    Nil
                }, [#(["Exception"], fn(l_e) { {
                    let l_log_util = jr.call_static("LogUtil", "getInstance_0", [])
                    jr.call(l_log_util, "put_4", [jr.get_field(jr.get_inherited(this, "LazyImageRotationAnimation$1ActualRotationAnimation", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "LazyImageRotationAnimation$1ActualRotationAnimation", "commonStrings"), "PROCESS"), l_e])
                    Nil
                } })], fn() { Nil })
    jr.JNull
}

fn c2_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_lazy_image_rotation_animation] = jargs
                jr.super_init("RotationAnimation", this, [jr.call_static("AngleInfo", "getInstance_1", [jr.get_field(jr.call_static("AngleFactory", "getInstance_0", []), "QUARTER_TOTAL_ANGLE")]), jr.call_static("CircularIndexUtil", "createInstance_1", [jr.JInt(4)]), jr.get_field(this, "jc_animationBehavior")])
                c2_jfields(this)
                jr.set_field(this, "lazyImageRotationAnimation", l_lazy_image_rotation_animation)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "LazyImageRotationAnimation$1ActualRotationAnimation",
        "org.allbinary.animation.image.LazyImageRotationAnimation$1ActualRotationAnimation",
        "RotationAnimation",
        [],
        False,
        [#("jouter", jr.JNull), #("jc_animationBehavior", jr.JNull), #("lazyImageRotationAnimation", jr.JNull), #("index", jr.JInt(0))],
        [],
        [
            jr.Method("setFrame_1", ["int"], False, c2_m4__setframe), 
            jr.Method("getFrame_0", [], False, c2_m5__getframe), 
            jr.Method("paintXY_3", ["Graphics", "int", "int"], False, c2_m6__paintxy), 
            jr.Method("paintThreedXYZ_4", ["Graphics", "int", "int", "int"], False, c2_m7__paintthreedxyz), 
            jr.Method("jinit_1", ["LazyImageRotationAnimation"], False, c2_jinit3)],
        c2_jfields,
        c2_jclinit,
    )
}

