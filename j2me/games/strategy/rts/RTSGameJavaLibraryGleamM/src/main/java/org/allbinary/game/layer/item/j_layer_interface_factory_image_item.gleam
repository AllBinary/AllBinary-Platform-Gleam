// Generated Code Do Not Modify
// package org.allbinary.game.layer.item
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class LayerInterfaceFactoryImageItem

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__getlayerinterfacefactoryinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "layerInterfaceFactoryInterface")
}

fn c1_m5__paintxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.call_super("ABCustomImageItem", this, "paintXY_3", [l_graphics, l_x, l_y])
        {
            let l_index = jr.cell(jr.as_i(jr.alen(jr.get_field(this, "animationArray"))))
            jr.for_simple(fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.call(jr.aget(jr.get_field(this, "animationArray"), jr.get(l_index)), "paintXY_3", [l_graphics, l_x, l_y])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_label, l_img, l_layout, l_alt_text, l_basic_color, l_animation_array, l_layer_interface_factory_interface] = jargs
    let l_layout = jr.as_i(l_layout)
        jr.super_init("ABCustomImageItem", this, [l_label, l_img, l_layout, l_alt_text, l_basic_color, jr.JInt(0)])
        c1_jfields(this)
        jr.set_field(this, "animationArray", l_animation_array)
        jr.set_field(this, "layerInterfaceFactoryInterface", l_layer_interface_factory_interface)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "LayerInterfaceFactoryImageItem",
        "org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem",
        "ABCustomImageItem",
        [],
        False,
        [#("animationArray", jr.JNull), #("layerInterfaceFactoryInterface", jr.JNull)],
        [],
        [
            jr.Method("getLayerInterfaceFactoryInterface_0", [], False, c1_m4__getlayerinterfacefactoryinterface), 
            jr.Method("paintXY_3", ["Graphics", "int", "int"], False, c1_m5__paintxy), 
            jr.Method("jinit_7", ["String", "MidpImage", "int", "String", "BasicColor", "AnimationArr", "LayerInterfaceFactoryInterface"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

