// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.drop
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BaseDropCellPositionGenerator

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__getname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.call_inherited(this, "BaseDropCellPositionGenerator", "getClass_0", []), "getName_0", [])
}

fn c1_m2__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager, l_geographic_map_interface] = jargs
    jr.JNull
}

fn c1_m3__isdropallowedat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
    jr.JBool(True)
}

fn c1_m4__processtick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_layer_manager] = jargs
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BaseDropCellPositionGenerator",
        "org.allbinary.media.graphics.geography.map.drop.BaseDropCellPositionGenerator",
        "Object",
        ["DropCellPositionGeneratorInterface"],
        False,
        [],
        [],
        [
            jr.Method("getName_0", [], False, c1_m1__getname), 
            jr.Method("update_2", ["AllBinaryGameLayerManager", "BasicGeographicMap"], False, c1_m2__update), 
            jr.Method("isDropAllowedAt_1", ["GeographicMapCellPosition"], False, c1_m3__isdropallowedat), 
            jr.Method("processTick_1", ["AllBinaryLayerManager"], False, c1_m4__processtick), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

