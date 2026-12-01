// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class TileLayerItem

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__setowner(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner] = jargs
    jr.JNull
}

fn c1_m4__getminimumwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "tiledLayer"), "getWidth_0", []))
}

fn c1_m5__getminimumheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "tiledLayer"), "getHeight_0", []))
}

fn c1_m6__getmincontentheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "tiledLayer"), "getHeight_0", []))
}

fn c1_m7__getmincontentwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "tiledLayer"), "getWidth_0", []))
}

fn c1_m8__getprefcontentheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width] = jargs
    let l_width = jr.as_i(l_width)
    jr.as_i(jr.call(jr.get_field(this, "tiledLayer"), "getHeight_0", []))
}

fn c1_m9__getprefcontentwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_height] = jargs
    let l_height = jr.as_i(l_height)
    jr.as_i(jr.call(jr.get_field(this, "tiledLayer"), "getWidth_0", []))
}

fn c1_m10__paintxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.call(jr.get_field(this, "tiledLayer"), "setPosition_3", [l_x, l_y, jr.call(jr.get_field(this, "tiledLayer"), "getZP_0", [])])
        jr.call(jr.get_field(this, "tiledLayer"), "paint_1", [l_graphics])
    jr.JNull
}

fn c1_m11__paintunselected(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.JNull
}

fn c1_m12__getlabel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call_super("ABCustomItem", this, "getLabel_0", [])
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_label, l_tiled_layer, l_layout, l_alt_text, l_background_basic_color, l_foreground_basic_color] = jargs
    let l_layout = jr.as_i(l_layout)
        jr.super_init("ABCustomItem", this, [l_label, l_background_basic_color, l_foreground_basic_color])
        c1_jfields(this)
        jr.set_field(this, "tiledLayer", l_tiled_layer)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "TileLayerItem",
        "org.allbinary.game.layer.TileLayerItem",
        "ABCustomItem",
        ["ABCustomItemInterface"],
        False,
        [#("tiledLayer", jr.JNull)],
        [],
        [
            jr.Method("setOwner_1", ["Screen"], False, c1_m3__setowner), 
            jr.Method("getMinimumWidth_0", [], False, c1_m4__getminimumwidth), 
            jr.Method("getMinimumHeight_0", [], False, c1_m5__getminimumheight), 
            jr.Method("getMinContentHeight_0", [], False, c1_m6__getmincontentheight), 
            jr.Method("getMinContentWidth_0", [], False, c1_m7__getmincontentwidth), 
            jr.Method("getPrefContentHeight_1", ["int"], False, c1_m8__getprefcontentheight), 
            jr.Method("getPrefContentWidth_1", ["int"], False, c1_m9__getprefcontentwidth), 
            jr.Method("paintXY_3", ["Graphics", "int", "int"], False, c1_m10__paintxy), 
            jr.Method("paintUnselected_3", ["Graphics", "int", "int"], False, c1_m11__paintunselected), 
            jr.Method("getLabel_0", [], False, c1_m12__getlabel), 
            jr.Method("jinit_6", ["String", "AllBinaryTiledLayer", "int", "String", "BasicColor", "BasicColor"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

