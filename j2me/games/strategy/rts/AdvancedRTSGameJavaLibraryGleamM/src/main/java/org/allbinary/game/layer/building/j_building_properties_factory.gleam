// Generated Code Do Not Modify
// package org.allbinary.game.layer.building
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BuildingPropertiesFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "damageFloatersPaintableInterface", jr.call_static("NullPaintable", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("BuildingPropertiesFactory", "instance", jr.new("BuildingPropertiesFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("BuildingPropertiesFactory", "instance")
}

fn c1_m3__getefficiencyperlevel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_building_layer] = jargs
    jr.as_i(jr.add(jr.div(jr.JInt(10000), jr.call(l_building_layer, "getMaxLevel_0", [])), jr.rem(jr.JInt(10000), jr.call(l_building_layer, "getMaxLevel_0", []))))
}

fn c1_m5__getdamagefloaters(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_building_layer] = jargs
        let l_damage_floaters = jr.cell(jr.call_static("DamageFloaters", "getInstance_0", []))
        case jr.truth(jr.call(jr.call_static("Features", "getInstance_0", []), "isFeature_1", [jr.get_field(jr.call_static("GameFeatureFactory", "getInstance_0", []), "DAMAGE_FLOATERS")])) {
            True -> {
            jr.set(l_damage_floaters, jr.new("PtsDamageFloaters", [l_building_layer]))
            jr.set_field(this, "damageFloatersPaintableInterface", jr.get(l_damage_floaters))
            Nil
        }
            False -> {
            jr.set(l_damage_floaters, jr.new("DamageFloaters", []))
            Nil
        }
        }
    jr.get(l_damage_floaters)
}

fn c1_m6__gethealthbar(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_building_layer] = jargs
        let l_health_bar = jr.cell(jr.call_static("NullPaintable", "getInstance_0", []))
        case jr.truth(jr.call(jr.call_static("Features", "getInstance_0", []), "isFeature_1", [jr.get_field(jr.call_static("GameFeatureFactory", "getInstance_0", []), "HEALTH_BARS")])) {
            True -> {
            jr.set(l_health_bar, jr.new("HealthBar", [l_building_layer, jr.call(l_building_layer, "getHealthInterface_0", []), jr.new("HealthBarTwodAnimation", [l_building_layer, jr.get_field(jr.call_static("BasicHudFactory", "getInstance_0", []), "BOTTOMLEFT")]), jr.JInt(-1)]))
            Nil
        }
            False -> Nil
        }
    jr.get(l_health_bar)
}

fn c1_m7__gethashtable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", [])
}

fn c1_m8__gettrackingevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_building_layer] = jargs
    jr.new("TrackingEvent", [l_building_layer])
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BuildingPropertiesFactory",
        "org.allbinary.game.layer.building.BuildingPropertiesFactory",
        "Object",
        [],
        False,
        [#("damageFloatersPaintableInterface", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("getEfficiencyPerLevel_1", ["BuildingLayer"], False, c1_m3__getefficiencyperlevel), 
            jr.Method("getDamageFloaters_1", ["BuildingLayer"], False, c1_m5__getdamagefloaters), 
            jr.Method("getHealthBar_1", ["BuildingLayer"], False, c1_m6__gethealthbar), 
            jr.Method("getHashtable_0", [], False, c1_m7__gethashtable), 
            jr.Method("getTrackingEvent_1", ["BuildingLayer"], False, c1_m8__gettrackingevent), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

