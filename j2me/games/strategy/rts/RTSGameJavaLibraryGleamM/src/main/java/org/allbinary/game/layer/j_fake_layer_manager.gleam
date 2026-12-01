// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class FakeLayerManager

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "geographicMapInterfaceArray", jr.get_static("BasicGeographicMap", "NULL_BASIC_GEOGRAPHIC_MAP_ARRAY"))
    jr.set_field(this, "cachedGeographicMapCellTypes", jr.get_static("GeographicMapCellType", "NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__getgeographicmapinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "geographicMapInterfaceArray")
}

fn c1_m5__setgeographicmapinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array] = jargs
        jr.set_field(this, "geographicMapInterfaceArray", l_geographic_map_interface_array)
        jr.set_field(this, "cachedGeographicMapCellTypes", jr.new_array("L", 1, [jr.alen(jr.get_field(this, "geographicMapInterfaceArray"))]))
    jr.JNull
}

fn c1_m6__geographicmapcelltypearray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "cachedGeographicMapCellTypes")
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_info] = jargs
        jr.super_init("AllBinaryGameLayerManager", this, [jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "BLACK"), jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "WHITE"), l_game_info])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "FakeLayerManager",
        "org.allbinary.game.layer.FakeLayerManager",
        "AllBinaryGameLayerManager",
        ["GeographicMapCompositeInterface"],
        False,
        [#("geographicMapInterfaceArray", jr.JNull), #("cachedGeographicMapCellTypes", jr.JNull)],
        [],
        [
            jr.Method("getGeographicMapInterface_0", [], False, c1_m4__getgeographicmapinterface), 
            jr.Method("setGeographicMapInterface_1", ["BasicGeographicMapArr"], False, c1_m5__setgeographicmapinterface), 
            jr.Method("geographicMapCellTypeArray_0", [], False, c1_m6__geographicmapcelltypearray), 
            jr.Method("jinit_1", ["GameInfo"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

