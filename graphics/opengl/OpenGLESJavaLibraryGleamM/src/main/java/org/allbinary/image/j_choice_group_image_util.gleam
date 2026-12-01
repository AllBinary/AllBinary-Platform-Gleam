// Generated Code Do Not Modify
// package org.allbinary.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ChoiceGroupImageUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ChoiceGroupImageUtil", "instance", jr.new("ChoiceGroupImageUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ChoiceGroupImageUtil", "instance")
}

fn c1_m3__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_features = jr.call_static("Features", "getInstance_0", [])
        let l_choice_group_factory = jr.call_static("ChoiceGroupImageFactory", "getInstance_0", [])
        let l_image_array = jr.call(l_choice_group_factory, "getImageArray_0", [])
        case jr.truth(jr.call(l_features, "isDefault_1", [jr.get_field(jr.call_static("OpenGLFeatureFactory", "getInstance_0", []), "OPENGL")])) {
            True -> {
            let l_pre_resource_image_util = jr.call_static("PreResourceImageUtil", "getInstance_0", [])
            let l_size = jr.as_i(jr.alen(l_image_array))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.aset(l_image_array, jr.get(l_index), jr.call(l_pre_resource_image_util, "encapsulate_1", [jr.aget(l_image_array, jr.get(l_index))]))
                Nil
            })
                Nil
            }
            jr.call(l_choice_group_factory, "init_1", [l_image_array])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m4__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl] = jargs
        let l_features = jr.call_static("Features", "getInstance_0", [])
        let l_choice_group_factory = jr.call_static("ChoiceGroupImageFactory", "getInstance_0", [])
        let l_image_array = jr.call(l_choice_group_factory, "getImageArray_0", [])
        case jr.truth(jr.call(l_features, "isDefault_1", [jr.get_field(jr.call_static("OpenGLFeatureFactory", "getInstance_0", []), "OPENGL")])) {
            True -> {
            let l_pre_resource_image_util = jr.call_static("PreResourceImageUtil", "getInstance_0", [])
            let l_size = jr.as_i(jr.alen(l_image_array))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.call(l_pre_resource_image_util, "updateGL_2", [l_gl, jr.aget(l_image_array, jr.get(l_index))])
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
        jr.call(l_choice_group_factory, "init_1", [l_image_array])
    jr.JNull
}

fn c1_m5__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        let l_features = jr.call_static("Features", "getInstance_0", [])
        let l_choice_group_factory = jr.call_static("ChoiceGroupImageFactory", "getInstance_0", [])
        let l_image_array = jr.call(l_choice_group_factory, "getImageArray_0", [])
        case jr.truth(jr.call(l_features, "isDefault_1", [jr.get_field(jr.call_static("OpenGLFeatureFactory", "getInstance_0", []), "OPENGL")])) {
            True -> {
            let l_pre_resource_image_util = jr.call_static("PreResourceImageUtil", "getInstance_0", [])
            let l_size = jr.as_i(jr.alen(l_image_array))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.call(l_pre_resource_image_util, "update_2", [l_graphics, jr.aget(l_image_array, jr.get(l_index))])
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
        jr.call(l_choice_group_factory, "init_1", [l_image_array])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ChoiceGroupImageUtil",
        "org.allbinary.image.ChoiceGroupImageUtil",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_0", [], False, c1_m3__init), 
            jr.Method("update_1", ["GL"], False, c1_m4__update), 
            jr.Method("update_1", ["Graphics"], False, c1_m5__update), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

