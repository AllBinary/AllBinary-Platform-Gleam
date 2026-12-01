// Generated Code Do Not Modify
// package org.allbinary.game.media.graphics.geography.map.racetrack
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class SimplePathFinderGraphVisitorFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface] = jargs
    jr.new("BasePathFinderGraphVisitor", [l_geographic_map_interface, jr.get_field(this, "edgeMinimum"), jr.get_field(this, "minPathWeight"), jr.get_field(this, "maxPathWeight")])
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_edge_minimum, l_min_path_weight, l_max_path_weight] = jargs
    let l_edge_minimum = jr.as_i(l_edge_minimum)
    let l_min_path_weight = jr.as_i(l_min_path_weight)
    let l_max_path_weight = jr.as_i(l_max_path_weight)
    jr.super_init("PathFinderGraphVisitorFactoryBase", this, [])
    c1_jfields(this)
        jr.set_field(this, "edgeMinimum", jr.as_i(l_edge_minimum))
        jr.set_field(this, "minPathWeight", jr.as_i(l_min_path_weight))
        jr.set_field(this, "maxPathWeight", jr.as_i(l_max_path_weight))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "SimplePathFinderGraphVisitorFactory",
        "org.allbinary.game.media.graphics.geography.map.racetrack.SimplePathFinderGraphVisitorFactory",
        "PathFinderGraphVisitorFactoryBase",
        [],
        False,
        [#("edgeMinimum", jr.JInt(0)), #("minPathWeight", jr.JInt(0)), #("maxPathWeight", jr.JInt(0))],
        [],
        [
            jr.Method("getInstance_1", ["BasicGeographicMap"], False, c1_m5__getinstance), 
            jr.Method("jinit_3", ["int", "int", "int"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

