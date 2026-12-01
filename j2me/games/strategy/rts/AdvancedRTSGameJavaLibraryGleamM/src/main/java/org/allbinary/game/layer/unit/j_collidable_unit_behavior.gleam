// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class CollidableUnitBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "layerPartialCellPositionsUtil", jr.call_static("LayerPartialCellPositionsUtil", "getInstance_0", []))
    jr.set_field(this, "simpleSteeringVisitor", jr.new_with("CollidableUnitBehavior$SimpleSteeringVisitor", this, [], []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__collidenone(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer, l_collidable_interface_composite_interface] = jargs
        jr.call(this, "chase_2", [l_owner_layer, l_collidable_interface_composite_interface])
        let l_rts_layer = l_collidable_interface_composite_interface
        case jr.truth(jr.eq(jr.call(l_rts_layer, "getType_0", []), jr.call_static("UnitLayer", "getStaticType_0", []))) {
            True -> {
            jr.call(this, "collideUnit_2", [l_owner_layer, l_rts_layer])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m6__steer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer, l_collidable_interface_composite_interface] = jargs
    jr.method(fn() {
            let l_owner_unit_layer = l_owner_layer
            let l_unit_layer = l_collidable_interface_composite_interface
            let l_angle_info2 = jr.call(jr.call(l_unit_layer, "getRotationAnimationInterface_0", []), "getAngleInfoP_0", [])
            let l_angle_info = jr.call(jr.call(l_owner_unit_layer, "getRotationAnimationInterface_0", []), "getAngleInfoP_0", [])
            let l_angle = jr.as_i(jr.sub(jr.call(l_angle_info, "getAngle_0", []), jr.call(l_angle_info2, "getAngle_0", [])))
            case jr.truth(case jr.truth(jr.lt(l_angle, jr.JInt(90))) { True -> jr.JBool(True) False -> jr.gt(l_angle, jr.JInt(270)) }) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> case jr.truth(case jr.truth(jr.ge(l_angle, jr.JInt(90))) { True -> jr.JBool(True) False -> jr.le(l_angle, jr.JInt(270)) }) {
            True -> {
            jr.call(jr.call(l_owner_unit_layer, "getGameKeyEventList_0", []), "add_1", [jr.call(jr.call_static("GameKeyEventFactory", "getInstance_0", []), "getInstanceForKey_2", [l_owner_unit_layer, jr.get_static("Canvas", "RIGHT")])])
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
        }
            jr.throw(jr.new("Exception", [jr.JStr("Error")]))
        jr.JNull
    })
}

fn c1_m7__chase(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer, l_collidable_interface_composite_interface] = jargs
        let l_rts_layer = l_collidable_interface_composite_interface
        case jr.truth(jr.eq(jr.call(l_rts_layer, "getType_0", []), jr.call_static("UnitLayer", "getStaticType_0", []))) {
            True -> {
            case jr.truth(jr.not(jr.call(jr.call(jr.get_field(this, "simpleSteeringVisitor"), "getList_0", []), "contains_1", [l_collidable_interface_composite_interface]))) {
                True -> {
                jr.call(jr.call(jr.get_field(this, "simpleSteeringVisitor"), "getList_0", []), "add_1", [l_collidable_interface_composite_interface])
                Nil
            }
                False -> Nil
            }
            let l_owner_unit_layer = l_owner_layer
            let l_list = jr.call(jr.call(l_owner_unit_layer, "getUnitWaypointBehavior_0", []), "getSteeringVisitorList_0", [])
            case jr.truth(jr.not(jr.call(l_list, "contains_1", [jr.get_field(this, "simpleSteeringVisitor")]))) {
                True -> {
                jr.call(l_list, "add_1", [jr.get_field(this, "simpleSteeringVisitor")])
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

fn c1_m8__collideunit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer, l_unit_layer] = jargs
        let l_owner_unit_layer = l_owner_layer
        let l_partial_position_list = jr.call_static("UnitLayer", "getPartialpositionlist_0", [])
        let l_geographic_map_composite_interface = jr.get_field(l_owner_unit_layer, "allBinaryGameLayerManagerP")
        let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
        let l_basic_geographic_map = l_geographic_map_interface
        let l_drop_cell_position_history = jr.call_static("DropCellPositionHistory", "getInstance_0", [])
        let l_tiled_layer_util = jr.call_static("TiledLayerUtil", "getInstance_0", [])
        let l_tiled_layer = jr.call(l_basic_geographic_map, "getAllBinaryTiledLayer_0", [])
        case jr.truth(case jr.truth(jr.lt(jr.call(l_owner_layer, "getXP_0", []), jr.call(l_unit_layer, "getXP_0", []))) { True -> jr.gt(jr.call(l_owner_layer, "getX2_0", []), jr.call(l_unit_layer, "getXP_0", [])) False -> jr.JBool(False) }) {
            True -> {
            let l_diff = jr.as_i(jr.add(jr.call(l_owner_layer, "getWidth_0", []), jr.JInt(1)))
            jr.call(jr.get_field(this, "layerPartialCellPositionsUtil"), "getAllDXY_5", [l_basic_geographic_map, l_owner_layer, jr.neg(l_diff), jr.JInt(0), l_partial_position_list])
            case jr.truth(jr.not(jr.call(l_drop_cell_position_history, "anyCellPositionWithDrop_1", [l_partial_position_list]))) {
                True -> {
                let l_x = jr.cell(jr.as_i(jr.sub(jr.call(l_unit_layer, "getXP_0", []), l_diff)))
                let l_y = jr.cell(jr.as_i(jr.call(l_owner_layer, "getYP_0", [])))
                jr.set(l_x, jr.as_i(jr.call(l_tiled_layer_util, "keepOnMapX_3", [l_tiled_layer, jr.get(l_x), jr.call(l_owner_layer, "getWidth_0", [])])))
                jr.set(l_y, jr.as_i(jr.call(l_tiled_layer_util, "keepOnMapY_3", [l_tiled_layer, jr.get(l_y), jr.call(l_owner_layer, "getHeight_0", [])])))
                jr.call(l_owner_layer, "setPosition_3", [jr.get(l_x), jr.get(l_y), jr.call(l_owner_layer, "getZP_0", [])])
                Nil
            }
                False -> Nil
            }
            jr.call(jr.get_field(this, "layerPartialCellPositionsUtil"), "getAllDXY_5", [l_basic_geographic_map, l_unit_layer, l_diff, jr.JInt(0), l_partial_position_list])
            case jr.truth(jr.not(jr.call(l_drop_cell_position_history, "anyCellPositionWithDrop_1", [l_partial_position_list]))) {
                True -> {
                let l_x = jr.cell(jr.as_i(jr.add(jr.call(l_unit_layer, "getXP_0", []), l_diff)))
                let l_y = jr.cell(jr.as_i(jr.call(l_unit_layer, "getYP_0", [])))
                jr.set(l_x, jr.as_i(jr.call(l_tiled_layer_util, "keepOnMapX_3", [l_tiled_layer, jr.get(l_x), jr.call(l_unit_layer, "getWidth_0", [])])))
                jr.set(l_y, jr.as_i(jr.call(l_tiled_layer_util, "keepOnMapY_3", [l_tiled_layer, jr.get(l_y), jr.call(l_unit_layer, "getHeight_0", [])])))
                jr.call(l_unit_layer, "setPosition_3", [jr.get(l_x), jr.get(l_y), jr.call(l_unit_layer, "getZP_0", [])])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
        case jr.truth(case jr.truth(jr.lt(jr.call(l_owner_layer, "getYP_0", []), jr.call(l_unit_layer, "getYP_0", []))) { True -> jr.gt(jr.call(l_owner_layer, "getY2_0", []), jr.call(l_unit_layer, "getYP_0", [])) False -> jr.JBool(False) }) {
            True -> {
            let l_diff = jr.as_i(jr.add(jr.call(l_owner_layer, "getHeight_0", []), jr.JInt(1)))
            jr.call(jr.get_field(this, "layerPartialCellPositionsUtil"), "getAllDXY_5", [l_basic_geographic_map, l_owner_layer, jr.JInt(0), jr.neg(l_diff), l_partial_position_list])
            case jr.truth(jr.not(jr.call(l_drop_cell_position_history, "anyCellPositionWithDrop_1", [l_partial_position_list]))) {
                True -> {
                let l_x = jr.cell(jr.as_i(jr.call(l_owner_layer, "getXP_0", [])))
                let l_y = jr.cell(jr.as_i(jr.sub(jr.call(l_unit_layer, "getYP_0", []), l_diff)))
                jr.set(l_x, jr.as_i(jr.call(l_tiled_layer_util, "keepOnMapX_3", [l_tiled_layer, jr.get(l_x), jr.call(l_owner_layer, "getWidth_0", [])])))
                jr.set(l_y, jr.as_i(jr.call(l_tiled_layer_util, "keepOnMapY_3", [l_tiled_layer, jr.get(l_y), jr.call(l_owner_layer, "getHeight_0", [])])))
                jr.call(l_owner_layer, "setPosition_3", [jr.get(l_x), jr.get(l_y), jr.call(l_owner_layer, "getZP_0", [])])
                Nil
            }
                False -> Nil
            }
            jr.call(jr.get_field(this, "layerPartialCellPositionsUtil"), "getAllDXY_5", [l_basic_geographic_map, l_unit_layer, jr.JInt(0), l_diff, l_partial_position_list])
            case jr.truth(jr.not(jr.call(l_drop_cell_position_history, "anyCellPositionWithDrop_1", [l_partial_position_list]))) {
                True -> {
                let l_x = jr.cell(jr.as_i(jr.call(l_unit_layer, "getXP_0", [])))
                let l_y = jr.cell(jr.as_i(jr.add(jr.call(l_unit_layer, "getYP_0", []), l_diff)))
                jr.set(l_x, jr.as_i(jr.call(l_tiled_layer_util, "keepOnMapX_3", [l_tiled_layer, jr.get(l_x), jr.call(l_unit_layer, "getWidth_0", [])])))
                jr.set(l_y, jr.as_i(jr.call(l_tiled_layer_util, "keepOnMapY_3", [l_tiled_layer, jr.get(l_y), jr.call(l_unit_layer, "getHeight_0", [])])))
                jr.call(l_unit_layer, "setPosition_3", [jr.get(l_x), jr.get(l_y), jr.call(l_unit_layer, "getZP_0", [])])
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

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_collidable] = jargs
        jr.super_init("CollidableRTSBehavior", this, [l_collidable])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "CollidableUnitBehavior",
        "org.allbinary.game.layer.unit.CollidableUnitBehavior",
        "CollidableRTSBehavior",
        [],
        False,
        [#("layerPartialCellPositionsUtil", jr.JNull), #("simpleSteeringVisitor", jr.JNull)],
        [],
        [
            jr.Method("collideNone_2", ["CollidableCompositeLayer", "CollidableCompositeLayer"], False, c1_m3__collidenone), 
            jr.Method("steer_2", ["CollidableCompositeLayer", "CollidableCompositeLayer"], False, c1_m6__steer), 
            jr.Method("chase_2", ["CollidableCompositeLayer", "CollidableCompositeLayer"], False, c1_m7__chase), 
            jr.Method("collideUnit_2", ["CollidableCompositeLayer", "UnitLayer"], False, c1_m8__collideunit), 
            jr.Method("jinit_1", ["boolean"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

// class CollidableUnitBehavior$SimpleSteeringVisitor

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m1__visit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type] = jargs
    jr.method(fn() {
                let l_log_util = jr.call_static("LogUtil", "getInstance_0", [])
                jr.try_catch(fn() {
                let l_owner_layer = l_any_type
                case jr.truth(jr.gt(jr.call(jr.call_inherited(this, "CollidableUnitBehavior$SimpleSteeringVisitor", "getList_0", []), "size_0", []), jr.JInt(0))) {
                    True -> {
                    let l_allbinary_layer = jr.call(jr.call_inherited(this, "CollidableUnitBehavior$SimpleSteeringVisitor", "getList_0", []), "get_1", [jr.JInt(0)])
                    let l_clear = jr.call(jr.outer(this, 1), "steer_2", [l_owner_layer, l_allbinary_layer])
                    case jr.truth(l_clear) {
                        True -> {
                        jr.call(jr.call_inherited(this, "CollidableUnitBehavior$SimpleSteeringVisitor", "getList_0", []), "clear_0", [])
                        jr.ret(jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.ret(jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "TRUE"))
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
                jr.call(l_log_util, "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.JStr("visit"), l_e])
                jr.ret(jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
                Nil
            } })], fn() { Nil })
        jr.JNull
    })
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("SteeringVisitor", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "CollidableUnitBehavior$SimpleSteeringVisitor",
        "org.allbinary.game.layer.unit.CollidableUnitBehavior$SimpleSteeringVisitor",
        "SteeringVisitor",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("visit_1", ["Object"], False, c2_m1__visit), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

