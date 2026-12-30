// Generated Code Do Not Modify
// package org.allbinary.game.input.event
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class DownKeyEventHandlerBase

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "list", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__addlistener(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player_game_input] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "list"), "contains_1", [l_player_game_input]))) {
            True -> {
            jr.call(jr.get_field(this, "list"), "add_1", [l_player_game_input])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m4__removealllisteners(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "list"), "clear_0", [])
        jr.call_super("BasicEventHandler", this, "removeAllListeners_0", [])
    jr.JNull
}

fn c1_m5__removelistenersinglethreaded(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_listener_interface] = jargs
        jr.call(jr.get_field(this, "list"), "remove_1", [l_event_listener_interface])
        jr.call_super("BasicEventHandler", this, "removeListenerSingleThreaded_1", [l_event_listener_interface])
    jr.JNull
}

fn c1_m6__removelistener(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_listener_interface] = jargs
        jr.monitor(jr.get_inherited(this, "DownKeyEventHandlerBase", "lockObject"), fn() {
            jr.call(jr.get_field(this, "list"), "remove_1", [l_event_listener_interface])
            jr.call_super("BasicEventHandler", this, "removeListener_1", [l_event_listener_interface])
            Nil
        })
    jr.JNull
}

fn c1_m7__fireeventi(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object] = jargs
        {
            let l_index = jr.cell(jr.as_i(jr.call(jr.get_field(this, "list"), "size_0", [])))
            jr.for_simple(fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.try_catch(fn() {
                let l_player_game_input = jr.aget(jr.get_field(jr.get_field(this, "list"), "objectArray"), jr.get(l_index))
                jr.call(l_player_game_input, "onDownKey_1", [l_event_object])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "DownKeyEventHandlerBase", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "DownKeyEventHandlerBase", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.call_static("EventStrings", "getInstance_0", []), "FIRE_EVENT"), l_e])
                Nil
            } })], fn() { Nil })
            Nil
        })
            Nil
        }
        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
        let l_event_listener_interface = jr.cell(jr.JNull)
        jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(jr.get_inherited(this, "DownKeyEventHandlerBase", "eventListenerInterfaceList"), "size_0", [])) }, fn() {
            jr.try_catch(fn() {
                jr.set(l_event_listener_interface, jr.call(jr.get_inherited(this, "DownKeyEventHandlerBase", "eventListenerInterfaceList"), "get_1", [jr.get(l_index)]))
                jr.call(this, "processI_2", [l_event_object, jr.get(l_event_listener_interface)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "DownKeyEventHandlerBase", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "DownKeyEventHandlerBase", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.call_static("EventStrings", "getInstance_0", []), "FIRE_EVENT"), l_e])
                Nil
            } })], fn() { Nil })
            jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
            Nil
        })
    jr.JNull
}

fn c1_m8__fireeventforgamekeyevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object] = jargs
        let l_size = jr.as_i(jr.call(jr.get_field(this, "list"), "size_0", []))
        {
            let l_index = jr.cell(jr.as_i(l_size))
            jr.for_simple(fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.try_catch(fn() {
                let l_player_game_input = jr.aget(jr.get_field(jr.get_field(this, "list"), "objectArray"), jr.get(l_index))
                jr.call(l_player_game_input, "onDownKeyEvent_1", [l_event_object])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "DownKeyEventHandlerBase", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "DownKeyEventHandlerBase", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.call_static("EventStrings", "getInstance_0", []), "FIRE_EVENT"), l_e])
                Nil
            } })], fn() { Nil })
            Nil
        })
            Nil
        }
        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
        let l_event_listener_interface = jr.cell(jr.JNull)
        jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(jr.get_inherited(this, "DownKeyEventHandlerBase", "eventListenerInterfaceList"), "size_0", [])) }, fn() {
            jr.try_catch(fn() {
                jr.set(l_event_listener_interface, jr.call(jr.get_inherited(this, "DownKeyEventHandlerBase", "eventListenerInterfaceList"), "get_1", [jr.get(l_index)]))
                jr.call(this, "processEvent_2", [l_event_object, jr.get(l_event_listener_interface)])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "DownKeyEventHandlerBase", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "DownKeyEventHandlerBase", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.call_static("EventStrings", "getInstance_0", []), "FIRE_EVENT"), l_e])
                Nil
            } })], fn() { Nil })
            jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
            Nil
        })
    jr.JNull
}

fn c1_m9__processi(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object, l_event_listener_interface] = jargs
        let l_down_key_event_listener_interface = l_event_listener_interface
        jr.call(l_down_key_event_listener_interface, "onDownKey_1", [l_event_object])
    jr.JNull
}

fn c1_m10__processevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object, l_event_listener_interface] = jargs
        let l_down_key_event_listener_interface = l_event_listener_interface
        jr.call(l_down_key_event_listener_interface, "onDownKeyEvent_1", [l_event_object])
    jr.JNull
}

fn c1_m13__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call_super("BasicEventHandler", this, "toString_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_static("DownKeyEventHandlerBase", "TOTAL_LISTENERS")])
        jr.call(l_string_buffer, "appendint_1", [jr.call(jr.get_field(this, "list"), "size_0", [])])
        let l_event_listener_interface = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.call(jr.get_field(this, "list"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.try_catch(fn() {
                jr.set(l_event_listener_interface, jr.call(jr.get_field(this, "list"), "get_1", [jr.get(l_index)]))
                jr.call(l_string_buffer, "append_1", [jr.get_static("DownKeyEventHandlerBase", "LISTENER_LABEL")])
                jr.call(l_string_buffer, "append_1", [jr.call(jr.get(l_event_listener_interface), "toString_0", [])])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "DownKeyEventHandlerBase", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "DownKeyEventHandlerBase", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "DownKeyEventHandlerBase", "commonStrings"), "TOSTRING"), l_e])
                Nil
            } })], fn() { Nil })
            Nil
        })
            Nil
        }
    jr.call(l_string_buffer, "toString_0", [])
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BasicEventHandler", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "DownKeyEventHandlerBase",
        "org.allbinary.game.input.event.DownKeyEventHandlerBase",
        "BasicEventHandler",
        [],
        False,
        [#("list", jr.JNull)],
        [#("TOTAL_LISTENERS", jr.JStr(" Total PlayerGameInput Listeners: ")), #("LISTENER_LABEL", jr.JStr(" PlayerGameInput Listener: "))],
        [
            jr.Method("addListener_1", ["PlayerGameInput"], False, c1_m3__addlistener), 
            jr.Method("removeAllListeners_0", [], False, c1_m4__removealllisteners), 
            jr.Method("removeListenerSingleThreaded_1", ["EventListenerInterface"], False, c1_m5__removelistenersinglethreaded), 
            jr.Method("removeListener_1", ["EventListenerInterface"], False, c1_m6__removelistener), 
            jr.Method("fireEventI_1", ["Integer"], False, c1_m7__fireeventi), 
            jr.Method("fireEventForGameKeyEvent_1", ["GameKeyEvent"], False, c1_m8__fireeventforgamekeyevent), 
            jr.Method("processI_2", ["Integer", "EventListenerInterface"], False, c1_m9__processi), 
            jr.Method("processEvent_2", ["GameKeyEvent", "EventListenerInterface"], False, c1_m10__processevent), 
            jr.Method("toString_0", [], False, c1_m13__tostring), 
            jr.Method("jinit_0", [], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

