// Generated Code Do Not Modify
// package org.allbinary.media.audio
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BasicPlayer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "lockObject", jr.new("Object", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "listenersList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m8__getcontenttype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")
}

fn c1_m9__getcontrol(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_control_type] = jargs
    jr.new("NullControl", [])
}

fn c1_m10__getcontrols(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.new_array("L", 1, [jr.JInt(0)])
}

fn c1_m11__close(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m12__addplayerlistener(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player_listener] = jargs
        jr.monitor(jr.get_field(this, "lockObject"), fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "listenersList"), "contains_1", [l_player_listener]))) {
                True -> {
                jr.call(jr.get_field(this, "listenersList"), "add_1", [l_player_listener])
                Nil
            }
                False -> Nil
            }
            Nil
        })
    jr.JNull
}

fn c1_m13__removeplayerlistener(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player_listener] = jargs
        jr.call(jr.get_field(this, "listenersList"), "remove_1", [l_player_listener])
    jr.JNull
}

fn c1_m14__getstate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "stateP"))
}

fn c1_m15__setstate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state] = jargs
    let l_state = jr.as_i(l_state)
        jr.monitor(jr.get_field(this, "lockObject"), fn() {
            jr.set_field(this, "stateP", jr.as_i(l_state))
            Nil
        })
    jr.JNull
}

fn c1_m16__getduration(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_j(jr.JLong(0))
}

fn c1_m17__getmediatime(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_j(jr.JLong(0))
}

fn c1_m18__deallocate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m19__prefetch(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m20__realize(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m21__setloopcount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_count] = jargs
    let l_count = jr.as_i(l_count)
        jr.monitor(jr.get_field(this, "lockObject"), fn() {
            jr.set_field(this, "loopCountP", jr.as_i(l_count))
            Nil
        })
    jr.JNull
}

fn c1_m22__getloopcount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "loopCountP"))
}

fn c1_m23__setmediatime(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_now] = jargs
    let l_now = jr.as_j(l_now)
    jr.method(fn() {
            jr.monitor(jr.get_field(this, "lockObject"), fn() {
            jr.ret(jr.as_j(jr.JLong(0)))
            Nil
        })
        jr.JNull
    })
}

fn c1_m24__start(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.monitor(jr.get_field(this, "lockObject"), fn() {
            jr.call(this, "setState_1", [jr.get_static("Player", "STARTED")])
            Nil
        })
    jr.JNull
}

fn c1_m25__stop(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.monitor(jr.get_field(this, "lockObject"), fn() {
            jr.call(this, "setState_1", [jr.get_static("Player", "PREFETCHED")])
            Nil
        })
    jr.JNull
}

fn c1_m26__setvolume(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_left_volume, l_right_volume] = jargs
    let l_left_volume = jr.as_i(l_left_volume)
    let l_right_volume = jr.as_i(l_right_volume)
    jr.JNull
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.call(this, "setLoopCount_1", [jr.JInt(0)])
        jr.call(this, "setState_1", [jr.get_static("Player", "UNREALIZED")])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BasicPlayer",
        "org.allbinary.media.audio.BasicPlayer",
        "Object",
        ["Player", "Controllable2"],
        False,
        [#("lockObject", jr.JNull), #("commonStrings", jr.JNull), #("listenersList", jr.JNull), #("stateP", jr.JInt(0)), #("loopCountP", jr.JInt(0))],
        [#("CONTROL_TYPE", jr.JStr("ToneControl"))],
        [
            jr.Method("getContentType_0", [], False, c1_m8__getcontenttype), 
            jr.Method("getControl_1", ["String"], False, c1_m9__getcontrol), 
            jr.Method("getControls_0", [], False, c1_m10__getcontrols), 
            jr.Method("close_0", [], False, c1_m11__close), 
            jr.Method("addPlayerListener_1", ["PlayerListener"], False, c1_m12__addplayerlistener), 
            jr.Method("removePlayerListener_1", ["PlayerListener"], False, c1_m13__removeplayerlistener), 
            jr.Method("getState_0", [], False, c1_m14__getstate), 
            jr.Method("setState_1", ["int"], False, c1_m15__setstate), 
            jr.Method("getDuration_0", [], False, c1_m16__getduration), 
            jr.Method("getMediaTime_0", [], False, c1_m17__getmediatime), 
            jr.Method("deallocate_0", [], False, c1_m18__deallocate), 
            jr.Method("prefetch_0", [], False, c1_m19__prefetch), 
            jr.Method("realize_0", [], False, c1_m20__realize), 
            jr.Method("setLoopCount_1", ["int"], False, c1_m21__setloopcount), 
            jr.Method("getLoopCount_0", [], False, c1_m22__getloopcount), 
            jr.Method("setMediaTime_1", ["long"], False, c1_m23__setmediatime), 
            jr.Method("start_0", [], False, c1_m24__start), 
            jr.Method("stop_0", [], False, c1_m25__stop), 
            jr.Method("setVolume_2", ["int", "int"], False, c1_m26__setvolume), 
            jr.Method("jinit_0", [], False, c1_jinit7)],
        c1_jfields,
        c1_jclinit,
    )
}

