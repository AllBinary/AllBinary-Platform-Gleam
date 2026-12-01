// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ColorFromEventUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "YELLOW", jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "YELLOW"))
    jr.set_field(this, "COLOR_INT", jr.as_i(jr.call(jr.get_field(this, "YELLOW"), "intValue_0", [])))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ColorFromEventUtil", "instance", jr.new("ColorFromEventUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ColorFromEventUtil", "instance")
}

fn c1_m5__getforegroundcolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_canvas_interface] = jargs
        let l_color = jr.cell(jr.get_field(this, "YELLOW"))
        let l_geographic_map_composite_interface = jr.call(l_game_canvas_interface, "getLayerManager_0", [])
        let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
        case jr.truth(jr.ne(l_geographic_map_interface, jr.JNull)) {
            True -> {
            let l_foreground_basic_color = jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])
            jr.set(l_color, l_foreground_basic_color)
            Nil
        }
            False -> Nil
        }
    jr.get(l_color)
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ColorFromEventUtil",
        "org.allbinary.media.graphics.geography.map.ColorFromEventUtil",
        "Object",
        [],
        False,
        [#("YELLOW", jr.JNull), #("COLOR_INT", jr.JInt(0))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("getForegroundColor_1", ["AllBinaryGameCanvas"], False, c1_m5__getforegroundcolor), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

