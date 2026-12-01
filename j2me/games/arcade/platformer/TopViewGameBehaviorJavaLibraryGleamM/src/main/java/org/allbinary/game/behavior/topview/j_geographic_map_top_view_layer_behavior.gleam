// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeographicMapTopViewLayerBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__getgeographicmapcellpositionifnotsolidblockoroffmaplocation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_velocity_properties, l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
}

fn c1_m3__getgeographicmapcellpositionifnotsolidblockoroffmap(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_geographic_map_cell_position, l_velocity_properties, l_layer] = jargs
    jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
}

fn c1_m4__getgeographicmapcellpositionfromlistifnotsolidblockoroffmap(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_geographic_map_cell_position_list, l_velocity_properties, l_layer] = jargs
    jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
}

fn c1_m5__gravity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_velocity_properties, l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_geographic_map_cell_position] = jargs
    jr.JNull
}

fn c1_m6__left(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_velocity_properties, l_layer] = jargs
    jr.JNull
}

fn c1_m7__move(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_velocity_properties, l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.JBool(False)
}

fn c1_m8__moveandland(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_geographic_map_cell_position, l_velocity_properties, l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.JNull
}

fn c1_m9__right(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_velocity_properties, l_layer] = jargs
    jr.JNull
}

fn c1_m10__hassolidblock(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array] = jargs
    jr.method(fn() {
            let l_size = jr.as_i(jr.alen(l_geographic_map_interface_array))
            let l_basic_top_view_geographic_map_cell_type_factory = jr.cell(jr.JNull)
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_basic_top_view_geographic_map_cell_type_factory, jr.call(jr.aget(l_geographic_map_interface_array, jr.get(l_index)), "getGeographicMapCellTypeFactory_0", []))
            case jr.truth(jr.call(jr.get_field(jr.get(l_basic_top_view_geographic_map_cell_type_factory), "BLOCK_CELL_TYPE"), "isType_1", [jr.aget(l_geographic_map_cell_type_array, jr.get(l_index))])) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m11__isoffmap(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array] = jargs
    jr.method(fn() {
            let l_size = jr.as_i(jr.alen(l_geographic_map_interface_array))
            let l_basic_top_view_geographic_map_cell_type_factory = jr.cell(jr.JNull)
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_basic_top_view_geographic_map_cell_type_factory, jr.call(jr.aget(l_geographic_map_interface_array, jr.get(l_index)), "getGeographicMapCellTypeFactory_0", []))
            case jr.truth(jr.call(jr.get_field(jr.get(l_basic_top_view_geographic_map_cell_type_factory), "OFF_MAP_CELL_TYPE"), "isType_1", [jr.aget(l_geographic_map_cell_type_array, jr.get(l_index))])) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_max_gravity_action_index] = jargs
    let l_max_gravity_action_index = jr.as_i(l_max_gravity_action_index)
        jr.super_init("TopViewGameLayerBehavior", this, [l_max_gravity_action_index])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeographicMapTopViewLayerBehavior",
        "org.allbinary.game.behavior.topview.GeographicMapTopViewLayerBehavior",
        "TopViewGameLayerBehavior",
        [],
        False,
        [],
        [],
        [
            jr.Method("getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer", "int", "int"], False, c1_m2__getgeographicmapcellpositionifnotsolidblockoroffmaplocation), 
            jr.Method("getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "GeographicMapCellPosition", "VelocityProperties", "AllBinaryLayer"], False, c1_m3__getgeographicmapcellpositionifnotsolidblockoroffmap), 
            jr.Method("getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "BasicArrayList", "VelocityProperties", "AllBinaryLayer"], False, c1_m4__getgeographicmapcellpositionfromlistifnotsolidblockoroffmap), 
            jr.Method("gravity_4", ["VelocityProperties", "BasicGeographicMapArr", "GeographicMapCellTypeArr", "GeographicMapCellPosition"], False, c1_m5__gravity), 
            jr.Method("left_4", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer"], False, c1_m6__left), 
            jr.Method("move_6", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer", "int", "int"], False, c1_m7__move), 
            jr.Method("moveAndLand_7", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "GeographicMapCellPosition", "VelocityProperties", "AllBinaryLayer", "int", "int"], False, c1_m8__moveandland), 
            jr.Method("right_4", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer"], False, c1_m9__right), 
            jr.Method("hasSolidBlock_2", ["BasicGeographicMapArr", "GeographicMapCellTypeArr"], False, c1_m10__hassolidblock), 
            jr.Method("isOffMap_2", ["BasicGeographicMapArr", "GeographicMapCellTypeArr"], False, c1_m11__isoffmap), 
            jr.Method("jinit_1", ["int"], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

