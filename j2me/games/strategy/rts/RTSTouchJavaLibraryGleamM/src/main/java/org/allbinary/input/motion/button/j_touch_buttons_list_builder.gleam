// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class TouchButtonsListBuilder

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "baseTouchInputList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__addlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_list] = jargs
        let l_size = jr.as_i(jr.call(jr.get_field(this, "baseTouchInputList"), "size_0", []))
        let l_base_touch_input = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_base_touch_input, jr.call(jr.get_field(this, "baseTouchInputList"), "get_1", [jr.get(l_index)]))
            jr.call(l_list, "addAllList_1", [jr.call(jr.get(l_base_touch_input), "getList_0", [])])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m3__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_base_touch_input] = jargs
        jr.call(jr.get_field(this, "baseTouchInputList"), "add_1", [l_base_touch_input])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BaseTouchInput", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "TouchButtonsListBuilder",
        "org.allbinary.input.motion.button.TouchButtonsListBuilder",
        "BaseTouchInput",
        [],
        False,
        [#("baseTouchInputList", jr.JNull)],
        [],
        [
            jr.Method("addList_1", ["BasicArrayList"], False, c1_m2__addlist), 
            jr.Method("add_1", ["BaseTouchInput"], False, c1_m3__add), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

