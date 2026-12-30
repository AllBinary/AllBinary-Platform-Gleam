// Generated Code Do Not Modify
// package org.allbinary.game.combat.destroy.event
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class DestroyedEventHandler

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "list", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("DestroyedEventHandler", "CLASS_LOCK_OBJECT", jr.new("SynchObject", []))
    jr.set_static("DestroyedEventHandler", "instance", jr.new("DestroyedEventHandler", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.monitor(jr.get_static("DestroyedEventHandler", "CLASS_LOCK_OBJECT"), fn() {
            jr.ret(jr.get_static("DestroyedEventHandler", "instance"))
            Nil
        })
        jr.JNull
    })
}

fn c1_m6__addlistener(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_collidable_destroyable_damageable_layer] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "list"), "contains_1", [l_collidable_destroyable_damageable_layer]))) {
            True -> {
            jr.call(jr.get_field(this, "list"), "add_1", [l_collidable_destroyable_damageable_layer])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m7__removealllisteners(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.monitor(jr.get_inherited(this, "DestroyedEventHandler", "lockObject"), fn() {
            jr.call(jr.get_field(this, "list"), "clear_0", [])
            jr.call_super("BasicEventHandler", this, "removeAllListeners_0", [])
            Nil
        })
    jr.JNull
}

fn c1_m8__removelistener(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_listener_interface] = jargs
        jr.monitor(jr.get_inherited(this, "DestroyedEventHandler", "lockObject"), fn() {
            jr.call(jr.get_field(this, "list"), "remove_1", [l_event_listener_interface])
            jr.call_super("BasicEventHandler", this, "removeListener_1", [l_event_listener_interface])
            Nil
        })
    jr.JNull
}

fn c1_m9__fireevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object] = jargs
        {
            let l_index = jr.cell(jr.as_i(jr.call(jr.get_field(this, "list"), "size_0", [])))
            jr.for_simple(fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.try_catch(fn() {
                let l_collidable_destroyable_damageable_layer = jr.aget(jr.get_field(jr.get_field(this, "list"), "objectArray"), jr.get(l_index))
                jr.call(l_collidable_destroyable_damageable_layer, "onDestroyed_1", [l_event_object])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "DestroyedEventHandler", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "DestroyedEventHandler", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.call_static("EventStrings", "getInstance_0", []), "FIRE_EVENT"), l_e])
                Nil
            } })], fn() { Nil })
            Nil
        })
            Nil
        }
        jr.call_super("BasicEventHandler", this, "fireEvent_1", [l_event_object])
    jr.JNull
}

fn c1_m10__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object, l_event_listener_interface] = jargs
        let l_destroyed_event_listener_interface = l_event_listener_interface
        jr.call(l_destroyed_event_listener_interface, "onDestroyed_1", [l_event_object])
    jr.JNull
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BasicEventHandler", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "DestroyedEventHandler",
        "org.allbinary.game.combat.destroy.event.DestroyedEventHandler",
        "BasicEventHandler",
        [],
        False,
        [#("list", jr.JNull)],
        [#("CLASS_LOCK_OBJECT", jr.JNull), #("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("addListener_1", ["CollidableDestroyableDamageableLayer"], False, c1_m6__addlistener), 
            jr.Method("removeAllListeners_0", [], False, c1_m7__removealllisteners), 
            jr.Method("removeListener_1", ["EventListenerInterface"], False, c1_m8__removelistener), 
            jr.Method("fireEvent_1", ["AllBinaryEventObject"], False, c1_m9__fireevent), 
            jr.Method("process_2", ["AllBinaryEventObject", "EventListenerInterface"], False, c1_m10__process), 
            jr.Method("jinit_0", [], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

