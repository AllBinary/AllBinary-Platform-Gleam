// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.event
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeographicMapCellPositionEventHandler

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "list", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GeographicMapCellPositionEventHandler", "instance", jr.new("GeographicMapCellPositionEventHandler", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GeographicMapCellPositionEventHandler", "instance")
}

fn c1_m5__addlistener(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_mini_map_layer] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "list"), "contains_1", [l_mini_map_layer]))) {
            True -> {
            jr.call(jr.get_field(this, "list"), "add_1", [l_mini_map_layer])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m6__removealllisteners(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "list"), "clear_0", [])
        jr.call_super("BasicEventHandler", this, "removeAllListeners_0", [])
    jr.JNull
}

fn c1_m7__removelistener(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_listener_interface] = jargs
        jr.call(jr.get_field(this, "list"), "remove_1", [l_event_listener_interface])
        jr.call_super("BasicEventHandler", this, "removeListener_1", [l_event_listener_interface])
    jr.JNull
}

fn c1_m8__fireevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object] = jargs
        {
            let l_index = jr.cell(jr.as_i(jr.call(jr.get_field(this, "list"), "size_0", [])))
            jr.for_simple(fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.try_catch(fn() {
                let l_mini_map_layer = jr.call(jr.get_field(this, "list"), "get_1", [jr.get(l_index)])
                jr.call(l_mini_map_layer, "onGeographicMapCellPositionEvent_1", [l_event_object])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "GeographicMapCellPositionEventHandler", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GeographicMapCellPositionEventHandler", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.call_static("EventStrings", "getInstance_0", []), "FIRE_EVENT"), l_e])
                Nil
            } })], fn() { Nil })
            Nil
        })
            Nil
        }
        jr.call_super("BasicEventHandler", this, "fireEvent_1", [l_event_object])
    jr.JNull
}

fn c1_m9__fireremoveevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object] = jargs
        {
            let l_list = jr.get_inherited(this, "GeographicMapCellPositionEventHandler", "eventListenerInterfaceList")
            {
                let l_index = jr.cell(jr.as_i(jr.call(jr.get_field(this, "list"), "size_0", [])))
                jr.for_simple(fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
                jr.try_catch(fn() {
                    let l_mini_map_layer = jr.call(jr.get_field(this, "list"), "get_1", [jr.get(l_index)])
                    jr.call(l_mini_map_layer, "onRemoveGeographicMapCellPositionEvent_1", [l_event_object])
                    Nil
                }, [#(["Exception"], fn(l_e) { {
                    jr.call(jr.get_inherited(this, "GeographicMapCellPositionEventHandler", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GeographicMapCellPositionEventHandler", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.call_static("EventStrings", "getInstance_0", []), "FIRE_EVENT"), l_e])
                    Nil
                } })], fn() { Nil })
                Nil
            })
                Nil
            }
            let l_event_listener_interface = jr.cell(jr.JNull)
            let l_geographic_map_cell_position_event_listener_interface = jr.cell(jr.JNull)
            let l_size = jr.as_i(jr.call(l_list, "size_0", []))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.try_catch(fn() {
                    jr.set(l_event_listener_interface, jr.call(l_list, "get_1", [jr.get(l_index)]))
                    jr.set(l_geographic_map_cell_position_event_listener_interface, jr.get(l_event_listener_interface))
                    jr.call(jr.get(l_geographic_map_cell_position_event_listener_interface), "onRemoveGeographicMapCellPositionEvent_1", [l_event_object])
                    Nil
                }, [#(["Exception"], fn(l_e) { {
                    jr.call(jr.get_inherited(this, "GeographicMapCellPositionEventHandler", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GeographicMapCellPositionEventHandler", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.call_static("EventStrings", "getInstance_0", []), "FIRE_EVENT"), l_e])
                    Nil
                } })], fn() { Nil })
                Nil
            })
                Nil
            }
            Nil
        }
    jr.JNull
}

fn c1_m10__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event_object, l_event_listener_interface] = jargs
        let l_geographic_map_cell_position_event_listener_interface = l_event_listener_interface
        jr.call(l_geographic_map_cell_position_event_listener_interface, "onGeographicMapCellPositionEvent_1", [l_event_object])
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BasicEventHandler", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeographicMapCellPositionEventHandler",
        "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventHandler",
        "BasicEventHandler",
        [],
        False,
        [#("list", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("addListener_1", ["MiniMapLayer"], False, c1_m5__addlistener), 
            jr.Method("removeAllListeners_0", [], False, c1_m6__removealllisteners), 
            jr.Method("removeListener_1", ["EventListenerInterface"], False, c1_m7__removelistener), 
            jr.Method("fireEvent_1", ["AllBinaryEventObject"], False, c1_m8__fireevent), 
            jr.Method("fireRemoveEvent_1", ["AllBinaryEventObject"], False, c1_m9__fireremoveevent), 
            jr.Method("process_2", ["AllBinaryEventObject", "EventListenerInterface"], False, c1_m10__process), 
            jr.Method("jinit_0", [], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

