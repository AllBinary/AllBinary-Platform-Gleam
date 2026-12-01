// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RTSLayerUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "groupCommonFactory", jr.call_static("GroupCommonFactory", "getInstance_0", []))
    jr.set_field(this, "MAX_RELOAD_TIME", jr.as_j(jr.div(jr.to_j(jr.get_static("Integer", "MAX_VALUE")), jr.JLong(100000))))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("RTSLayerUtil", "instance", jr.new("RTSLayerUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("RTSLayerUtil", "instance")
}

fn c1_m5__createweaponproperties(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_weapon_properties, l_current_level, l_last_level] = jargs
    let l_current_level = jr.as_i(l_current_level)
    let l_last_level = jr.as_i(l_last_level)
        let l_reload_time = jr.cell(jr.as_j(jr.call(l_weapon_properties, "getReloadTime_0", [])))
        case jr.truth(jr.gt(l_last_level, l_current_level)) {
            True -> {
            jr.set(l_reload_time, jr.as_j(jr.add(jr.get(l_reload_time), jr.JLong(50))))
            Nil
        }
            False -> case jr.truth(jr.lt(l_last_level, l_current_level)) {
            True -> {
            jr.set(l_reload_time, jr.as_j(jr.sub(jr.get(l_reload_time), jr.JLong(50))))
            Nil
        }
            False -> Nil
        }
        }
        let l_new_weapon_properties = jr.new("WeaponProperties", [jr.get(l_reload_time), jr.call(l_weapon_properties, "getTargetingTime_0", []), jr.call(jr.call(l_weapon_properties, "getSpeed_0", []), "getUnscaled_0", []), jr.mul(jr.div(jr.call(l_weapon_properties, "getDamage_0", []), l_last_level), l_current_level), jr.call(l_weapon_properties, "getDissipation_0", [])])
    l_new_weapon_properties
}

fn c1_m6__downgrade(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        jr.call(l_rts_layer, "setLevel_1", [jr.sub(jr.call(l_rts_layer, "getLevel_0", []), jr.JInt(1))])
        let l_part_interface_array = jr.call(l_rts_layer, "getPartInterfaceArray_0", [])
        let l_size = jr.as_i(jr.alen(l_part_interface_array))
        let l_part_interface = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(l_size))
            jr.for_loop("", fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.set(l_part_interface, jr.aget(l_part_interface_array, jr.get(l_index)))
            jr.call(jr.get(l_part_interface), "setWeaponProperties_1", [jr.call(this, "createWeaponProperties_3", [jr.call(jr.get(l_part_interface), "getWeaponProperties_0", []), jr.call(l_rts_layer, "getLevel_0", []), jr.add(jr.call(l_rts_layer, "getLevel_0", []), jr.JInt(1))])])
            Nil
        })
            Nil
        }
        jr.call(l_rts_layer, "select_0", [])
    jr.JNull
}

fn c1_m7__upgrade(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        jr.call(l_rts_layer, "setLevel_1", [jr.add(jr.call(l_rts_layer, "getLevel_0", []), jr.JInt(1))])
        let l_part_interface_array = jr.call(l_rts_layer, "getPartInterfaceArray_0", [])
        let l_size = jr.as_i(jr.alen(l_part_interface_array))
        let l_part_interface = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(l_size))
            jr.for_loop("", fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.set(l_part_interface, jr.aget(l_part_interface_array, jr.get(l_index)))
            jr.call(jr.get(l_part_interface), "setWeaponProperties_1", [jr.call(this, "createWeaponProperties_3", [jr.call(jr.get(l_part_interface), "getWeaponProperties_0", []), jr.call(l_rts_layer, "getLevel_0", []), jr.sub(jr.call(l_rts_layer, "getLevel_0", []), jr.JInt(1))])])
            Nil
        })
            Nil
        }
        jr.call(l_rts_layer, "select_0", [])
    jr.JNull
}

fn c1_m9__getcostexponential(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cost] = jargs
    let l_cost = jr.as_j(l_cost)
    jr.as_j(jr.div(jr.mul(jr.mul(l_cost, l_cost), l_cost), jr.mul(l_cost, jr.JLong(1000))))
}

fn c1_m10__getweaponpropertiescost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_weapon_properties] = jargs
        let l_cost = jr.cell(jr.as_j(jr.add(jr.add(jr.call(l_weapon_properties, "getDamage_0", []), jr.call(l_weapon_properties, "getRange_0", [])), jr.shr(jr.div(jr.get_field(this, "MAX_RELOAD_TIME"), jr.call(l_weapon_properties, "getReloadTime_0", [])), jr.JInt(1)))))
        jr.set(l_cost, jr.as_j(jr.call(this, "getCostExponential_1", [jr.get(l_cost)])))
    jr.as_i(jr.to_i(jr.get(l_cost)))
}

fn c1_m11__getcost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        let l_total = jr.cell(jr.as_i(jr.JInt(0)))
        let l_part_interface_array = jr.call(l_rts_layer, "getPartInterfaceArray_0", [])
        let l_size = jr.as_i(jr.alen(l_part_interface_array))
        let l_part_interface = jr.cell(jr.JNull)
        let l_weapon_properties = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.sub(l_size, jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            jr.set(l_part_interface, jr.aget(l_part_interface_array, jr.get(l_index)))
            jr.set(l_weapon_properties, jr.call(jr.get(l_part_interface), "getWeaponProperties_0", []))
            jr.compound(fn() { jr.get(l_total) }, fn(jv) { jr.add(jv, jr.call(this, "getWeaponPropertiesCost_1", [jr.get(l_weapon_properties)])) }, fn(jv) { jr.set(l_total, jv) })
            Nil
        })
            Nil
        }
    jr.as_i(jr.get(l_total))
}

fn c1_m12__getdowngradecost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        let l_part_interface_array = jr.call(l_rts_layer, "getPartInterfaceArray_0", [])
        let l_size = jr.as_i(jr.alen(l_part_interface_array))
        let l_downgrade_cost = jr.cell(jr.as_i(jr.JInt(0)))
        let l_part_interface = jr.cell(jr.JNull)
        let l_weapon_properties = jr.cell(jr.JNull)
        let l_downgrade_weapon_cost = jr.cell(jr.as_i(jr.JInt(0)))
        let l_current_weapon_cost = jr.cell(jr.as_i(jr.JInt(0)))
        {
            let l_index = jr.cell(jr.as_i(jr.sub(l_size, jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            jr.set(l_part_interface, jr.aget(l_part_interface_array, jr.get(l_index)))
            jr.set(l_weapon_properties, jr.call(jr.get(l_part_interface), "getWeaponProperties_0", []))
            jr.set(l_downgrade_weapon_cost, jr.as_i(jr.call(this, "getWeaponPropertiesCost_1", [jr.call(this, "createWeaponProperties_3", [jr.get(l_weapon_properties), jr.sub(jr.call(l_rts_layer, "getLevel_0", []), jr.JInt(1)), jr.call(l_rts_layer, "getLevel_0", [])])])))
            jr.set(l_current_weapon_cost, jr.as_i(jr.call(this, "getWeaponPropertiesCost_1", [jr.get(l_weapon_properties)])))
            jr.compound(fn() { jr.get(l_downgrade_cost) }, fn(jv) { jr.add(jv, jr.sub(jr.get(l_current_weapon_cost), jr.get(l_downgrade_weapon_cost))) }, fn(jv) { jr.set(l_downgrade_cost, jv) })
            Nil
        })
            Nil
        }
        jr.set(l_downgrade_cost, jr.as_i(jr.div(jr.mul(jr.get(l_downgrade_cost), jr.JInt(9)), jr.JInt(10))))
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("Total Cost: ")]), "appendint_1", [jr.get(l_downgrade_cost)]), "toString_0", []), this, jr.JStr("getDowngradeCost")])
    jr.as_i(jr.get(l_downgrade_cost))
}

fn c1_m13__getupgradecost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        let l_upgrade_cost = jr.cell(jr.as_i(jr.JInt(0)))
        let l_part_interface_array = jr.call(l_rts_layer, "getPartInterfaceArray_0", [])
        let l_size = jr.as_i(jr.alen(l_part_interface_array))
        let l_part_interface = jr.cell(jr.JNull)
        let l_weapon_properties = jr.cell(jr.JNull)
        let l_upgraded_weapon_cost = jr.cell(jr.as_i(jr.JInt(0)))
        let l_current_weapon_cost = jr.cell(jr.as_i(jr.JInt(0)))
        {
            let l_index = jr.cell(jr.as_i(jr.sub(l_size, jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            jr.set(l_part_interface, jr.aget(l_part_interface_array, jr.get(l_index)))
            jr.set(l_weapon_properties, jr.call(jr.get(l_part_interface), "getWeaponProperties_0", []))
            jr.set(l_upgraded_weapon_cost, jr.as_i(jr.call(this, "getWeaponPropertiesCost_1", [jr.call(this, "createWeaponProperties_3", [jr.get(l_weapon_properties), jr.add(jr.call(l_rts_layer, "getLevel_0", []), jr.JInt(1)), jr.call(l_rts_layer, "getLevel_0", [])])])))
            jr.set(l_current_weapon_cost, jr.as_i(jr.call(this, "getWeaponPropertiesCost_1", [jr.get(l_weapon_properties)])))
            jr.compound(fn() { jr.get(l_upgrade_cost) }, fn(jv) { jr.add(jv, jr.sub(jr.get(l_upgraded_weapon_cost), jr.get(l_current_weapon_cost))) }, fn(jv) { jr.set(l_upgrade_cost, jv) })
            Nil
        })
            Nil
        }
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("Total Cost: ")]), "appendint_1", [jr.get(l_upgrade_cost)]), "toString_0", []), this, jr.JStr("getUpgradeCost")])
    jr.as_i(jr.get(l_upgrade_cost))
}

fn c1_m14__destroyandclear(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_list] = jargs
        let l_rts_layer = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_list, "size_0", []), jr.JInt(1))))
            jr.for_loop("", fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            jr.set(l_rts_layer, jr.call(l_list, "get_1", [jr.get(l_index)]))
            jr.call(jr.get(l_rts_layer), "setDestroyed_1", [jr.JBool(True)])
            Nil
        })
            Nil
        }
        jr.call(l_list, "clear_0", [])
    jr.JNull
}

fn c1_m15__createfakertslayerhashtable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_base_race_track_geographic_map] = jargs
        let l_hashtable = jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", [])
        let l_layer_manager = jr.new("FakeLayerManager", [jr.get_static("GameInfo", "NONE")])
        jr.call(l_layer_manager, "setGeographicMapInterface_1", [jr.array_of("L", [l_base_race_track_geographic_map])])
        jr.call(l_hashtable, "put_2", [jr.get_static("AllBinaryGameLayerManager", "ID"), l_layer_manager])
        jr.call(l_hashtable, "put_2", [jr.get_field(jr.call_static("DirectionFactory", "getInstance_0", []), "NAME"), jr.get_field(jr.call_static("DirectionFactory", "getInstance_0", []), "LEFT")])
        jr.call(l_hashtable, "put_2", [jr.get_field(jr.get_field(this, "groupCommonFactory"), "ID"), jr.get_field(jr.call_static("BasicGroupFactory", "getInstance_0", []), "NONE_ARRAY")])
    l_hashtable
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RTSLayerUtil",
        "org.allbinary.game.layer.RTSLayerUtil",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("groupCommonFactory", jr.JNull), #("MAX_RELOAD_TIME", jr.JLong(0))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("createWeaponProperties_3", ["WeaponProperties", "int", "int"], False, c1_m5__createweaponproperties), 
            jr.Method("downgrade_1", ["RTSLayer"], False, c1_m6__downgrade), 
            jr.Method("upgrade_1", ["RTSLayer"], False, c1_m7__upgrade), 
            jr.Method("getCostExponential_1", ["long"], False, c1_m9__getcostexponential), 
            jr.Method("getWeaponPropertiesCost_1", ["WeaponProperties"], False, c1_m10__getweaponpropertiescost), 
            jr.Method("getCost_1", ["RTSLayer"], False, c1_m11__getcost), 
            jr.Method("getDowngradeCost_1", ["RTSLayer"], False, c1_m12__getdowngradecost), 
            jr.Method("getUpgradeCost_1", ["RTSLayer"], False, c1_m13__getupgradecost), 
            jr.Method("destroyAndClear_1", ["BasicArrayList"], False, c1_m14__destroyandclear), 
            jr.Method("createFakeRTSLayerHashtable_1", ["BaseRaceTrackGeographicMap"], False, c1_m15__createfakertslayerhashtable), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

