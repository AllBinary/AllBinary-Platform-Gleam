// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class AdvancedRTSLayerFormFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
    jr.get_field(this, "scrollSelectionForm")
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_label, l_item_array_factory_interface] = jargs
    jr.super_init("RTSLayerFormFactory", this, [])
    c1_jfields(this)
        let l_scroll_selection_form = jr.cell(jr.call_static("ScrollSelectionForm", "getNullScrollSelectionForm_0", []))
        jr.try_catch(fn() {
            let l_items = jr.call(l_item_array_factory_interface, "getItems_0", [])
            jr.set(l_scroll_selection_form, jr.call_static("RTSScrollSelectionFormFactory", "getInstance_2", [l_label, l_items]))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.get_field(l_common_strings, "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
        jr.set_field(this, "scrollSelectionForm", jr.get(l_scroll_selection_form))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "AdvancedRTSLayerFormFactory",
        "org.allbinary.game.layer.AdvancedRTSLayerFormFactory",
        "RTSLayerFormFactory",
        [],
        False,
        [#("logUtil", jr.JNull), #("scrollSelectionForm", jr.JNull)],
        [],
        [
            jr.Method("getInstance_1", ["RTSLayer"], False, c1_m4__getinstance), 
            jr.Method("jinit_2", ["String", "ItemArraySingletonFactoryInterface"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

