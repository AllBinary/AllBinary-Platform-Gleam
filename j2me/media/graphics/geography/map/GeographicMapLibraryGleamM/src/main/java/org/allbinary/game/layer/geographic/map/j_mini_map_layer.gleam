// Generated Code Do Not Modify
// package org.allbinary.game.layer.geographic.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class MiniMapLayer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "lockObject", jr.new("SynchObject", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m9__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "allBinaryTiledLayer"), "setPosition_3", [jr.get_inherited(this, "MiniMapLayer", "x"), jr.get_inherited(this, "MiniMapLayer", "y"), jr.get_inherited(this, "MiniMapLayer", "z")])
    jr.JNull
}

fn c1_m10__onevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object] = jargs
        jr.call_static("ForcedLogUtil", "log_2", [jr.get_field(jr.call_static("EventStrings", "getInstance_0", []), "PERFORMANCE_MESSAGE"), this])
    jr.JNull
}

fn c1_m11__onremovegeographicmapcellpositionevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position_event] = jargs
        {
            let l_color_composite_interface = jr.call(l_geographic_map_cell_position_event, "getSource_0", [])
            let l_index = jr.as_i(jr.call(jr.get_field(this, "list"), "indexOf_1", [l_color_composite_interface]))
            case jr.truth(jr.ge(l_index, jr.JInt(0))) {
                True -> {
                jr.call(jr.get_field(this, "list"), "removeAt_1", [l_index])
                jr.call(jr.get_field(this, "basicColorList"), "removeAt_1", [l_index])
                jr.call(jr.get_field(this, "positionList"), "removeAt_1", [l_index])
                Nil
            }
                False -> Nil
            }
            Nil
        }
    jr.JNull
}

fn c1_m12__ongeographicmapcellpositionevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position_event] = jargs
        {
            let l_color_composite_interface = jr.call(l_geographic_map_cell_position_event, "getSource_0", [])
            let l_layer_index = jr.cell(jr.as_i(jr.JInt(-1)))
            let l_size = jr.as_i(jr.call(jr.get_field(this, "list"), "size_0", []))
            let l_next_color_composite_interface = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l_next_color_composite_interface, jr.call(jr.get_field(this, "list"), "get_1", [jr.get(l_index)]))
                case jr.truth(jr.eq(jr.get(l_next_color_composite_interface), l_color_composite_interface)) {
                    True -> {
                    jr.set(l_layer_index, jr.as_i(jr.get(l_index)))
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            let l_geographic_map_cell_position = jr.call(jr.get_field(this, "geographicMapCellPositionFactory"), "getInstance_1", [jr.call(l_geographic_map_cell_position_event, "getGeographicMapCellPosition_0", [])])
            let l_point = jr.call(l_geographic_map_cell_position, "getPoint_0", [])
            case jr.truth(jr.eq(jr.get(l_layer_index), jr.JInt(-1))) {
                True -> {
                jr.call(jr.get_field(this, "list"), "add_1", [l_color_composite_interface])
                let l_basic_color = jr.call(l_color_composite_interface, "getBasicColorP_0", [])
                jr.call(jr.get_field(this, "basicColorList"), "add_1", [l_basic_color])
                jr.call(jr.get_field(this, "positionList"), "add_1", [l_point])
                jr.set(l_layer_index, jr.as_i(jr.sub(jr.call(jr.get_field(this, "basicColorList"), "size_0", []), jr.JInt(1))))
                Nil
            }
                False -> {
                jr.call(jr.get_field(this, "positionList"), "set_2", [jr.get(l_layer_index), l_point])
                Nil
            }
            }
            Nil
        }
    jr.JNull
}

fn c1_m13__paintdots(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        let l_local_position_list = jr.get_field(this, "positionList")
        let l_local_basic_color_list = jr.get_field(this, "basicColorList")
        let l_length = jr.as_i(jr.call(l_local_position_list, "size_0", []))
        let l_point = jr.cell(jr.JNull)
        let l_basic_color = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(l_length))
            jr.for_simple(fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.set(l_point, jr.call(l_local_position_list, "get_1", [jr.get(l_index)]))
            jr.set(l_basic_color, jr.call(l_local_basic_color_list, "get_1", [jr.get(l_index)]))
            jr.call(l_graphics, "setColor_1", [jr.call(jr.get(l_basic_color), "intValue_0", [])])
            jr.call(jr.get_field(this, "animationInterface"), "setBasicColorP_1", [jr.get(l_basic_color)])
            jr.call(jr.get_field(this, "animationInterface"), "paintXY_3", [l_graphics, jr.add(jr.call(jr.get(l_point), "getX_0", []), jr.get_inherited(this, "MiniMapLayer", "x")), jr.add(jr.call(jr.get(l_point), "getY_0", []), jr.get_inherited(this, "MiniMapLayer", "y"))])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m14__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call(jr.get_field(this, "allBinaryTiledLayer"), "paint_1", [l_graphics])
        jr.call(this, "paintDots_1", [l_graphics])
    jr.JNull
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_view_position] = jargs
        jr.super_init("AllBinaryLayer", this, [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), jr.new("GameRectangle", [jr.call(jr.call_static("PointFactory", "getInstance_0", []), "createXY_2", [jr.JInt(0), jr.call(l_view_position, "getY_0", [])]), jr.call(jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", []), "getWidth_0", []), jr.call(jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", []), "getHeight_0", [])]), l_view_position])
        c1_jfields(this)
        jr.set_field(this, "allBinaryTiledLayer", jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", []))
        jr.set_field(this, "geographicMapCellPositionFactory", jr.call(l_geographic_map_interface, "getGeographicMapCellPositionFactory_0", []))
        jr.set_field(this, "animationInterface", jr.new("CircleFilledAnimation", [jr.call(jr.get_field(this, "allBinaryTiledLayer"), "getCellWidth_0", []), jr.call(jr.get_field(this, "allBinaryTiledLayer"), "getCellHeight_0", []), jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "WHITE")]))
        jr.set_field(this, "list", jr.new("BasicArrayListD", []))
        jr.set_field(this, "basicColorList", jr.new("BasicArrayListD", []))
        jr.set_field(this, "positionList", jr.new("BasicArrayListD", []))
        jr.call(jr.call_static("GeographicMapCellPositionEventHandler", "getInstance_0", []), "addListener_1", [this])
        jr.call(this, "init_0", [])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "MiniMapLayer",
        "org.allbinary.game.layer.geographic.map.MiniMapLayer",
        "AllBinaryLayer",
        ["GeographicMapCellPositionEventListenerInterface"],
        False,
        [#("lockObject", jr.JNull), #("allBinaryTiledLayer", jr.JNull), #("geographicMapCellPositionFactory", jr.JNull), #("list", jr.JNull), #("basicColorList", jr.JNull), #("positionList", jr.JNull), #("animationInterface", jr.JNull)],
        [],
        [
            jr.Method("init_0", [], False, c1_m9__init), 
            jr.Method("onEvent_1", ["AllBinaryEventObject"], False, c1_m10__onevent), 
            jr.Method("onRemoveGeographicMapCellPositionEvent_1", ["GeographicMapCellPositionEvent"], False, c1_m11__onremovegeographicmapcellpositionevent), 
            jr.Method("onGeographicMapCellPositionEvent_1", ["GeographicMapCellPositionEvent"], False, c1_m12__ongeographicmapcellpositionevent), 
            jr.Method("paintDots_1", ["Graphics"], False, c1_m13__paintdots), 
            jr.Method("paint_1", ["Graphics"], False, c1_m14__paint), 
            jr.Method("jinit_2", ["BasicGeographicMap", "ViewPositionBase"], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}

