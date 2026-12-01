// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PlayerTopViewCharacterBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__terrainevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_direction, l_x, l_y, l_geographic_map_interface_array, l_geographic_map_cell_position] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.call(jr.call_static("TrackingEventHandler", "getInstance_0", []), "fireEvent_1", [jr.call(jr.call_static("TrackingEventCircularStaticPool", "getInstance_0", []), "getNextInstance_1", [l_layer])])
    jr.JNull
}

fn c1_m3__terrainmove(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_geographic_map_interface_array, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_basic_geographic_map_util = jr.call_static("BasicGeographicMapUtil", "getInstance_0", [])
        jr.call(l_basic_geographic_map_util, "setPosition_3", [l_geographic_map_interface_array, l_x, l_y])
    jr.JNull
}

fn c1_m4__moveifonscreen(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_ax, l_ay] = jargs
    let l_ax = jr.as_i(l_ax)
    let l_ay = jr.as_i(l_ay)
    jr.JNull
}

fn c1_m5__istiledlayermoveable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_terrain_tiled_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    case jr.truth(case jr.truth(jr.lt(jr.add(jr.call(l_terrain_tiled_layer, "getXP_0", []), jr.call(jr.call_static("DisplayInfoSingleton", "getInstance_0", []), "getLastWidth_0", [])), jr.call(l_terrain_tiled_layer, "getWidth_0", []))) { True -> jr.JBool(True) False -> jr.lt(l_x, jr.JInt(0)) }) { True -> case jr.truth(jr.gt(jr.call(l_terrain_tiled_layer, "getXP_0", []), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.gt(l_x, jr.JInt(0)) } False -> jr.JBool(False) }
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("TopViewCharacterBehavior", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PlayerTopViewCharacterBehavior",
        "org.allbinary.game.behavior.topview.PlayerTopViewCharacterBehavior",
        "TopViewCharacterBehavior",
        [],
        False,
        [#("logUtil", jr.JNull)],
        [],
        [
            jr.Method("terrainEvent_6", ["AllBinaryLayer", "Direction", "int", "int", "BasicGeographicMapArr", "GeographicMapCellPosition"], False, c1_m2__terrainevent), 
            jr.Method("terrainMove_4", ["AllBinaryLayer", "BasicGeographicMapArr", "int", "int"], False, c1_m3__terrainmove), 
            jr.Method("moveIfOnScreen_3", ["AllBinaryLayer", "int", "int"], False, c1_m4__moveifonscreen), 
            jr.Method("isTiledLayerMoveable_3", ["AllBinaryTiledLayer", "int", "int"], False, c1_m5__istiledlayermoveable), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

