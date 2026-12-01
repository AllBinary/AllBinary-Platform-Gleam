// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview.placement
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class AllAnimationsEverywhereTileMapPlacementVisitor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__visit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_last_map, l_map_data] = jargs
        let l_size = jr.as_i(jr.alen(l_map_data))
        let l_size2 = jr.as_i(jr.sub(jr.alen(jr.aget(l_map_data, jr.JInt(0))), jr.JInt(7)))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            {
                let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.compound(fn() { jr.get(l_index2) }, fn(jv) { jr.add(jv, jr.JInt(7)) }, fn(jv) { jr.set(l_index2, jv) }) Nil }, fn() {
                jr.aset(jr.aget(l_map_data, jr.get(l_index)), jr.get(l_index2), jr.JInt(1))
                jr.aset(jr.aget(l_map_data, jr.get(l_index)), jr.add(jr.get(l_index2), jr.JInt(1)), jr.JInt(17))
                jr.aset(jr.aget(l_map_data, jr.get(l_index)), jr.add(jr.get(l_index2), jr.JInt(2)), jr.JInt(33))
                jr.aset(jr.aget(l_map_data, jr.get(l_index)), jr.add(jr.get(l_index2), jr.JInt(3)), jr.JInt(49))
                jr.aset(jr.aget(l_map_data, jr.get(l_index)), jr.add(jr.get(l_index2), jr.JInt(4)), jr.JInt(65))
                jr.aset(jr.aget(l_map_data, jr.get(l_index)), jr.add(jr.get(l_index2), jr.JInt(5)), jr.JInt(81))
                jr.aset(jr.aget(l_map_data, jr.get(l_index)), jr.add(jr.get(l_index2), jr.JInt(6)), jr.JInt(97))
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("TileMapPlacementVisitor", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "AllAnimationsEverywhereTileMapPlacementVisitor",
        "org.allbinary.game.behavior.topview.placement.AllAnimationsEverywhereTileMapPlacementVisitor",
        "TileMapPlacementVisitor",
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

