// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class NullRTSLayer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("NullRTSLayer", "NULL_RTS_LAYER", jr.new("NullRTSLayer", []))
    jr.JNull
}

fn c1_m2__getname(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m3__processinput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_manager] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m4__initinputprocessors(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m5__getgamenotificationhud(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m6__getcurrentscrollselectionform(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m7__setcurrentscrollselectionform(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_current_scroll_selection_form] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m8__getbuildingscrollselectionform(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m9__getplayergameinput(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m10__onevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m11__ondestroyed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_destroyed_event] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m12__processtick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_layer_manager] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m13__getcapital(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m14__getrtsforminput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call_static("NullRTSFormInputFactory", "getInstance_0", [])
}

fn c1_m15__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_sound] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m16__getplayerownedrtslayers(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m17__implmentsartificialintelligencecompositeinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("NullPathFindingLayer", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "NullRTSLayer",
        "org.allbinary.game.layer.NullRTSLayer",
        "NullPathFindingLayer",
        ["RTSPlayerLayerInterface"],
        False,
        [],
        [#("NULL_RTS_LAYER", jr.JNull)],
        [
            jr.Method("getName_0", [], False, c1_m2__getname), 
            jr.Method("processInput_1", ["AllBinaryLayerManager"], False, c1_m3__processinput), 
            jr.Method("initInputProcessors_0", [], False, c1_m4__initinputprocessors), 
            jr.Method("getGameNotificationHud_0", [], False, c1_m5__getgamenotificationhud), 
            jr.Method("getCurrentScrollSelectionForm_0", [], False, c1_m6__getcurrentscrollselectionform), 
            jr.Method("setCurrentScrollSelectionForm_1", ["ScrollSelectionForm"], False, c1_m7__setcurrentscrollselectionform), 
            jr.Method("getBuildingScrollSelectionForm_0", [], False, c1_m8__getbuildingscrollselectionform), 
            jr.Method("getPlayerGameInput_0", [], False, c1_m9__getplayergameinput), 
            jr.Method("onEvent_1", ["AllBinaryEventObject"], False, c1_m10__onevent), 
            jr.Method("onDestroyed_1", ["DestroyedEvent"], False, c1_m11__ondestroyed), 
            jr.Method("processTick_1", ["AllBinaryLayerManager"], False, c1_m12__processtick), 
            jr.Method("getCapital_0", [], False, c1_m13__getcapital), 
            jr.Method("getRTSFormInput_0", [], False, c1_m14__getrtsforminput), 
            jr.Method("add_1", ["Sound"], False, c1_m15__add), 
            jr.Method("getPlayerOwnedRTSLayers_0", [], False, c1_m16__getplayerownedrtslayers), 
            jr.Method("implmentsArtificialIntelligenceCompositeInterface_0", [], False, c1_m17__implmentsartificialintelligencecompositeinterface), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

