// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class NonPlayerTopViewCharacterBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "geographicMapBehavior", jr.new("MultiGeographicMapBehavior", []))
    jr.set_field(this, "CLIFF", jr.new("BasicTerrainInfo", [jr.get_field(jr.call_static("AngleFactory", "getInstance_0", []), "DOWN")]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__terrainevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_direction, l_x, l_y, l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_geographic_map_cell_position] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_max_columns = jr.as_i(jr.call(jr.call(jr.aget(l_geographic_map_interface_array, jr.JInt(0)), "getAllBinaryTiledLayer_0", []), "getColumns_0", []))
        case jr.truth(case jr.truth(jr.gt(jr.call(l_geographic_map_cell_position, "getColumn_0", []), jr.JInt(0))) { True -> jr.lt(jr.call(l_geographic_map_cell_position, "getColumn_0", []), l_max_columns) False -> jr.JBool(False) }) {
            True -> {
            let l_next_terrain_geographic_map_cell_position = jr.cell(jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
            let l_geographic_map_cell_position_factory = jr.call(jr.aget(l_geographic_map_interface_array, jr.JInt(0)), "getGeographicMapCellPositionFactory_0", [])
            case jr.truth(jr.eq(l_direction, jr.get_field(jr.call_static("DirectionFactory", "getInstance_0", []), "LEFT"))) {
                True -> {
                jr.set(l_next_terrain_geographic_map_cell_position, jr.call(l_geographic_map_cell_position_factory, "getAt_2", [jr.sub(jr.call(l_geographic_map_cell_position, "getColumn_0", []), jr.JInt(1)), jr.call(l_geographic_map_cell_position, "getRow_0", [])]))
                Nil
            }
                False -> case jr.truth(jr.eq(l_direction, jr.get_field(jr.call_static("DirectionFactory", "getInstance_0", []), "RIGHT"))) {
                True -> {
                jr.set(l_next_terrain_geographic_map_cell_position, jr.call(l_geographic_map_cell_position_factory, "getAt_2", [jr.add(jr.call(l_geographic_map_cell_position, "getColumn_0", []), jr.JInt(1)), jr.call(l_geographic_map_cell_position, "getRow_0", [])]))
                Nil
            }
                False -> Nil
            }
            }
            jr.call(jr.get_field(this, "geographicMapBehavior"), "getCellTypeAt_3", [l_geographic_map_interface_array, l_geographic_map_cell_type_array, jr.get(l_next_terrain_geographic_map_cell_position)])
            let l_has_solid_block = jr.call_inherited(this, "NonPlayerTopViewCharacterBehavior", "hasSolidBlock_2", [l_geographic_map_interface_array, l_geographic_map_cell_type_array])
            case jr.truth(jr.not(l_has_solid_block)) {
                True -> {
                let l_terrain_event = jr.call(jr.call_static("TerrainEventCircularStaticPool", "getInstance_0", []), "getNext_1", [jr.get_field(this, "CLIFF")])
                jr.call(jr.call_static("TerrainEventHandler", "getInstance_1", [l_layer]), "fireEvent_1", [l_terrain_event])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m4__terrainmove(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_geographic_map_interface_array, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.call(l_layer, "moveDXY_2", [l_x, l_y])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("TopViewCharacterBehavior", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "NonPlayerTopViewCharacterBehavior",
        "org.allbinary.game.behavior.topview.NonPlayerTopViewCharacterBehavior",
        "TopViewCharacterBehavior",
        [],
        False,
        [#("geographicMapBehavior", jr.JNull), #("CLIFF", jr.JNull)],
        [],
        [
            jr.Method("terrainEvent_7", ["AllBinaryLayer", "Direction", "int", "int", "BasicGeographicMapArr", "GeographicMapCellTypeArr", "GeographicMapCellPosition"], False, c1_m3__terrainevent), 
            jr.Method("terrainMove_4", ["AllBinaryLayer", "BasicGeographicMapArr", "int", "int"], False, c1_m4__terrainmove), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

