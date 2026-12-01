// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class TiledLayerUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("TiledLayerUtil", "instance", jr.new("TiledLayerUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("TiledLayerUtil", "instance")
}

fn c1_m3__keeponborderdmapx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_terrain_tiled_layer, l_x, l_width, l_map_border_buffer_width] = jargs
    let l_x = jr.as_i(l_x)
    let l_width = jr.as_i(l_width)
    let l_map_border_buffer_width = jr.as_i(l_map_border_buffer_width)
        let l_new_x = jr.cell(jr.as_i(l_x))
        let l_max_right = jr.as_i(jr.sub(jr.sub(jr.call(l_terrain_tiled_layer, "getWidth_0", []), l_width), l_map_border_buffer_width))
        case jr.truth(jr.gt(jr.add(l_x, l_width), l_max_right)) {
            True -> {
            jr.set(l_new_x, jr.as_i(l_max_right))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.lt(l_x, l_map_border_buffer_width)) {
            True -> {
            jr.set(l_new_x, jr.as_i(l_map_border_buffer_width))
            Nil
        }
            False -> Nil
        }
    jr.as_i(jr.get(l_new_x))
}

fn c1_m4__keeponborderdmapy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_terrain_tiled_layer, l_y, l_height, l_map_border_buffer_height] = jargs
    let l_y = jr.as_i(l_y)
    let l_height = jr.as_i(l_height)
    let l_map_border_buffer_height = jr.as_i(l_map_border_buffer_height)
        let l_new_y = jr.cell(jr.as_i(l_y))
        let l_max_bottom = jr.as_i(jr.sub(jr.sub(jr.call(l_terrain_tiled_layer, "getHeight_0", []), l_height), l_map_border_buffer_height))
        case jr.truth(jr.gt(jr.add(l_y, l_height), l_max_bottom)) {
            True -> {
            jr.set(l_new_y, jr.as_i(l_max_bottom))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.lt(l_y, l_map_border_buffer_height)) {
            True -> {
            jr.set(l_new_y, jr.as_i(l_map_border_buffer_height))
            Nil
        }
            False -> Nil
        }
    jr.as_i(jr.get(l_new_y))
}

fn c1_m5__keeponmapx(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_terrain_tiled_layer, l_x, l_width] = jargs
    let l_x = jr.as_i(l_x)
    let l_width = jr.as_i(l_width)
        let l_new_x = jr.cell(jr.as_i(l_x))
        let l_max_right = jr.as_i(jr.sub(jr.call(l_terrain_tiled_layer, "getWidth_0", []), l_width))
        case jr.truth(jr.ge(l_x, l_max_right)) {
            True -> {
            jr.set(l_new_x, jr.as_i(l_max_right))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.lt(l_x, jr.JInt(0))) {
            True -> {
            jr.set(l_new_x, jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
    jr.as_i(jr.get(l_new_x))
}

fn c1_m6__keeponmapy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_terrain_tiled_layer, l_y, l_height] = jargs
    let l_y = jr.as_i(l_y)
    let l_height = jr.as_i(l_height)
        let l_new_y = jr.cell(jr.as_i(l_y))
        let l_max_bottom = jr.as_i(jr.sub(jr.call(l_terrain_tiled_layer, "getHeight_0", []), l_height))
        case jr.truth(jr.ge(l_y, l_max_bottom)) {
            True -> {
            jr.set(l_new_y, jr.as_i(l_max_bottom))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.lt(l_y, jr.JInt(0))) {
            True -> {
            jr.set(l_new_y, jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
    jr.as_i(jr.get(l_new_y))
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "TiledLayerUtil",
        "org.allbinary.game.layer.TiledLayerUtil",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("keepOnBorderdMapX_4", ["AllBinaryTiledLayer", "int", "int", "int"], False, c1_m3__keeponborderdmapx), 
            jr.Method("keepOnBorderdMapY_4", ["AllBinaryTiledLayer", "int", "int", "int"], False, c1_m4__keeponborderdmapy), 
            jr.Method("keepOnMapX_3", ["AllBinaryTiledLayer", "int", "int"], False, c1_m5__keeponmapx), 
            jr.Method("keepOnMapY_3", ["AllBinaryTiledLayer", "int", "int"], False, c1_m6__keeponmapy), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

