// Generated Code Do Not Modify
// package org.allbinary.game.input.form
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class VisibleCellPositionsSingleton

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "stationaryVisibleCellPositions", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_SHORT_ARRAY_ARRAY"))
    jr.set_field(this, "visibleCellPositions", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_SHORT_ARRAY_ARRAY"))
    jr.set_field(this, "currentlyVisibleCellPositions", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_SHORT_ARRAY_ARRAY"))
    jr.set_field(this, "ALL_VISIBLE_TILEDLAYER", jr.new("SimpleTiledLayer", [jr.JInt(0), jr.JInt(0), jr.JInt(0), jr.JInt(0)]))
    jr.set_field(this, "simpleTiledLayer", jr.get_field(this, "ALL_VISIBLE_TILEDLAYER"))
    jr.set_field(this, "paintSimpleTiledLayer", jr.get_field(this, "ALL_VISIBLE_TILEDLAYER"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("VisibleCellPositionsSingleton", "instance", jr.new("VisibleCellPositionsSingleton", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("VisibleCellPositionsSingleton", "instance")
}

fn c1_m11__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_simple_tiled_layer] = jargs
        jr.set_field(this, "paintSimpleTiledLayer", jr.get_field(this, "ALL_VISIBLE_TILEDLAYER"))
        jr.set_field(this, "currentIndex", jr.as_i(jr.JInt(0)))
        let l_rows = jr.as_i(jr.call(l_simple_tiled_layer, "getRows_0", []))
        let l_columns = jr.as_i(jr.call(l_simple_tiled_layer, "getColumns_0", []))
        jr.set_field(this, "stationaryVisibleCellPositions", jr.new_array("S", 2, [l_rows, l_columns]))
        jr.set_field(this, "visibleCellPositions", jr.new_array("S", 2, [l_rows, l_columns]))
        jr.set_field(this, "currentlyVisibleCellPositions", jr.new_array("S", 2, [l_rows, l_columns]))
        jr.call(this, "setSimpleTiledLayer_1", [l_simple_tiled_layer])
    jr.JNull
}

fn c1_m12__onevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object] = jargs
        jr.call_static("ForcedLogUtil", "log_2", [jr.get_field(jr.call_static("EventStrings", "getInstance_0", []), "PERFORMANCE_MESSAGE"), this])
    jr.JNull
}

fn c1_m13__onbuildingevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event] = jargs
        jr.set_field(this, "paintSimpleTiledLayer", jr.get_field(this, "simpleTiledLayer"))
    jr.JNull
}

fn c1_m14__onmoveevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scroll_map_event] = jargs
        jr.call(this, "move_2", [jr.call(l_scroll_map_event, "getDx_0", []), jr.call(l_scroll_map_event, "getDy_0", [])])
    jr.JNull
}

fn c1_m15__addstationarycellpositions(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_list] = jargs
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_list, "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_cell_position = jr.call(l_list, "get_1", [jr.get(l_index)])
            jr.incr(fn() { jr.aget(jr.aget(jr.get_field(this, "stationaryVisibleCellPositions"), jr.call(l_cell_position, "getRow_0", [])), jr.call(l_cell_position, "getColumn_0", [])) }, fn(jv) { jr.aset(jr.aget(jr.get_field(this, "stationaryVisibleCellPositions"), jr.call(l_cell_position, "getRow_0", [])), jr.call(l_cell_position, "getColumn_0", []), jv) }, 1, True)
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m16__removestationarycellpositions(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_list] = jargs
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_list, "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_cell_position = jr.call(l_list, "get_1", [jr.get(l_index)])
            jr.incr(fn() { jr.aget(jr.aget(jr.get_field(this, "stationaryVisibleCellPositions"), jr.call(l_cell_position, "getRow_0", [])), jr.call(l_cell_position, "getColumn_0", [])) }, fn(jv) { jr.aset(jr.aget(jr.get_field(this, "stationaryVisibleCellPositions"), jr.call(l_cell_position, "getRow_0", [])), jr.call(l_cell_position, "getColumn_0", []), jv) }, -1, True)
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m17__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_field(this, "currentIndex"), jr.JInt(0))) {
            True -> {
            let l_temp = jr.get_field(this, "currentlyVisibleCellPositions")
            jr.set_field(this, "currentlyVisibleCellPositions", jr.get_field(this, "visibleCellPositions"))
            jr.set_field(this, "visibleCellPositions", l_temp)
            {
                let l_index = jr.cell(jr.as_i(jr.sub(jr.alen(jr.get_field(this, "visibleCellPositions")), jr.JInt(1))))
                jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
                {
                    let l_index2 = jr.cell(jr.as_i(jr.sub(jr.alen(jr.aget(jr.get_field(this, "visibleCellPositions"), jr.JInt(0))), jr.JInt(1))))
                    jr.for_loop("", fn() { jr.ge(jr.get(l_index2), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, -1, True) Nil }, fn() {
                    jr.aset(jr.aget(jr.get_field(this, "visibleCellPositions"), jr.get(l_index)), jr.get(l_index2), jr.aget(jr.aget(jr.get_field(this, "stationaryVisibleCellPositions"), jr.get(l_index)), jr.get(l_index2)))
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
        jr.incr(fn() { jr.get_field(this, "currentIndex") }, fn(jv) { jr.set_field(this, "currentIndex", jv) }, 1, True)
        case jr.truth(jr.gt(jr.get_field(this, "currentIndex"), jr.JInt(10))) {
            True -> {
            jr.set_field(this, "currentIndex", jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m18__shouldprocess(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.eq(jr.get_field(this, "currentIndex"), jr.JInt(0))) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(False))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m19__addcellpositions(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_list] = jargs
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_list, "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_cell_position = jr.call(l_list, "get_1", [jr.get(l_index)])
            jr.incr(fn() { jr.aget(jr.aget(jr.get_field(this, "visibleCellPositions"), jr.call(l_cell_position, "getRow_0", [])), jr.call(l_cell_position, "getColumn_0", [])) }, fn(jv) { jr.aset(jr.aget(jr.get_field(this, "visibleCellPositions"), jr.call(l_cell_position, "getRow_0", [])), jr.call(l_cell_position, "getColumn_0", []), jv) }, 1, True)
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m20__isvisible(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell_position] = jargs
    jr.method(fn() {
            case jr.truth(jr.gt(jr.aget(jr.aget(jr.get_field(this, "visibleCellPositions"), jr.call(l_cell_position, "getRow_0", [])), jr.call(l_cell_position, "getColumn_0", [])), jr.JInt(0))) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(False))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m21__move(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_dx, l_dy] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
        jr.call(jr.call(this, "getSimpleTiledLayer_0", []), "moveDXY_2", [l_dx, l_dy])
    jr.JNull
}

fn c1_m22__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call(jr.get_field(this, "paintSimpleTiledLayer"), "paint_2", [l_graphics, jr.get_field(this, "currentlyVisibleCellPositions")])
    jr.JNull
}

fn c1_m23__setsimpletiledlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_simple_tiled_layer] = jargs
        jr.set_field(this, "simpleTiledLayer", l_simple_tiled_layer)
    jr.JNull
}

fn c1_m24__getsimpletiledlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "simpleTiledLayer")
}

fn c1_jinit10(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.call(jr.call_static("LocalPlayerBuildingEventHandler", "getInstance_0", []), "addListenerInterface_1", [this])
        jr.call(jr.call_static("ScrollMapEventHandler", "getInstance_0", []), "addListenerInterface_1", [this])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "VisibleCellPositionsSingleton",
        "org.allbinary.game.input.form.VisibleCellPositionsSingleton",
        "Object",
        ["BuildingEventListenerInterface", "ScrollMapEventListenerInterface"],
        False,
        [#("stationaryVisibleCellPositions", jr.JNull), #("visibleCellPositions", jr.JNull), #("currentlyVisibleCellPositions", jr.JNull), #("ALL_VISIBLE_TILEDLAYER", jr.JNull), #("simpleTiledLayer", jr.JNull), #("paintSimpleTiledLayer", jr.JNull), #("currentIndex", jr.JInt(0))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_1", ["SimpleTiledLayer"], False, c1_m11__init), 
            jr.Method("onEvent_1", ["AllBinaryEventObject"], False, c1_m12__onevent), 
            jr.Method("onBuildingEvent_1", ["RTSLayerEvent"], False, c1_m13__onbuildingevent), 
            jr.Method("onMoveEvent_1", ["ScrollMapEvent"], False, c1_m14__onmoveevent), 
            jr.Method("addStationaryCellPositions_1", ["BasicArrayList"], False, c1_m15__addstationarycellpositions), 
            jr.Method("removeStationaryCellPositions_1", ["BasicArrayList"], False, c1_m16__removestationarycellpositions), 
            jr.Method("update_0", [], False, c1_m17__update), 
            jr.Method("shouldProcess_0", [], False, c1_m18__shouldprocess), 
            jr.Method("addCellPositions_1", ["BasicArrayList"], False, c1_m19__addcellpositions), 
            jr.Method("isVisible_1", ["CellPosition"], False, c1_m20__isvisible), 
            jr.Method("move_2", ["int", "int"], False, c1_m21__move), 
            jr.Method("paint_1", ["Graphics"], False, c1_m22__paint), 
            jr.Method("setSimpleTiledLayer_1", ["SimpleTiledLayer"], False, c1_m23__setsimpletiledlayer), 
            jr.Method("getSimpleTiledLayer_0", [], False, c1_m24__getsimpletiledlayer), 
            jr.Method("jinit_0", [], False, c1_jinit10)],
        c1_jfields,
        c1_jclinit,
    )
}

