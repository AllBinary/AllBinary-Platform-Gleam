// Generated Code Do Not Modify
// package org.allbinary.game.layer.geographic.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ImageMiniMapLayer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "image", jr.get_static("NullImage", "NULL_IMAGE"))
    jr.set_field(this, "anchor", jr.as_i(jr.get_static("Anchor", "TOP_LEFT")))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_a_width = jr.as_i(jr.call(jr.get_inherited(this, "ImageMiniMapLayer", "allBinaryTiledLayer"), "getWidth_0", []))
        let l_a_height = jr.as_i(jr.call(jr.get_inherited(this, "ImageMiniMapLayer", "allBinaryTiledLayer"), "getHeight_0", []))
        jr.set_field(this, "image", jr.call_static("PaintableToImageUtil", "getImage_3", [jr.get_inherited(this, "ImageMiniMapLayer", "allBinaryTiledLayer"), l_a_width, l_a_height]))
    jr.JNull
}

fn c1_m5__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call(l_graphics, "drawImage_4", [jr.get_field(this, "image"), jr.get_inherited(this, "ImageMiniMapLayer", "x"), jr.get_inherited(this, "ImageMiniMapLayer", "y"), jr.get_field(this, "anchor")])
        jr.call_inherited(this, "ImageMiniMapLayer", "paintDots_1", [l_graphics])
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_view_position] = jargs
        jr.super_init("MiniMapLayer", this, [l_geographic_map_interface, l_view_position])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ImageMiniMapLayer",
        "org.allbinary.game.layer.geographic.map.ImageMiniMapLayer",
        "MiniMapLayer",
        [],
        False,
        [#("image", jr.JNull), #("anchor", jr.JInt(0))],
        [],
        [
            jr.Method("init_0", [], False, c1_m3__init), 
            jr.Method("paint_1", ["Graphics"], False, c1_m5__paint), 
            jr.Method("jinit_2", ["BasicGeographicMap", "ViewPositionBase"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

