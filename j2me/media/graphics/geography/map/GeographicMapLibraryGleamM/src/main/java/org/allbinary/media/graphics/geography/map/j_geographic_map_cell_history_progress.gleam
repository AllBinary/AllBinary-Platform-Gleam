// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeographicMapCellHistoryProgress

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "totalVisitedArray", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_INT_ARRAY"))
    jr.set_field(this, "geographicMapCellHistoryArray", jr.get_static("GeographicMapCellHistory", "NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "totalVisitedArray", jr.new_array("I", 1, [jr.alen(jr.get_field(this, "geographicMapCellHistoryArray"))]))
    jr.JNull
}

fn c1_m5__isanyprogress(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_is_progressing = jr.cell(jr.JBool(False))
        let l_size = jr.as_i(jr.alen(jr.get_field(this, "geographicMapCellHistoryArray")))
        let l_current_total_visited = jr.cell(jr.as_i(jr.JInt(0)))
        let l_total_visited = jr.cell(jr.as_i(jr.JInt(0)))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_total_visited, jr.as_i(jr.call(jr.aget(jr.get_field(this, "geographicMapCellHistoryArray"), jr.get(l_index)), "getTotalVisited_0", [])))
            jr.set(l_current_total_visited, jr.as_i(jr.aget(jr.get_field(this, "totalVisitedArray"), jr.get(l_index))))
            case jr.truth(jr.lt(jr.get(l_current_total_visited), jr.get(l_total_visited))) {
                True -> {
                jr.set(l_is_progressing, jr.JBool(True))
                jr.aset(jr.get_field(this, "totalVisitedArray"), jr.get(l_index), jr.as_i(jr.get(l_total_visited)))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.get(l_is_progressing)
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_history_array] = jargs
    jr.super_init("GeographicMapCellHistoryProgressBase", this, [])
    c1_jfields(this)
        jr.set_field(this, "geographicMapCellHistoryArray", l_geographic_map_cell_history_array)
        jr.call(this, "init_0", [])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeographicMapCellHistoryProgress",
        "org.allbinary.media.graphics.geography.map.GeographicMapCellHistoryProgress",
        "GeographicMapCellHistoryProgressBase",
        [],
        False,
        [#("totalVisitedArray", jr.JNull), #("geographicMapCellHistoryArray", jr.JNull)],
        [],
        [
            jr.Method("init_0", [], False, c1_m4__init), 
            jr.Method("isAnyProgress_0", [], False, c1_m5__isanyprogress), 
            jr.Method("jinit_1", ["GeographicMapCellHistoryArr"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

