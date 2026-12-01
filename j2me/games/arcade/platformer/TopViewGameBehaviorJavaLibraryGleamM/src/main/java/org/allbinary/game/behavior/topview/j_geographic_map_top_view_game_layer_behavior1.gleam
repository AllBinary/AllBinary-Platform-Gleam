// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeographicMapTopViewGameLayerBehavior1

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "gravityUtil", jr.call_static("GravityUtil", "getInstance_0", []))
    jr.set_field(this, "geographicMapBehavior", jr.new("MultiGeographicMapBehavior", []))
    jr.set_field(this, "previousGeographicMapCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m8__gravity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_velocity_properties, l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_geographic_map_cell_position] = jargs
        case jr.truth(jr.ne(l_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) {
            True -> {
            jr.call(jr.get_field(this, "geographicMapBehavior"), "getCellTypeAt_3", [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_geographic_map_cell_position])
            let l_has_solid_block = jr.call_inherited(this, "GeographicMapTopViewGameLayerBehavior1", "hasSolidBlock_2", [l_geographic_map_interface_array, l_geographic_map_cell_type_array])
            case jr.truth(jr.not(l_has_solid_block)) {
                True -> {
                jr.call(jr.get_field(this, "gravityUtil"), "process_2", [l_velocity_properties, jr.get_field(jr.get_field(this, "gravityUtil"), "GAME_GRAVITY_VELOCITY")])
                jr.call(l_velocity_properties, "limitXYToForwardAndReverseMaxVelocity_0", [])
                jr.call_inherited(this, "GeographicMapTopViewGameLayerBehavior1", "gravity_0", [])
                Nil
            }
                False -> {
                Nil
            }
            }
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m9__getposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_x_cell_position = jr.as_i(jr.add(jr.add(jr.call(l_layer, "getXP_0", []), jr.neg(l_x)), jr.call(l_layer, "getWidth_0", [])))
        let l_y_cell_position = jr.as_i(jr.add(jr.add(jr.call(l_layer, "getYP_0", []), jr.neg(l_y)), jr.call(l_layer, "getHeight_0", [])))
    jr.call(jr.aget(l_geographic_map_interface_array, jr.JInt(0)), "getCellPositionAtXYNoThrow_2", [l_x_cell_position, l_y_cell_position])
}

fn c1_m10__getleftposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_layer] = jargs
        let l_x_cell_position = jr.as_i(jr.call(l_layer, "getXP_0", []))
        let l_y_cell_position = jr.as_i(jr.add(jr.call(l_layer, "getYP_0", []), jr.call(l_layer, "getHeight_0", [])))
    jr.call(jr.aget(l_geographic_map_interface_array, jr.JInt(0)), "getCellPositionAtXYNoThrow_2", [l_x_cell_position, l_y_cell_position])
}

fn c1_m11__getrightposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_layer] = jargs
        let l_x_cell_position = jr.as_i(jr.add(jr.call(l_layer, "getXP_0", []), jr.call(l_layer, "getWidth_0", [])))
        let l_y_cell_position = jr.as_i(jr.add(jr.call(l_layer, "getYP_0", []), jr.call(l_layer, "getHeight_0", [])))
    jr.call(jr.aget(l_geographic_map_interface_array, jr.JInt(0)), "getCellPositionAtXYNoThrow_2", [l_x_cell_position, l_y_cell_position])
}

fn c1_m12__getgeographicmapcellpositionifnotsolidblockoroffmaplocation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_velocity_properties, l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            let l_geographic_map_cell_position = jr.call(this, "getPosition_4", [l_geographic_map_interface_array, l_layer, l_x, l_y])
            case jr.truth(case jr.truth(jr.ne(jr.get_field(this, "previousGeographicMapCellPosition"), l_geographic_map_cell_position)) { True -> jr.ne(l_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) False -> jr.JBool(False) }) {
            True -> {
            let l_possible_step_geographic_map_cell_position = l_geographic_map_cell_position
            let l_tiled_layer = jr.call(jr.aget(l_geographic_map_interface_array, jr.JInt(0)), "getAllBinaryTiledLayer_0", [])
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.gt(jr.call(l_possible_step_geographic_map_cell_position, "getColumn_0", []), jr.JInt(0))) { True -> jr.gt(jr.call(l_possible_step_geographic_map_cell_position, "getRow_0", []), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.lt(jr.call(l_possible_step_geographic_map_cell_position, "getColumn_0", []), jr.call(l_tiled_layer, "getColumns_0", [])) False -> jr.JBool(False) }) { True -> jr.lt(jr.call(l_possible_step_geographic_map_cell_position, "getRow_0", []), jr.call(l_tiled_layer, "getRows_0", [])) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_field(this, "geographicMapBehavior"), "getCellTypeAt_3", [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_possible_step_geographic_map_cell_position])
                let l_has_solid_block = jr.call_inherited(this, "GeographicMapTopViewGameLayerBehavior1", "hasSolidBlock_2", [l_geographic_map_interface_array, l_geographic_map_cell_type_array])
                case jr.truth(l_has_solid_block) {
                    True -> {
                    jr.call(jr.call(l_velocity_properties, "getVelocityXBasicDecimalP_0", []), "setint_1", [jr.JInt(0)])
                    jr.set_field(this, "previousGeographicMapCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
                    jr.ret(jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
                    Nil
                }
                    False -> {
                    jr.set_field(this, "previousGeographicMapCellPosition", l_possible_step_geographic_map_cell_position)
                    jr.ret(l_possible_step_geographic_map_cell_position)
                    Nil
                }
                }
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "previousGeographicMapCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
            jr.ret(jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
        jr.JNull
    })
}

fn c1_m13__moveandland(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_geographic_map_cell_position, l_velocity_properties, l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        case jr.truth(jr.ne(l_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) {
            True -> {
            let l_top_view_character_interface = l_layer
            jr.call(l_top_view_character_interface, "terrainMove_4", [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_x, l_y])
            Nil
        }
            False -> {
            Nil
        }
        }
    jr.JNull
}

fn c1_m14__move(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_velocity_properties, l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            let l_geographic_map_cell_position = jr.call(this, "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6", [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_velocity_properties, l_layer, l_x, l_y])
            jr.call(this, "moveAndLand_7", [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_geographic_map_cell_position, l_velocity_properties, l_layer, l_x, l_y])
            case jr.truth(jr.eq(l_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(True))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m15__left(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_velocity_properties, l_layer] = jargs
        let l_geographic_map_cell_position = jr.call(this, "getLeftPosition_2", [l_geographic_map_interface_array, l_layer])
        case jr.truth(jr.ne(l_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) {
            True -> {
            let l_possible_step_geographic_map_cell_position = jr.call(jr.call(jr.aget(l_geographic_map_interface_array, jr.JInt(0)), "getGeographicMapCellPositionFactory_0", []), "getAt_2", [jr.call(l_geographic_map_cell_position, "getColumn_0", []), jr.sub(jr.call(l_geographic_map_cell_position, "getRow_0", []), jr.JInt(1))])
            jr.call(jr.get_field(this, "geographicMapBehavior"), "getCellTypeAt_3", [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_possible_step_geographic_map_cell_position])
            let l_has_solid_block = jr.call_inherited(this, "GeographicMapTopViewGameLayerBehavior1", "hasSolidBlock_2", [l_geographic_map_interface_array, l_geographic_map_cell_type_array])
            case jr.truth(l_has_solid_block) {
                True -> {
                case jr.truth(jr.get_field(this, "autoStepBlocks")) {
                    True -> {
                    let l_top_view_character_interface = l_layer
                    jr.call(l_top_view_character_interface, "leftp_0", [])
                    Nil
                }
                    False -> {
                    jr.call(jr.call(l_velocity_properties, "getVelocityXBasicDecimalP_0", []), "setint_1", [jr.JInt(0)])
                    Nil
                }
                }
                Nil
            }
                False -> {
                let l_top_view_character_interface = l_layer
                jr.call(l_top_view_character_interface, "leftp_0", [])
                Nil
            }
            }
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m16__right(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_velocity_properties, l_layer] = jargs
        let l_geographic_map_cell_position = jr.call(this, "getRightPosition_2", [l_geographic_map_interface_array, l_layer])
        case jr.truth(jr.ne(l_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) {
            True -> {
            let l_possible_step_geographic_map_cell_position = jr.call(jr.call(jr.aget(l_geographic_map_interface_array, jr.JInt(0)), "getGeographicMapCellPositionFactory_0", []), "getAt_2", [jr.call(l_geographic_map_cell_position, "getColumn_0", []), jr.sub(jr.call(l_geographic_map_cell_position, "getRow_0", []), jr.JInt(1))])
            jr.call(jr.get_field(this, "geographicMapBehavior"), "getCellTypeAt_3", [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_possible_step_geographic_map_cell_position])
            let l_has_solid_block = jr.call_inherited(this, "GeographicMapTopViewGameLayerBehavior1", "hasSolidBlock_2", [l_geographic_map_interface_array, l_geographic_map_cell_type_array])
            case jr.truth(l_has_solid_block) {
                True -> {
                case jr.truth(jr.get_field(this, "autoStepBlocks")) {
                    True -> {
                    let l_top_view_character_interface = l_layer
                    jr.call(l_top_view_character_interface, "rightp_0", [])
                    Nil
                }
                    False -> {
                    jr.call(jr.call(l_velocity_properties, "getVelocityXBasicDecimalP_0", []), "setint_1", [jr.JInt(0)])
                    Nil
                }
                }
                Nil
            }
                False -> {
                let l_top_view_character_interface = l_layer
                jr.call(l_top_view_character_interface, "rightp_0", [])
                Nil
            }
            }
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_max_gravity_action_index, l_auto_step_blocks, l_offset_y] = jargs
    let l_max_gravity_action_index = jr.as_i(l_max_gravity_action_index)
    let l_offset_y = jr.as_i(l_offset_y)
        jr.super_init("GeographicMapTopViewLayerBehavior", this, [l_max_gravity_action_index])
        c1_jfields(this)
        jr.set_field(this, "autoStepBlocks", l_auto_step_blocks)
        jr.set_field(this, "offsetY", jr.as_i(l_offset_y))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeographicMapTopViewGameLayerBehavior1",
        "org.allbinary.game.behavior.topview.GeographicMapTopViewGameLayerBehavior1",
        "GeographicMapTopViewLayerBehavior",
        [],
        False,
        [#("logUtil", jr.JNull), #("gravityUtil", jr.JNull), #("geographicMapBehavior", jr.JNull), #("autoStepBlocks", jr.JBool(False)), #("offsetY", jr.JInt(0)), #("previousGeographicMapCellPosition", jr.JNull)],
        [],
        [
            jr.Method("gravity_4", ["VelocityProperties", "BasicGeographicMapArr", "GeographicMapCellTypeArr", "GeographicMapCellPosition"], False, c1_m8__gravity), 
            jr.Method("getPosition_4", ["BasicGeographicMapArr", "AllBinaryLayer", "int", "int"], False, c1_m9__getposition), 
            jr.Method("getLeftPosition_2", ["BasicGeographicMapArr", "AllBinaryLayer"], False, c1_m10__getleftposition), 
            jr.Method("getRightPosition_2", ["BasicGeographicMapArr", "AllBinaryLayer"], False, c1_m11__getrightposition), 
            jr.Method("getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer", "int", "int"], False, c1_m12__getgeographicmapcellpositionifnotsolidblockoroffmaplocation), 
            jr.Method("moveAndLand_7", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "GeographicMapCellPosition", "VelocityProperties", "AllBinaryLayer", "int", "int"], False, c1_m13__moveandland), 
            jr.Method("move_6", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer", "int", "int"], False, c1_m14__move), 
            jr.Method("left_4", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer"], False, c1_m15__left), 
            jr.Method("right_4", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer"], False, c1_m16__right), 
            jr.Method("jinit_3", ["int", "boolean", "int"], False, c1_jinit7)],
        c1_jfields,
        c1_jclinit,
    )
}

