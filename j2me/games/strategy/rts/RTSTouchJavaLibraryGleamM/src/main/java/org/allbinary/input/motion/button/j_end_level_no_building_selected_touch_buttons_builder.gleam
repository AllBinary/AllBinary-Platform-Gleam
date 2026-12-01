// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class EndLevelNoBuildingSelectedTouchButtonsBuilder

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__getlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.try_catch(fn() {
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "EndLevelNoBuildingSelectedTouchButtonsBuilder", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "EndLevelNoBuildingSelectedTouchButtonsBuilder", "commonStrings"), "CONSTRUCTOR")])
            let l_list = jr.new("BasicArrayListD", [])
            jr.call(l_list, "addAllList_1", [jr.call(jr.new("BasicTouchButtonsBuilder", []), "getList_0", [])])
            jr.call(l_list, "addAllList_1", [jr.call(jr.new("BuildingScrollTouchButtonsBuilder", []), "getList_0", [])])
            jr.call_inherited(this, "EndLevelNoBuildingSelectedTouchButtonsBuilder", "addList_1", [l_list])
            jr.ret(l_list)
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "EndLevelNoBuildingSelectedTouchButtonsBuilder", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "EndLevelNoBuildingSelectedTouchButtonsBuilder", "commonStrings"), "CONSTRUCTOR"), l_e])
            jr.ret(jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getImmutableInstance_0", []))
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("TouchButtonsListBuilder", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "EndLevelNoBuildingSelectedTouchButtonsBuilder",
        "org.allbinary.input.motion.button.EndLevelNoBuildingSelectedTouchButtonsBuilder",
        "TouchButtonsListBuilder",
        [],
        False,
        [#("logUtil", jr.JNull)],
        [],
        [
            jr.Method("getList_0", [], False, c1_m2__getlist), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

