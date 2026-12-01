// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeographicPathFinderBase

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GeographicPathFinderBase", "NULL_GEOGRAPHIC_PATH_FINDER_BASE", jr.new("GeographicPathFinderBase", []))
    jr.JNull
}

fn c1_m3__searchtotalpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start_path_finding_node_list, l_end_path_finding_node_list, l_total_paths] = jargs
    let l_total_paths = jr.as_i(l_total_paths)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m4__searchtotalpathn(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start_path_finding_node_list, l_end_path_finding_node_list, l_total_paths, l_multipass_state] = jargs
    let l_total_paths = jr.as_i(l_total_paths)
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeographicPathFinderBase",
        "org.allbinary.media.graphics.geography.pathfinding.GeographicPathFinderBase",
        "Object",
        [],
        False,
        [#("commonStrings", jr.JNull)],
        [#("NULL_GEOGRAPHIC_PATH_FINDER_BASE", jr.JNull)],
        [
            jr.Method("searchTotalPath_3", ["BasicArrayList", "BasicArrayList", "int"], False, c1_m3__searchtotalpath), 
            jr.Method("searchTotalPathN_4", ["BasicArrayList", "BasicArrayList", "int", "MultipassState"], False, c1_m4__searchtotalpathn), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

