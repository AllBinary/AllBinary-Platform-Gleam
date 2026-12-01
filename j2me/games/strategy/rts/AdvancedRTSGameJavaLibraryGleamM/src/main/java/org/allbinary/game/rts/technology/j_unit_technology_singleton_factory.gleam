// Generated Code Do Not Modify
// package org.allbinary.game.rts.technology
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class UnitTechnologySingletonFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("UnitTechnologySingletonFactory", "instance", jr.new("UnitTechnologySingletonFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("UnitTechnologySingletonFactory", "instance")
}

fn c1_m9__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "setDamage_1", [jr.JInt(0)])
        jr.call(this, "setHealth_1", [jr.JInt(0)])
        jr.call(this, "setReload_1", [jr.JInt(0)])
        jr.call(this, "setRepair_1", [jr.JInt(0)])
        jr.call(this, "setSpeed_1", [jr.JInt(0)])
    jr.JNull
}

fn c1_m10__getdamage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "damage"))
}

fn c1_m11__setdamage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_damage] = jargs
    let l_damage = jr.as_i(l_damage)
        jr.set_field(this, "damage", jr.as_i(l_damage))
    jr.JNull
}

fn c1_m12__gethealth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "health"))
}

fn c1_m13__sethealth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_health] = jargs
    let l_health = jr.as_i(l_health)
        jr.set_field(this, "health", jr.as_i(l_health))
    jr.JNull
}

fn c1_m14__getreload(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "reload"))
}

fn c1_m15__setreload(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_reload] = jargs
    let l_reload = jr.as_i(l_reload)
        jr.set_field(this, "reload", jr.as_i(l_reload))
    jr.JNull
}

fn c1_m16__getrepair(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "repair"))
}

fn c1_m17__setrepair(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_repair] = jargs
    let l_repair = jr.as_i(l_repair)
        jr.set_field(this, "repair", jr.as_i(l_repair))
    jr.JNull
}

fn c1_m18__getspeed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "speed"))
}

fn c1_m19__setspeed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_speed] = jargs
    let l_speed = jr.as_i(l_speed)
        jr.set_field(this, "speed", jr.as_i(l_speed))
    jr.JNull
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "UnitTechnologySingletonFactory",
        "org.allbinary.game.rts.technology.UnitTechnologySingletonFactory",
        "Object",
        [],
        False,
        [#("damage", jr.JInt(0)), #("health", jr.JInt(0)), #("reload", jr.JInt(0)), #("repair", jr.JInt(0)), #("speed", jr.JInt(0))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_0", [], False, c1_m9__init), 
            jr.Method("getDamage_0", [], False, c1_m10__getdamage), 
            jr.Method("setDamage_1", ["int"], False, c1_m11__setdamage), 
            jr.Method("getHealth_0", [], False, c1_m12__gethealth), 
            jr.Method("setHealth_1", ["int"], False, c1_m13__sethealth), 
            jr.Method("getReload_0", [], False, c1_m14__getreload), 
            jr.Method("setReload_1", ["int"], False, c1_m15__setreload), 
            jr.Method("getRepair_0", [], False, c1_m16__getrepair), 
            jr.Method("setRepair_1", ["int"], False, c1_m17__setrepair), 
            jr.Method("getSpeed_0", [], False, c1_m18__getspeed), 
            jr.Method("setSpeed_1", ["int"], False, c1_m19__setspeed), 
            jr.Method("jinit_0", [], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}

