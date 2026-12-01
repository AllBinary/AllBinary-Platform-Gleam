// Generated Code Do Not Modify
// package org.allbinary.game.layer.geological.resources
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ResourceWaypointLayer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__createhudpaintable(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_rts_layer_hud_paintable = jr.call_static("GeologicalResourceInfoHudPaintableSingleton", "getInstance_0", [])
        jr.call(l_rts_layer_hud_paintable, "setBasicColorP_1", [jr.call(jr.get_inherited(this, "ResourceWaypointLayer", "allBinaryGameLayerManagerP"), "getForegroundBasicColor_0", [])])
        jr.call(l_rts_layer_hud_paintable, "setRtsLayer_1", [this])
    l_rts_layer_hud_paintable
}

fn c1_m3__gethudpaintable(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_rts_layer_hud_paintable = jr.call_static("GeologicalResourceInfoHudPaintableSingleton", "getInstance_0", [])
    l_rts_layer_hud_paintable
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_remote_info, l_parent_layer, l_group_interface, l_root_name, l_name, l_animation_interface_factory_interface, l_procedural_animation_interface_factory_interface, l_rectangle, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.super_init("WaypointLayer", this, [l_remote_info, l_parent_layer, l_group_interface, l_root_name, l_name, l_animation_interface_factory_interface, l_procedural_animation_interface_factory_interface, l_rectangle, l_x, l_y])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ResourceWaypointLayer",
        "org.allbinary.game.layer.geological.resources.ResourceWaypointLayer",
        "WaypointLayer",
        [],
        False,
        [],
        [],
        [
            jr.Method("createHudPaintable_0", [], False, c1_m2__createhudpaintable), 
            jr.Method("getHudPaintable_0", [], False, c1_m3__gethudpaintable), 
            jr.Method("jinit_10", ["RemoteInfo", "PathFindingLayerInterface", "GroupArr", "String", "String", "AnimationInterfaceFactoryInterface", "ProceduralAnimationInterfaceFactoryInterface", "Rectangle", "int", "int"], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

