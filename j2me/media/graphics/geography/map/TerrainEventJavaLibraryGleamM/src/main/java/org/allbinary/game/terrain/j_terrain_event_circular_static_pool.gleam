// Generated Code Do Not Modify
// package org.allbinary.game.terrain
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class TerrainEventCircularStaticPool

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "lockObject", jr.new("Object", []))
    jr.set_field(this, "EVENT_POOL", jr.new("AllBinaryEventCircularPool", [jr.JInt(20)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("TerrainEventCircularStaticPool", "instance", jr.new("TerrainEventCircularStaticPool", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("TerrainEventCircularStaticPool", "instance")
}

fn c1_m5__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "EVENT_POOL"), "initAllBinaryEventCircularPool_1", [jr.new("TerrainEventFactory", [])])
    jr.JNull
}

fn c1_m6__getnext(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_basic_terrain_info] = jargs
    jr.method(fn() {
            {
            let l_tracking_event = jr.call(jr.get_field(this, "EVENT_POOL"), "getNextInstance_0", [])
            jr.call(l_tracking_event, "setBasicTerrainInfoForCircularStaticPool_1", [l_basic_terrain_info])
            jr.ret(l_tracking_event)
            Nil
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
        "TerrainEventCircularStaticPool",
        "org.allbinary.game.terrain.TerrainEventCircularStaticPool",
        "Object",
        [],
        False,
        [#("lockObject", jr.JNull), #("EVENT_POOL", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("init_0", [], False, c1_m5__init), 
            jr.Method("getNext_1", ["BasicTerrainInfo"], False, c1_m6__getnext), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

