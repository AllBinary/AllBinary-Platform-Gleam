// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class Aggression

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "ram", jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.JInt(0)]))
    jr.set_field(this, "projectile", jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.JInt(0)]))
    jr.set_field(this, "drops", jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.JInt(0)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__getram(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "ram")
}

fn c1_m6__setram(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_ram] = jargs
        jr.set_field(this, "ram", l_ram)
    jr.JNull
}

fn c1_m7__getprojectile(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "projectile")
}

fn c1_m8__setprojectile(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_projectile] = jargs
        jr.set_field(this, "projectile", l_projectile)
    jr.JNull
}

fn c1_m9__getdrops(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "drops")
}

fn c1_m10__setdrops(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_drops] = jargs
        jr.set_field(this, "drops", l_drops)
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_ram, l_projectile, l_drops] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.call(this, "setRam_1", [l_ram])
        jr.call(this, "setProjectile_1", [l_projectile])
        jr.call(this, "setDrops_1", [l_drops])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "Aggression",
        "org.allbinary.game.layer.Aggression",
        "Object",
        [],
        False,
        [#("ram", jr.JNull), #("projectile", jr.JNull), #("drops", jr.JNull)],
        [],
        [
            jr.Method("getRam_0", [], False, c1_m5__getram), 
            jr.Method("setRam_1", ["Integer"], False, c1_m6__setram), 
            jr.Method("getProjectile_0", [], False, c1_m7__getprojectile), 
            jr.Method("setProjectile_1", ["Integer"], False, c1_m8__setprojectile), 
            jr.Method("getDrops_0", [], False, c1_m9__getdrops), 
            jr.Method("setDrops_1", ["Integer"], False, c1_m10__setdrops), 
            jr.Method("jinit_3", ["Integer", "Integer", "Integer"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

