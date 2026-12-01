// Generated Code Do Not Modify
// package org.allbinary.game.view
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class StaticTileLayerIntoPositionViewPosition

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("StaticTileLayerIntoPositionViewPosition", "tiledLayer", jr.call_static("NullLayer", "getInstance_0", []))
    jr.set_static("StaticTileLayerIntoPositionViewPosition", "layer", jr.get_static("AllBinaryLayer", "NULL_ALLBINARY_LAYER"))
    jr.JNull
}

fn c1_m4__getx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.sub(jr.call_super("ViewPosition", this, "getX_0", []), jr.call(jr.get_static("StaticTileLayerIntoPositionViewPosition", "tiledLayer"), "getXP_0", [])))
}

fn c1_m5__gety(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.sub(jr.call_super("ViewPosition", this, "getY_0", []), jr.call(jr.get_static("StaticTileLayerIntoPositionViewPosition", "tiledLayer"), "getYP_0", [])))
}

fn c1_m6__getz(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.sub(jr.call_super("ViewPosition", this, "getZ_0", []), jr.call(jr.get_static("StaticTileLayerIntoPositionViewPosition", "tiledLayer"), "getZP_0", [])))
}

fn c1_m7__settiledlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tiled_layer] = jargs
        jr.set_static("StaticTileLayerIntoPositionViewPosition", "tiledLayer", l_tiled_layer)
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.super_init("ViewPosition", this, [jr.JInt(0), jr.JInt(0), jr.JInt(0)])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "StaticTileLayerIntoPositionViewPosition",
        "org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition",
        "ViewPosition",
        [],
        False,
        [],
        [#("tiledLayer", jr.JNull), #("layer", jr.JNull)],
        [
            jr.Method("getX_0", [], False, c1_m4__getx), 
            jr.Method("getY_0", [], False, c1_m5__gety), 
            jr.Method("getZ_0", [], False, c1_m6__getz), 
            jr.Method("setTiledLayer_1", ["AllBinaryTiledLayer"], True, c1_m7__settiledlayer), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

