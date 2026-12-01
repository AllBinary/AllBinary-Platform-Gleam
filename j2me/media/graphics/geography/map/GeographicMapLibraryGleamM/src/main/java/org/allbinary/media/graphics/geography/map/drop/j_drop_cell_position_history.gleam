// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.drop
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class DropCellPositionHistory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "cellPositionFactory", jr.call_static("CellPositionFactory", "getInstance_0", []))
    jr.set_field(this, "positionList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "layerList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("DropCellPositionHistory", "SINGLETON", jr.new("DropCellPositionHistory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("DropCellPositionHistory", "SINGLETON")
}

fn c1_m6__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell_position, l_layer_interface] = jargs
        jr.call(jr.get_field(this, "positionList"), "add_1", [l_cell_position])
        jr.call(jr.get_field(this, "layerList"), "add_1", [l_layer_interface])
    jr.JNull
}

fn c1_m7__addall(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_list, l_layer_interface] = jargs
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_list, "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            jr.call(this, "add_2", [jr.call(l_list, "get_1", [jr.get(l_index)]), l_layer_interface])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m8__remove(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell_position] = jargs
        let l_index = jr.as_i(jr.call(jr.get_field(this, "positionList"), "indexOf_1", [l_cell_position]))
        case jr.truth(jr.ge(l_index, jr.JInt(0))) {
            True -> {
            jr.call(jr.get_field(this, "positionList"), "removeAt_1", [l_index])
            jr.call(jr.get_field(this, "layerList"), "removeAt_1", [l_index])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m9__removeall(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_interface] = jargs
        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
        jr.while_loop("", fn() { jr.ne(jr.get(l_index), jr.JInt(-1)) }, fn() {
            jr.set(l_index, jr.as_i(jr.call(jr.get_field(this, "layerList"), "indexOf_1", [l_layer_interface])))
            case jr.truth(jr.ge(jr.get(l_index), jr.JInt(0))) {
                True -> {
                jr.call(jr.get_field(this, "positionList"), "removeAt_1", [jr.get(l_index)])
                jr.call(jr.get_field(this, "layerList"), "removeAt_1", [jr.get(l_index)])
                Nil
            }
                False -> Nil
            }
            Nil
        })
    jr.JNull
}

fn c1_m10__clear(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "positionList"), "clear_0", [])
        jr.call(jr.get_field(this, "layerList"), "clear_0", [])
    jr.JNull
}

fn c1_m11__iscellpositionwithdrop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell_position] = jargs
    jr.call(jr.get_field(this, "positionList"), "contains_1", [l_cell_position])
}

fn c1_m12__anycellpositionwithdrop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_list] = jargs
    jr.method(fn() {
            {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_list, "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            case jr.truth(jr.call(this, "isCellPositionWithDrop_1", [jr.call(l_list, "get_1", [jr.get(l_index)])])) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m13__getcellpositionwithdrop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_list] = jargs
    jr.method(fn() {
            let l_cell_position = jr.cell(jr.JNull)
            {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_list, "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            jr.set(l_cell_position, jr.call(l_list, "get_1", [jr.get(l_index)]))
            case jr.truth(jr.call(this, "isCellPositionWithDrop_1", [jr.get(l_cell_position)])) {
                True -> {
                jr.ret(jr.get(l_cell_position))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.get_field(jr.get_field(this, "cellPositionFactory"), "NONE"))
        jr.JNull
    })
}

fn c1_m14__getlayerinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell_position] = jargs
    jr.method(fn() {
            let l_index = jr.as_i(jr.call(jr.get_field(this, "positionList"), "indexOf_1", [l_cell_position]))
            case jr.truth(jr.ge(l_index, jr.JInt(0))) {
            True -> {
            jr.ret(jr.call(jr.get_field(this, "layerList"), "get_1", [l_index]))
            Nil
        }
            False -> {
            jr.ret(jr.get_static("AllBinaryLayer", "NULL_ALLBINARY_LAYER"))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "DropCellPositionHistory",
        "org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory",
        "Object",
        [],
        False,
        [#("cellPositionFactory", jr.JNull), #("positionList", jr.JNull), #("layerList", jr.JNull)],
        [#("SINGLETON", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("add_2", ["CellPosition", "AllBinaryLayer"], False, c1_m6__add), 
            jr.Method("addAll_2", ["BasicArrayList", "AllBinaryLayer"], False, c1_m7__addall), 
            jr.Method("remove_1", ["CellPosition"], False, c1_m8__remove), 
            jr.Method("removeAll_1", ["AllBinaryLayer"], False, c1_m9__removeall), 
            jr.Method("clear_0", [], False, c1_m10__clear), 
            jr.Method("isCellPositionWithDrop_1", ["CellPosition"], False, c1_m11__iscellpositionwithdrop), 
            jr.Method("anyCellPositionWithDrop_1", ["BasicArrayList"], False, c1_m12__anycellpositionwithdrop), 
            jr.Method("getCellPositionWithDrop_1", ["BasicArrayList"], False, c1_m13__getcellpositionwithdrop), 
            jr.Method("getLayerInterface_1", ["CellPosition"], False, c1_m14__getlayerinterface), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

