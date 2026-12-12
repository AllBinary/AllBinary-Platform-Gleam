// Generated Code Do Not Modify
// package org.allbinary.game.layer.building
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BuildingLayer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "timeDelayHelper", jr.new("TimeDelayHelper", [jr.JInt(3000)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__createsimulated(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_null_animation_interface_factory_interface = jr.call_static("NullAnimationFactory", "getFactoryInstance_0", [])
        let l_null_indexed_animation_interface_factory_interface = jr.call_static("NullIndexedAnimationFactory", "getFactoryInstance_0", [])
    jr.new("BuildingLayer", [jr.get_static("RemoteInfo", "REMOTE_INFO"), jr.call_static("SimulatedBuildingPropertiesFactory", "getInstance_0", []), jr.call_static("AdvancedRTSProperties", "createPropertiesSimulated_0", []), jr.get_field(jr.call_static("GroupFactory", "getInstance_0", []), "NULL_GROUP_ARRAY"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), jr.get_static("Health", "NULL_HEALTH"), jr.call_static("NullRTSFormInputFactory", "getInstance_0", []), l_null_animation_interface_factory_interface, l_null_indexed_animation_interface_factory_interface, l_null_animation_interface_factory_interface, l_null_animation_interface_factory_interface, l_null_indexed_animation_interface_factory_interface, jr.call_static("NullIndexedAnimationFactory", "getFactoryInstance_0", []), jr.get_static("RectangleFactory", "SINGLETON"), jr.JInt(0), jr.JInt(0)])
}

fn c1_m13__initvisibility(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_player_layer_interface] = jargs
        let l_advanced_r_t_s_player_layer_interface = l_rts_player_layer_interface
        case jr.truth(jr.call(l_advanced_r_t_s_player_layer_interface, "isLocalPlayer_0", [])) {
            True -> {
            jr.set_field(this, "local", jr.JBool(True))
            jr.call(this, "addVisibility_0", [])
            Nil
        }
            False -> {
            jr.set_field(this, "local", jr.JBool(False))
            Nil
        }
        }
        jr.call_super("AdvancedRTSGameLayer", this, "initVisibility_1", [l_rts_player_layer_interface])
    jr.JNull
}

fn c1_m14__construct(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_player_layer_interface] = jargs
        jr.call_super("AdvancedRTSGameLayer", this, "construct_1", [l_rts_player_layer_interface])
        jr.call(jr.call_static("TrackingEventHandler", "getInstance_0", []), "addListenerInterface_1", [this])
    jr.JNull
}

fn c1_m15__onmovement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tracking_event] = jargs
        jr.try_catch(fn() {
            let l_layer_interface = jr.call(l_tracking_event, "getLayerInterface_0", [])
            case jr.truth(jr.ne(jr.aget(jr.call(l_layer_interface, "getGroupInterface_0", []), jr.JInt(0)), jr.aget(jr.call_inherited(this, "BuildingLayer", "getGroupInterface_0", []), jr.JInt(0)))) {
                True -> {
                jr.call(l_layer_interface, "onMovementFound_1", [jr.get_field(this, "trackingEvent")])
                Nil
            }
                False -> Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "BuildingLayer", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "BuildingLayer", "commonStrings"), "EXCEPTION"), this, jr.JStr("onMovement"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m17__processbuilttick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_layer_manager] = jargs
        case jr.truth(jr.call(jr.call_inherited(this, "BuildingLayer", "getHealthInterface_0", []), "isDamaged_0", [])) {
            True -> {
            jr.call_inherited(this, "BuildingLayer", "setAnimationInterface_1", [jr.get_inherited(this, "BuildingLayer", "destroyAnimationInterface")])
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.not(jr.call(jr.call_inherited(this, "BuildingLayer", "getHealthInterface_0", []), "isAlive_0", []))) {
            True -> {
            case jr.truth(jr.call_inherited(this, "BuildingLayer", "isReadyForExplosion_0", [])) {
                True -> {
                let l_current_frame = jr.as_i(jr.call(jr.get_inherited(this, "BuildingLayer", "destroyAnimationInterface"), "getFrame_0", []))
                let l_size = jr.as_i(jr.sub(jr.call(jr.get_inherited(this, "BuildingLayer", "destroyAnimationInterface"), "getSize_0", []), jr.JInt(1)))
                case jr.truth(case jr.truth(jr.eq(l_current_frame, l_size)) { True -> jr.not(jr.call(jr.get_field(this, "timeDelayHelper"), "isTimeTNT_0", [])) False -> jr.JBool(False) }) {
                    True -> {
                    case jr.truth(jr.not(jr.call(jr.call_inherited(this, "BuildingLayer", "getHealthInterface_0", []), "isAlive_0", []))) {
                        True -> {
                        jr.call(this, "setDestroyed_1", [jr.JBool(True)])
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                    False -> {
                    jr.call(jr.get_inherited(this, "BuildingLayer", "destroyAnimationInterface"), "nextFrame_0", [])
                    Nil
                }
                }
                Nil
            }
                False -> {
                jr.call_inherited(this, "BuildingLayer", "setAnimationInterface_1", [jr.get_inherited(this, "BuildingLayer", "destroyAnimationInterface")])
                jr.call(jr.call_static("SecondaryPlayerQueueFactory", "getInstance_0", []), "add_1", [jr.call_static("ExplosionBasicSound", "getInstance_0", [])])
                jr.call(jr.get_inherited(this, "BuildingLayer", "shakeListener"), "onSmallShakeEvent_0", [])
                jr.call(jr.get_inherited(this, "BuildingLayer", "vibration"), "vibrate_3", [jr.get_inherited(this, "BuildingLayer", "duration"), jr.JInt(0), jr.JInt(0)])
                jr.call(jr.get_field(this, "timeDelayHelper"), "setStartTimeTNT_0", [])
                jr.call_inherited(this, "BuildingLayer", "setReadyForExplosion_1", [jr.JBool(True)])
                Nil
            }
            }
            Nil
        }
            False -> {
            jr.call_super("AdvancedRTSGameLayer", this, "processBuiltTick_1", [l_all_binary_layer_manager])
            Nil
        }
        }
        jr.call(jr.get_inherited(this, "BuildingLayer", "indexedButShouldBeRotationAnimationInterface"), "nextFrame_0", [])
    jr.JNull
}

fn c1_m18__calculateefficiency(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "efficiencyPerLevel"))
}

fn c1_m19__getcost(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_total = jr.as_j(jr.call(jr.call_static("RTSLayerUtil", "getInstance_0", []), "getCostExponential_1", [jr.to_j(jr.mul(jr.call_inherited(this, "BuildingLayer", "getLevel_0", []), jr.call(this, "getBuildingLevelCost_0", [])))]))
    jr.as_i(jr.to_i(l_total))
}

fn c1_m20__getdowngradecost(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_downgrade_cost = jr.as_j(jr.call(jr.call_static("RTSLayerUtil", "getInstance_0", []), "getCostExponential_1", [jr.to_j(jr.mul(jr.sub(jr.call_inherited(this, "BuildingLayer", "getLevel_0", []), jr.JInt(1)), jr.call(this, "getBuildingLevelCost_0", [])))]))
        jr.call(jr.get_inherited(this, "BuildingLayer", "logUtil"), "putF_3", [jr.concat(jr.JStr("Cost: "), l_downgrade_cost), this, jr.JStr("getDowngradeCost")])
    jr.as_i(jr.div(jr.mul(jr.to_i(l_downgrade_cost), jr.JInt(9)), jr.JInt(10)))
}

fn c1_m21__getupgradecost(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_upgrade_cost = jr.as_j(jr.call(jr.call_static("RTSLayerUtil", "getInstance_0", []), "getCostExponential_1", [jr.to_j(jr.mul(jr.add(jr.call_inherited(this, "BuildingLayer", "getLevel_0", []), jr.JInt(1)), jr.call(this, "getBuildingLevelCost_0", [])))]))
    jr.as_i(jr.to_i(l_upgrade_cost))
}

fn c1_m22__downgrade(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_super("AdvancedRTSGameLayer", this, "downgrade_0", [])
        jr.call(this, "setProductivity_1", [jr.sub(jr.call(this, "getProductivity_0", []), jr.JInt(1))])
        jr.call(this, "setEfficiency_1", [jr.sub(jr.call(this, "getEfficiency_0", []), jr.call(this, "calculateEfficiency_0", []))])
        jr.call(jr.call_inherited(this, "BuildingLayer", "getHealthInterface_0", []), "setMaxHealth_1", [jr.sub(jr.call(jr.call_inherited(this, "BuildingLayer", "getHealthInterface_0", []), "getMaxHealth_0", []), jr.mul(jr.add(jr.call_inherited(this, "BuildingLayer", "getLevel_0", []), jr.JInt(1)), jr.JInt(100)))])
    jr.JNull
}

fn c1_m23__upgrade(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_super("AdvancedRTSGameLayer", this, "upgrade_0", [])
        jr.call(this, "setProductivity_1", [jr.add(jr.call(this, "getProductivity_0", []), jr.JInt(1))])
        jr.call(this, "setEfficiency_1", [jr.add(jr.call(this, "getEfficiency_0", []), jr.call(this, "calculateEfficiency_0", []))])
        jr.call(jr.call_inherited(this, "BuildingLayer", "getHealthInterface_0", []), "setMaxHealth_1", [jr.add(jr.call(jr.call_inherited(this, "BuildingLayer", "getHealthInterface_0", []), "getMaxHealth_0", []), jr.mul(jr.call_inherited(this, "BuildingLayer", "getLevel_0", []), jr.JInt(100)))])
    jr.JNull
}

fn c1_m24__getbuildinglevelcost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "buildingLevelCost"))
}

fn c1_m25__setbuildinglevelcost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_building_level_cost] = jargs
    let l_building_level_cost = jr.as_i(l_building_level_cost)
        jr.set_field(this, "buildingLevelCost", jr.as_i(l_building_level_cost))
    jr.JNull
}

fn c1_m26__getproductivity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "productivity"))
}

fn c1_m27__setproductivity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_productivity] = jargs
    let l_productivity = jr.as_i(l_productivity)
        jr.set_field(this, "productivity", jr.as_i(l_productivity))
    jr.JNull
}

fn c1_m28__getefficiency(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "efficiency"))
}

fn c1_m29__setefficiency(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_efficiency] = jargs
    let l_efficiency = jr.as_i(l_efficiency)
        jr.set_field(this, "efficiency", jr.as_i(l_efficiency))
    jr.JNull
}

fn c1_m30__generatemoveoutofbuildareapaths(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_occupy_list = jr.call(jr.get_inherited(this, "BuildingLayer", "geographicMapCellPositionAreaBase"), "getOccupyingGeographicMapCellPositionList_0", [])
        let l_surround_list = jr.call(jr.get_inherited(this, "BuildingLayer", "geographicMapCellPositionAreaBase"), "getSurroundingGeographicMapCellPositionList_0", [])
        let l__n_o___d_i_r_e_c_t_i_o_n = jr.get_field(jr.call_static("DirectionFactory", "getInstance_0", []), "NO_DIRECTION")
        let l_geographic_map_direction_util = jr.call_static("GeographicMapDirectionUtil", "getInstance_0", [])
        let l_paths_list = jr.cell(jr.JNull)
        let l_occupy_geographic_map_cell_position = jr.cell(jr.JNull)
        let l_surround_geographic_map_cell_position = jr.cell(jr.JNull)
        let l_list = jr.cell(jr.JNull)
        {
            let l_index2 = jr.cell(jr.as_i(jr.sub(jr.call(l_occupy_list, "size_0", []), jr.JInt(1))))
            jr.for_simple(fn() { jr.ge(jr.get(l_index2), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, -1, True) Nil }, fn() {
            jr.set(l_paths_list, jr.new("BasicArrayListD", []))
            jr.set(l_occupy_geographic_map_cell_position, jr.call(l_occupy_list, "get_1", [jr.get(l_index2)]))
            {
                let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_surround_list, "size_0", []), jr.JInt(1))))
                jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
                jr.set(l_surround_geographic_map_cell_position, jr.call(l_surround_list, "get_1", [jr.get(l_index)]))
                case jr.truth(jr.ne(jr.call(l_geographic_map_direction_util, "getEightDirectionFromCellPositionToAdjacentCellPosition_2", [jr.get(l_surround_geographic_map_cell_position), jr.get(l_occupy_geographic_map_cell_position)]), l__n_o___d_i_r_e_c_t_i_o_n)) {
                    True -> {
                    jr.set(l_list, jr.new("BasicArrayListS", [jr.JInt(1)]))
                    jr.call(jr.get(l_list), "add_1", [jr.get(l_surround_geographic_map_cell_position)])
                    jr.call(jr.get(l_paths_list), "add_1", [jr.get(l_list)])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            jr.call(jr.get_field(this, "pathsHashtable"), "put_2", [jr.get(l_occupy_geographic_map_cell_position), jr.get(l_paths_list)])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m31__getmoveoutofbuildareapath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
        let l_paths_list = jr.call(jr.get_field(this, "pathsHashtable"), "get_1", [l_geographic_map_cell_position])
    l_paths_list
}

fn c1_m32__getendgeographicmapcellpositionlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_inherited(this, "BuildingLayer", "geographicMapCellPositionAreaBase"), "getSurroundingGeographicMapCellPositionList_0", [])
}

fn c1_m33__shouldhandlestartsameasend(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(False)
}

fn c1_m34__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        case jr.truth(jr.call_inherited(this, "BuildingLayer", "isVisible_0", [])) {
            True -> {
            jr.call_super("AdvancedRTSGameLayer", this, "paint_1", [l_graphics])
            jr.call(jr.get_field(this, "damageFloatersPaintableInterface"), "paint_1", [l_graphics])
            jr.call(jr.get_field(this, "healthBar"), "paint_1", [l_graphics])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m35__damage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_damage, l_damage_type] = jargs
    let l_damage = jr.as_i(l_damage)
    let l_damage_type = jr.as_i(l_damage_type)
        jr.call_super("AdvancedRTSGameLayer", this, "damage_2", [l_damage, l_damage_type])
        jr.call(jr.get_field(this, "damageFloaters"), "add_1", [l_damage])
        case jr.truth(jr.gt(l_damage, jr.JInt(0))) {
            True -> {
            jr.call(jr.call_inherited(this, "BuildingLayer", "getHealthInterface_0", []), "damage_1", [l_damage])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m36__getdamage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_damage_type] = jargs
    let l_damage_type = jr.as_i(l_damage_type)
    jr.as_i(jr.JInt(0))
}

fn c1_m37__addvisibility(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_geographic_map_cell_position_area = jr.get_inherited(this, "BuildingLayer", "geographicMapCellPositionAreaBase")
        let l_occupy_list = jr.call(l_geographic_map_cell_position_area, "getOccupyingGeographicMapCellPositionList_0", [])
        jr.call(jr.call_static("VisibleCellPositionsSingleton", "getInstance_0", []), "addStationaryCellPositions_1", [l_occupy_list])
        let l_surround_list = jr.call(l_geographic_map_cell_position_area, "getSurroundingGeographicMapCellPositionList_0", [])
        jr.call(jr.call_static("VisibleCellPositionsSingleton", "getInstance_0", []), "addStationaryCellPositions_1", [l_surround_list])
    jr.JNull
}

fn c1_m38__removevisibility(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_occupy_list = jr.call(jr.get_inherited(this, "BuildingLayer", "geographicMapCellPositionAreaBase"), "getOccupyingGeographicMapCellPositionList_0", [])
        jr.call(jr.call_static("VisibleCellPositionsSingleton", "getInstance_0", []), "removeStationaryCellPositions_1", [l_occupy_list])
        let l_surround_list = jr.call(jr.get_inherited(this, "BuildingLayer", "geographicMapCellPositionAreaBase"), "getSurroundingGeographicMapCellPositionList_0", [])
        jr.call(jr.call_static("VisibleCellPositionsSingleton", "getInstance_0", []), "removeStationaryCellPositions_1", [l_surround_list])
    jr.JNull
}

fn c1_m39__setdestroyed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_destroyed] = jargs
        jr.call_super("AdvancedRTSGameLayer", this, "setDestroyed_1", [l_destroyed])
        case jr.truth(jr.call_inherited(this, "BuildingLayer", "isDestroyed_0", [])) {
            True -> {
            jr.call(jr.call_static("DropCellPositionHistory", "getInstance_0", []), "removeAll_1", [this])
            jr.call(jr.call_static("TrackingEventHandler", "getInstance_0", []), "removeListener_1", [this])
            case jr.truth(jr.get_field(this, "local")) {
                True -> {
                jr.call(this, "removeVisibility_0", [])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.not(jr.call(jr.call_inherited(this, "BuildingLayer", "getHealthInterface_0", []), "isAlive_0", []))) {
                True -> {
                let l_damage = jr.as_i(jr.call(jr.call_inherited(this, "BuildingLayer", "getHealthInterface_0", []), "getMaxHealth_0", []))
                case jr.truth(jr.gt(l_damage, jr.JInt(10))) {
                    True -> {
                    jr.call(jr.call_static("SecondaryPlayerQueueFactory", "getInstance_0", []), "add_1", [jr.call_static("ExplosionBasicSound", "getInstance_0", [])])
                    case jr.truth(jr.lt(l_damage, jr.JInt(100))) {
                        True -> {
                        jr.call(jr.get_inherited(this, "BuildingLayer", "shakeListener"), "onSmallShakeEvent_0", [])
                        jr.call(jr.get_inherited(this, "BuildingLayer", "vibration"), "vibrate_3", [jr.get_inherited(this, "BuildingLayer", "duration"), jr.JInt(0), jr.JInt(0)])
                        Nil
                    }
                        False -> case jr.truth(jr.lt(l_damage, jr.JInt(1000))) {
                        True -> {
                        jr.call(jr.get_inherited(this, "BuildingLayer", "shakeListener"), "onMediumShakeEvent_0", [])
                        jr.call(jr.get_inherited(this, "BuildingLayer", "vibration"), "vibrate_3", [jr.mul(jr.get_inherited(this, "BuildingLayer", "duration"), jr.JInt(2)), jr.JInt(0), jr.JInt(0)])
                        Nil
                    }
                        False -> case jr.truth(jr.lt(l_damage, jr.JInt(3000))) {
                        True -> {
                        jr.call(jr.get_inherited(this, "BuildingLayer", "shakeListener"), "onLargeShakeEvent_0", [])
                        jr.call(jr.get_inherited(this, "BuildingLayer", "vibration"), "vibrate_3", [jr.mul(jr.get_inherited(this, "BuildingLayer", "duration"), jr.JInt(4)), jr.JInt(0), jr.JInt(0)])
                        Nil
                    }
                        False -> Nil
                    }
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
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m40__createhudpaintable(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_building_info_hud_paintable = jr.call_static("BuildingInfoHudPaintable", "getInstance_0", [])
        jr.call(l_building_info_hud_paintable, "setBasicColorP_1", [jr.call(jr.get_inherited(this, "BuildingLayer", "allBinaryGameLayerManagerP"), "getForegroundBasicColor_0", [])])
        jr.call(l_building_info_hud_paintable, "setRtsLayer_1", [this])
    l_building_info_hud_paintable
}

fn c1_m41__gethudpaintable(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_building_info_hud_paintable = jr.call_static("BuildingInfoHudPaintable", "getInstance_0", [])
    l_building_info_hud_paintable
}

fn c1_m42__gettype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call_static("BuildingLayer", "getStaticType_0", []))
}

fn c1_m43__getstatictype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(2))
}

fn c1_m44__getrotationanimationinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call_super("AdvancedRTSGameLayer", this, "getRotationAnimationInterface_0", [])
}

fn c1_m45__setframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
        jr.call_super("AdvancedRTSGameLayer", this, "setFrame_1", [l_index])
    jr.JNull
}

fn c1_jinit11(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_remote_info, l_building_properties_factory, l_advanced_r_t_s_properties, l_group_interface, l_root_name, l_name, l_health_interface, l_rts_form_input, l_animation_interface_factory_interface, l_empty_animation_interface_factory_interface, l_base_animation_interface_factory_interface, l_build_animation_interface_factory_interface, l_verticle_build_animation_interface_factory_interface, l_procedural_animation_interface_factory_interface, l_rectangle, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.super_init("AdvancedRTSGameLayer", this, [l_remote_info, jr.get_static("NullPathFindingLayer", "NULL_PATH_FINDING_LAYER"), l_advanced_r_t_s_properties, l_group_interface, l_root_name, l_name, l_health_interface, l_rts_form_input, l_animation_interface_factory_interface, l_empty_animation_interface_factory_interface, l_base_animation_interface_factory_interface, l_build_animation_interface_factory_interface, l_verticle_build_animation_interface_factory_interface, l_procedural_animation_interface_factory_interface, l_rectangle, l_x, l_y, jr.new("TileLayerPositionIntoViewPosition", [])])
        c1_jfields(this)
        jr.call_inherited(this, "BuildingLayer", "setCollidableInferface_1", [jr.new("CollidableRTSBehavior", [jr.JBool(True)])])
        jr.call(jr.call_inherited(this, "BuildingLayer", "getWaypointBehavior_0", []), "setWaypoint_1", [jr.new("Waypoint", [this, jr.call_static("SelectSound", "getInstance_0", [])])])
        jr.set_field(this, "damageFloaters", jr.call(l_building_properties_factory, "getDamageFloaters_1", [this]))
        jr.set_field(this, "damageFloatersPaintableInterface", jr.get_field(l_building_properties_factory, "damageFloatersPaintableInterface"))
        jr.set_field(this, "healthBar", jr.call(l_building_properties_factory, "getHealthBar_1", [this]))
        jr.set_field(this, "pathsHashtable", jr.call(l_building_properties_factory, "getHashtable_0", []))
        jr.call_inherited(this, "BuildingLayer", "setMaxLevel_1", [jr.JInt(30)])
        jr.call(this, "setProductivity_1", [jr.JInt(1)])
        jr.call(this, "setEfficiency_1", [jr.call(this, "calculateEfficiency_0", [])])
        jr.set_field(this, "efficiencyPerLevel", jr.as_i(jr.call(l_building_properties_factory, "getEfficiencyPerLevel_1", [this])))
        jr.set_field(this, "efficiency", jr.as_i(jr.get_field(this, "efficiencyPerLevel")))
        jr.call(this, "generateMoveOutOfBuildAreaPaths_0", [])
        jr.set_field(this, "trackingEvent", jr.call(l_building_properties_factory, "getTrackingEvent_1", [this]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BuildingLayer",
        "org.allbinary.game.layer.building.BuildingLayer",
        "AdvancedRTSGameLayer",
        ["RotationAnimationInterfaceCompositeInterface", "TrackingEventListenerInterface"],
        False,
        [#("buildingLevelCost", jr.JInt(0)), #("productivity", jr.JInt(0)), #("efficiency", jr.JInt(0)), #("efficiencyPerLevel", jr.JInt(0)), #("trackingEvent", jr.JNull), #("damageFloaters", jr.JNull), #("damageFloatersPaintableInterface", jr.JNull), #("healthBar", jr.JNull), #("pathsHashtable", jr.JNull), #("local", jr.JBool(False)), #("timeDelayHelper", jr.JNull)],
        [],
        [
            jr.Method("createSimulated_0", [], True, c1_m1__createsimulated), 
            jr.Method("initVisibility_1", ["RTSPlayerLayerInterface"], False, c1_m13__initvisibility), 
            jr.Method("construct_1", ["RTSPlayerLayerInterface"], False, c1_m14__construct), 
            jr.Method("onMovement_1", ["TrackingEvent"], False, c1_m15__onmovement), 
            jr.Method("processBuiltTick_1", ["AllBinaryLayerManager"], False, c1_m17__processbuilttick), 
            jr.Method("calculateEfficiency_0", [], False, c1_m18__calculateefficiency), 
            jr.Method("getCost_0", [], False, c1_m19__getcost), 
            jr.Method("getDowngradeCost_0", [], False, c1_m20__getdowngradecost), 
            jr.Method("getUpgradeCost_0", [], False, c1_m21__getupgradecost), 
            jr.Method("downgrade_0", [], False, c1_m22__downgrade), 
            jr.Method("upgrade_0", [], False, c1_m23__upgrade), 
            jr.Method("getBuildingLevelCost_0", [], False, c1_m24__getbuildinglevelcost), 
            jr.Method("setBuildingLevelCost_1", ["int"], False, c1_m25__setbuildinglevelcost), 
            jr.Method("getProductivity_0", [], False, c1_m26__getproductivity), 
            jr.Method("setProductivity_1", ["int"], False, c1_m27__setproductivity), 
            jr.Method("getEfficiency_0", [], False, c1_m28__getefficiency), 
            jr.Method("setEfficiency_1", ["int"], False, c1_m29__setefficiency), 
            jr.Method("generateMoveOutOfBuildAreaPaths_0", [], False, c1_m30__generatemoveoutofbuildareapaths), 
            jr.Method("getMoveOutOfBuildAreaPath_1", ["GeographicMapCellPosition"], False, c1_m31__getmoveoutofbuildareapath), 
            jr.Method("getEndGeographicMapCellPositionList_0", [], False, c1_m32__getendgeographicmapcellpositionlist), 
            jr.Method("shouldHandleStartSameAsEnd_0", [], False, c1_m33__shouldhandlestartsameasend), 
            jr.Method("paint_1", ["Graphics"], False, c1_m34__paint), 
            jr.Method("damage_2", ["int", "int"], False, c1_m35__damage), 
            jr.Method("getDamage_1", ["int"], False, c1_m36__getdamage), 
            jr.Method("addVisibility_0", [], False, c1_m37__addvisibility), 
            jr.Method("removeVisibility_0", [], False, c1_m38__removevisibility), 
            jr.Method("setDestroyed_1", ["boolean"], False, c1_m39__setdestroyed), 
            jr.Method("createHudPaintable_0", [], False, c1_m40__createhudpaintable), 
            jr.Method("getHudPaintable_0", [], False, c1_m41__gethudpaintable), 
            jr.Method("getType_0", [], False, c1_m42__gettype), 
            jr.Method("getStaticType_0", [], True, c1_m43__getstatictype), 
            jr.Method("getRotationAnimationInterface_0", [], False, c1_m44__getrotationanimationinterface), 
            jr.Method("setFrame_1", ["int"], False, c1_m45__setframe), 
            jr.Method("jinit_17", ["RemoteInfo", "BuildingPropertiesFactory", "AdvancedRTSProperties", "GameGroupArr", "String", "String", "Health", "RTSFormInput", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "ProceduralAnimationInterfaceFactoryInterface", "GameRectangle", "int", "int"], False, c1_jinit11)],
        c1_jfields,
        c1_jclinit,
    )
}

