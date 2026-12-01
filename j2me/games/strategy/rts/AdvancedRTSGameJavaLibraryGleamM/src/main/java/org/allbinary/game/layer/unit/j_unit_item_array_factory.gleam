// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class UnitItemArrayFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "commonSeps", jr.call_static("CommonSeps", "getInstance_0", []))
    jr.set_field(this, "basicColor", jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "WHITE"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("UnitItemArrayFactory", "ITEMS", jr.get_field(jr.call_static("CustomItemUtil", "getInstance_0", []), "CUSTOM_ITEM_ARRAY"))
    jr.JNull
}

fn c1_m6__createflagitem(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_flag_resources, l_layer_interface_factory_interface] = jargs
        let l_name = jr.cell(jr.get_field(l_flag_resources, "NAME"))
        let l_index = jr.as_i(jr.call(jr.get(l_name), "indexOf_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")]))
        case jr.truth(jr.ge(l_index, jr.JInt(0))) {
            True -> {
            jr.set(l_name, jr.call(jr.get(l_name), "substring_1", [l_index]))
            Nil
        }
            False -> Nil
        }
    jr.call(this, "createNamedFlagItem_3", [l_flag_resources, jr.get(l_name), l_layer_interface_factory_interface])
}

fn c1_m7__createnamedflagitem(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_flag_resources, l_name, l_layer_interface_factory_interface] = jargs
        let l__i_m_a_g_e___c_a_c_h_e = jr.call_static("GameFeatureImageCacheFactory", "getInstance_0", [])
        let l_image = jr.call(l__i_m_a_g_e___c_a_c_h_e, "getWithKey_1", [jr.get_field(l_flag_resources, "RESOURCE_ICON")])
        let l_item = jr.new("LayerInterfaceFactoryImageItem", [l_name, l_image, jr.get_static("LcduiImageItem", "LAYOUT_DEFAULT"), jr.get_field(l_flag_resources, "NAME"), jr.get_field(this, "basicColor"), jr.array_of("L", [jr.new("RTSLayerTextAnimation", [jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "DRAGGABLE"), l_image])]), l_layer_interface_factory_interface])
    l_item
}

fn c1_m8__getitems(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("UnitItemArrayFactory", "ITEMS")
}

fn c1_m9__getresources(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "resources")
}

fn c1_m10__indexof(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_basic_game_resources] = jargs
    jr.method(fn() {
            {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.alen(jr.get_field(this, "resources")), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            case jr.truth(jr.eq(jr.aget(jr.get_field(this, "resources"), jr.get(l_index)), l_basic_game_resources)) {
                True -> {
                jr.ret(jr.as_i(jr.get(l_index)))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.as_i(jr.JInt(-1)))
        jr.JNull
    })
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_resources] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "resources", l_resources)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "UnitItemArrayFactory",
        "org.allbinary.game.layer.unit.UnitItemArrayFactory",
        "Object",
        ["ItemArraySingletonFactoryInterface"],
        False,
        [#("commonSeps", jr.JNull), #("basicColor", jr.JNull), #("resources", jr.JNull)],
        [#("ITEMS", jr.JNull)],
        [
            jr.Method("createFlagItem_2", ["FlagGameResources", "LayerInterfaceFactoryInterface"], False, c1_m6__createflagitem), 
            jr.Method("createNamedFlagItem_3", ["FlagGameResources", "String", "LayerInterfaceFactoryInterface"], False, c1_m7__createnamedflagitem), 
            jr.Method("getItems_0", [], False, c1_m8__getitems), 
            jr.Method("getResources_0", [], False, c1_m9__getresources), 
            jr.Method("indexOf_1", ["BasicGameResources"], False, c1_m10__indexof), 
            jr.Method("jinit_1", ["BasicGameResourcesArr"], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

