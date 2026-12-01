// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class AdvancedPlayerOwnedRTSLayers

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "unitsList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "waypointsList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "buildingList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "baseList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "garrisonList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "houseList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "labList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "factoryList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m9__addunit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        jr.call(jr.get_field(this, "unitsList"), "add_1", [l_rts_layer])
        jr.call(jr.get_inherited(this, "AdvancedPlayerOwnedRTSLayers", "rtsLayerList"), "add_1", [l_rts_layer])
    jr.JNull
}

fn c1_m10__addwaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        jr.call(jr.get_field(this, "waypointsList"), "add_1", [l_rts_layer])
        jr.call(jr.get_inherited(this, "AdvancedPlayerOwnedRTSLayers", "rtsLayerList"), "add_1", [l_rts_layer])
    jr.JNull
}

fn c1_m11__addbase(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        jr.call(jr.get_field(this, "baseList"), "add_1", [l_rts_layer])
        jr.call(jr.get_field(this, "buildingList"), "add_1", [l_rts_layer])
        jr.call(jr.get_inherited(this, "AdvancedPlayerOwnedRTSLayers", "rtsLayerList"), "add_1", [l_rts_layer])
    jr.JNull
}

fn c1_m12__addgarrison(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        jr.call(jr.get_field(this, "garrisonList"), "add_1", [l_rts_layer])
        jr.call(jr.get_field(this, "buildingList"), "add_1", [l_rts_layer])
        jr.call(jr.get_inherited(this, "AdvancedPlayerOwnedRTSLayers", "rtsLayerList"), "add_1", [l_rts_layer])
    jr.JNull
}

fn c1_m13__addhouse(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        jr.call(jr.get_field(this, "houseList"), "add_1", [l_rts_layer])
        jr.call(jr.get_field(this, "buildingList"), "add_1", [l_rts_layer])
        jr.call(jr.get_inherited(this, "AdvancedPlayerOwnedRTSLayers", "rtsLayerList"), "add_1", [l_rts_layer])
    jr.JNull
}

fn c1_m14__addlab(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        jr.call(jr.get_field(this, "labList"), "add_1", [l_rts_layer])
        jr.call(jr.get_field(this, "buildingList"), "add_1", [l_rts_layer])
        jr.call(jr.get_inherited(this, "AdvancedPlayerOwnedRTSLayers", "rtsLayerList"), "add_1", [l_rts_layer])
    jr.JNull
}

fn c1_m15__addfactory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_layer] = jargs
        jr.call(jr.get_field(this, "factoryList"), "add_1", [l_rts_layer])
        jr.call(jr.get_field(this, "buildingList"), "add_1", [l_rts_layer])
        jr.call(jr.get_inherited(this, "AdvancedPlayerOwnedRTSLayers", "rtsLayerList"), "add_1", [l_rts_layer])
    jr.JNull
}

fn c1_m16__removeunit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer] = jargs
        jr.call(jr.get_field(this, "unitsList"), "remove_1", [l_game_layer])
        jr.call(jr.get_inherited(this, "AdvancedPlayerOwnedRTSLayers", "rtsLayerList"), "remove_1", [l_game_layer])
    jr.JNull
}

fn c1_m17__removewaypoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer] = jargs
        jr.call(jr.get_field(this, "waypointsList"), "remove_1", [l_game_layer])
        jr.call(jr.get_inherited(this, "AdvancedPlayerOwnedRTSLayers", "rtsLayerList"), "remove_1", [l_game_layer])
    jr.JNull
}

fn c1_m18__getunitslist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "unitsList")
}

fn c1_m19__getwaypointslist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "waypointsList")
}

fn c1_m20__getbaselist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "baseList")
}

fn c1_m21__getgarrisonlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "garrisonList")
}

fn c1_m22__gethouselist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "houseList")
}

fn c1_m23__getlablist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "labList")
}

fn c1_m24__getfactorylist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "factoryList")
}

fn c1_m25__gettotalbuildings(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.add(jr.add(jr.add(jr.add(jr.call(jr.get_field(this, "baseList"), "size_0", []), jr.call(jr.get_field(this, "garrisonList"), "size_0", [])), jr.call(jr.get_field(this, "houseList"), "size_0", [])), jr.call(jr.get_field(this, "labList"), "size_0", [])), jr.call(jr.get_field(this, "factoryList"), "size_0", [])))
}

fn c1_m26__removebuilding(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_interface] = jargs
        jr.call(jr.get_field(this, "buildingList"), "add_1", [l_layer_interface])
        case jr.truth(jr.call(jr.call(this, "getBaseList_0", []), "remove_1", [l_layer_interface])) {
            True -> {
            jr.call(jr.get_inherited(this, "AdvancedPlayerOwnedRTSLayers", "rtsLayerList"), "remove_1", [l_layer_interface])
            Nil
        }
            False -> case jr.truth(jr.call(jr.call(this, "getFactoryList_0", []), "remove_1", [l_layer_interface])) {
            True -> {
            jr.call(jr.get_inherited(this, "AdvancedPlayerOwnedRTSLayers", "rtsLayerList"), "remove_1", [l_layer_interface])
            Nil
        }
            False -> case jr.truth(jr.call(jr.call(this, "getGarrisonList_0", []), "remove_1", [l_layer_interface])) {
            True -> {
            jr.call(jr.get_inherited(this, "AdvancedPlayerOwnedRTSLayers", "rtsLayerList"), "remove_1", [l_layer_interface])
            Nil
        }
            False -> case jr.truth(jr.call(jr.call(this, "getLabList_0", []), "remove_1", [l_layer_interface])) {
            True -> {
            jr.call(jr.get_inherited(this, "AdvancedPlayerOwnedRTSLayers", "rtsLayerList"), "remove_1", [l_layer_interface])
            Nil
        }
            False -> case jr.truth(jr.call(jr.call(this, "getHouseList_0", []), "remove_1", [l_layer_interface])) {
            True -> {
            jr.call(jr.get_inherited(this, "AdvancedPlayerOwnedRTSLayers", "rtsLayerList"), "remove_1", [l_layer_interface])
            Nil
        }
            False -> Nil
        }
        }
        }
        }
        }
    jr.JNull
}

fn c1_m27__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.call_super("PlayerOwnedRTSLayers", this, "toString_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Bases: ")])
        jr.call(l_string_buffer, "appendint_1", [jr.call(jr.call(this, "getBaseList_0", []), "size_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Factory: ")])
        jr.call(l_string_buffer, "appendint_1", [jr.call(jr.call(this, "getFactoryList_0", []), "size_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Garrison: ")])
        jr.call(l_string_buffer, "appendint_1", [jr.call(jr.call(this, "getGarrisonList_0", []), "size_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Labs: ")])
        jr.call(l_string_buffer, "appendint_1", [jr.call(jr.call(this, "getLabList_0", []), "size_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Houses: ")])
        jr.call(l_string_buffer, "appendint_1", [jr.call(jr.call(this, "getHouseList_0", []), "size_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Waypoints: ")])
        jr.call(l_string_buffer, "appendint_1", [jr.call(jr.call(this, "getWaypointsList_0", []), "size_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.JStr(" Units: ")])
        jr.call(l_string_buffer, "appendint_1", [jr.call(jr.call(this, "getUnitsList_0", []), "size_0", [])])
    jr.call(l_string_buffer, "toString_0", [])
}

fn c1_m28__getbuildinglist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "buildingList")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("PlayerOwnedRTSLayers", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "AdvancedPlayerOwnedRTSLayers",
        "org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers",
        "PlayerOwnedRTSLayers",
        [],
        False,
        [#("unitsList", jr.JNull), #("waypointsList", jr.JNull), #("buildingList", jr.JNull), #("baseList", jr.JNull), #("garrisonList", jr.JNull), #("houseList", jr.JNull), #("labList", jr.JNull), #("factoryList", jr.JNull)],
        [],
        [
            jr.Method("addUnit_1", ["RTSLayer"], False, c1_m9__addunit), 
            jr.Method("addWaypoint_1", ["RTSLayer"], False, c1_m10__addwaypoint), 
            jr.Method("addBase_1", ["RTSLayer"], False, c1_m11__addbase), 
            jr.Method("addGarrison_1", ["RTSLayer"], False, c1_m12__addgarrison), 
            jr.Method("addHouse_1", ["RTSLayer"], False, c1_m13__addhouse), 
            jr.Method("addLab_1", ["RTSLayer"], False, c1_m14__addlab), 
            jr.Method("addFactory_1", ["RTSLayer"], False, c1_m15__addfactory), 
            jr.Method("removeUnit_1", ["AllBinaryGameLayer"], False, c1_m16__removeunit), 
            jr.Method("removeWaypoint_1", ["AllBinaryGameLayer"], False, c1_m17__removewaypoint), 
            jr.Method("getUnitsList_0", [], False, c1_m18__getunitslist), 
            jr.Method("getWaypointsList_0", [], False, c1_m19__getwaypointslist), 
            jr.Method("getBaseList_0", [], False, c1_m20__getbaselist), 
            jr.Method("getGarrisonList_0", [], False, c1_m21__getgarrisonlist), 
            jr.Method("getHouseList_0", [], False, c1_m22__gethouselist), 
            jr.Method("getLabList_0", [], False, c1_m23__getlablist), 
            jr.Method("getFactoryList_0", [], False, c1_m24__getfactorylist), 
            jr.Method("getTotalBuildings_0", [], False, c1_m25__gettotalbuildings), 
            jr.Method("removeBuilding_1", ["AllBinaryGameLayer"], False, c1_m26__removebuilding), 
            jr.Method("toString_0", [], False, c1_m27__tostring), 
            jr.Method("getBuildingList_0", [], False, c1_m28__getbuildinglist), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

