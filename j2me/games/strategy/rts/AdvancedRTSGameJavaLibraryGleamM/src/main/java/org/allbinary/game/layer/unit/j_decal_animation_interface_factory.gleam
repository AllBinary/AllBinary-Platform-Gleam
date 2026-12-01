// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class DecalAnimationInterfaceFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("DecalAnimationInterfaceFactory", "instance", jr.new("DecalAnimationInterfaceFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("DecalAnimationInterfaceFactory", "instance")
}

fn c1_m3__getanimationfactory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_basic_game_resources, l_basic_color] = jargs
        let l_animation_interface_factory_interface = jr.cell(jr.JNull)
        case jr.truth(jr.eq(l_basic_color, jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "RED"))) {
            True -> {
            jr.set(l_animation_interface_factory_interface, jr.call(jr.call_static("FeaturedAnimationInterfaceFactoryInterfaceFactory", "getInstance_0", []), "get_1", [jr.get_field(l_basic_game_resources, "RESOURCE")]))
            Nil
        }
            False -> {
            jr.set(l_animation_interface_factory_interface, jr.call_static("NullRotationAnimationFactory", "getFactoryInstance_0", []))
            Nil
        }
        }
    jr.get(l_animation_interface_factory_interface)
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "DecalAnimationInterfaceFactory",
        "org.allbinary.game.layer.unit.DecalAnimationInterfaceFactory",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("getAnimationFactory_2", ["BasicGameResources", "BasicColor"], False, c1_m3__getanimationfactory), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

