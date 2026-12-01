// Generated Code Do Not Modify
// package org.allbinary.game.input.form
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class AdvancedRTSGameLayerPositionFinder

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("AdvancedRTSGameLayerPositionFinder", "instance", jr.new("AdvancedRTSGameLayerPositionFinder", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("AdvancedRTSGameLayerPositionFinder", "instance")
}

fn c1_m4__getlayerinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
        let l_layer_interface = jr.cell(jr.call(jr.call_static("DropCellPositionHistory", "getInstance_0", []), "getLayerInterface_1", [l_geographic_map_cell_position]))
        case jr.truth(jr.eq(jr.get(l_layer_interface), jr.get_static("AllBinaryLayer", "NULL_ALLBINARY_LAYER"))) {
            True -> {
            jr.set(l_layer_interface, jr.call(jr.call_static("WaypointCellPositionHistory", "getInstance_0", []), "getLayerInterface_1", [l_geographic_map_cell_position]))
            Nil
        }
            False -> Nil
        }
    jr.get(l_layer_interface)
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "AdvancedRTSGameLayerPositionFinder",
        "org.allbinary.game.input.form.AdvancedRTSGameLayerPositionFinder",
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

