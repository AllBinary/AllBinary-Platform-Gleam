// Generated Code Do Not Modify
// package org.allbinary.game.rts.technology
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class HealthTechnology

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__iscompleted(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(False)
}

fn c1_m5__getpercentcomplete(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_m6__getlevel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "level"))
}

fn c1_m7__getmaxlevel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "maxLevel"))
}

fn c1_m8__getcost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_m9__downgrade(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m10__getdowngradecost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_m11__isdowngradeable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(False)
}

fn c1_m12__getupgradecost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.mul(jr.mul(jr.call(this, "getLevel_0", []), jr.call(this, "getLevel_0", [])), jr.JInt(1000)))
}

fn c1_m13__isupgradeable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.lt(jr.call(this, "getLevel_0", []), jr.call(this, "getMaxLevel_0", []))) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(False))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m14__upgrade(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.incr(fn() { jr.get_field(this, "level") }, fn(jv) { jr.set_field(this, "level", jv) }, 1, True)
        let l_unit_technology_singleton_factory = jr.call_static("UnitTechnologySingletonFactory", "getInstance_0", [])
        jr.call(l_unit_technology_singleton_factory, "setHealth_1", [jr.add(jr.call(l_unit_technology_singleton_factory, "getHealth_0", []), jr.mul(jr.call(this, "getLevel_0", []), jr.JInt(100)))])
    jr.JNull
}

fn c1_m15__isselfupgradeable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(False)
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_max_level] = jargs
    let l_max_level = jr.as_i(l_max_level)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "maxLevel", jr.as_i(l_max_level))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "HealthTechnology",
        "org.allbinary.game.rts.technology.HealthTechnology",
        "Object",
        ["RTSInterface"],
        False,
        [#("level", jr.JInt(0)), #("maxLevel", jr.JInt(0))],
        [],
        [
            jr.Method("isCompleted_0", [], False, c1_m4__iscompleted), 
            jr.Method("getPercentComplete_0", [], False, c1_m5__getpercentcomplete), 
            jr.Method("getLevel_0", [], False, c1_m6__getlevel), 
            jr.Method("getMaxLevel_0", [], False, c1_m7__getmaxlevel), 
            jr.Method("getCost_0", [], False, c1_m8__getcost), 
            jr.Method("downgrade_0", [], False, c1_m9__downgrade), 
            jr.Method("getDowngradeCost_0", [], False, c1_m10__getdowngradecost), 
            jr.Method("isDowngradeable_0", [], False, c1_m11__isdowngradeable), 
            jr.Method("getUpgradeCost_0", [], False, c1_m12__getupgradecost), 
            jr.Method("isUpgradeable_0", [], False, c1_m13__isupgradeable), 
            jr.Method("upgrade_0", [], False, c1_m14__upgrade), 
            jr.Method("isSelfUpgradeable_0", [], False, c1_m15__isselfupgradeable), 
            jr.Method("jinit_1", ["int"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

