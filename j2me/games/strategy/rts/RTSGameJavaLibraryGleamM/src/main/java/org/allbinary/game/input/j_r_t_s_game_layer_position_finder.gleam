// Generated Code Do Not Modify
// package org.allbinary.game.input
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RTSGameLayerPositionFinder

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("RTSGameLayerPositionFinder", "instance", jr.new("RTSGameLayerPositionFinder", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("RTSGameLayerPositionFinder", "instance")
}

fn c1_m4__getlayerinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
    jr.call(jr.call_static("DropCellPositionHistory", "getInstance_0", []), "getLayerInterface_1", [l_geographic_map_cell_position])
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RTSGameLayerPositionFinder",
        "org.allbinary.game.input.RTSGameLayerPositionFinder",
        "Object",
        ["LayerPositionFinderInterface"],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("getLayerInterface_1", ["GeographicMapCellPosition"], False, c1_m4__getlayerinterface), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

