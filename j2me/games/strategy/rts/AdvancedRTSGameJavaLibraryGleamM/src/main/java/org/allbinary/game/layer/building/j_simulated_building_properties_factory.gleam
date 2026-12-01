// Generated Code Do Not Modify
// package org.allbinary.game.layer.building
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class SimulatedBuildingPropertiesFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("SimulatedBuildingPropertiesFactory", "instanceC", jr.new("SimulatedBuildingPropertiesFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("SimulatedBuildingPropertiesFactory", "instanceC")
}

fn c1_m3__getefficiencyperlevel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_building_layer] = jargs
    jr.as_i(jr.JInt(0))
}

fn c1_m4__getdamagefloaters(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_building_layer] = jargs
        let l_damage_floaters = jr.call_static("DamageFloaters", "getInstance_0", [])
        jr.set_inherited(this, "SimulatedBuildingPropertiesFactory", "damageFloatersPaintableInterface", l_damage_floaters)
    l_damage_floaters
}

fn c1_m5__gethealthbar(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_building_layer] = jargs
    jr.call_static("NullPaintable", "getInstance_0", [])
}

fn c1_m6__gethashtable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(jr.call_static("StdUtil", "getInstance_0", []), "NULL_TABLE")
}

fn c1_m7__gettrackingevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_building_layer] = jargs
    jr.new("TrackingEvent", [jr.call_static("TrackingEventHandler", "getInstance_0", [])])
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BuildingPropertiesFactory", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "SimulatedBuildingPropertiesFactory",
        "org.allbinary.game.layer.building.SimulatedBuildingPropertiesFactory",
        "BuildingPropertiesFactory",
        [],
        False,
        [],
        [#("instanceC", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("getEfficiencyPerLevel_1", ["BuildingLayer"], False, c1_m3__getefficiencyperlevel), 
            jr.Method("getDamageFloaters_1", ["BuildingLayer"], False, c1_m4__getdamagefloaters), 
            jr.Method("getHealthBar_1", ["BuildingLayer"], False, c1_m5__gethealthbar), 
            jr.Method("getHashtable_0", [], False, c1_m6__gethashtable), 
            jr.Method("getTrackingEvent_1", ["BuildingLayer"], False, c1_m7__gettrackingevent), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

