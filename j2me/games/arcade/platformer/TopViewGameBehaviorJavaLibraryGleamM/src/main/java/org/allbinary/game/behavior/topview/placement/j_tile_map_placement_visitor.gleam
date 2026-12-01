// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview.placement
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class TileMapPlacementVisitor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__visit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_last_map, l_map_data] = jargs
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "TileMapPlacementVisitor",
        "org.allbinary.game.behavior.topview.placement.TileMapPlacementVisitor",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("visit_2", ["TiledMap", "intArrArr"], False, c1_m1__visit), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

