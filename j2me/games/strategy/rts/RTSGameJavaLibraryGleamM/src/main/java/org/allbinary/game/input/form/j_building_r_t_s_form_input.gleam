// Generated Code Do Not Modify
// package org.allbinary.game.input.form
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BuildingRTSFormInput

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "dropCellPositionHistory", jr.call_static("DropCellPositionHistory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m13__setallbinarygamelayermanager(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager] = jargs
        jr.call_super("RTSFormInput", this, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
        let l_geographic_map_composite_interface = l_all_binary_game_layer_manager
        let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
        jr.call(jr.get_field(this, "buildOnPathGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
        jr.call(jr.get_field(this, "spotTakenGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
        jr.call(jr.get_field(this, "selectBuildSpotGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
        jr.call(jr.get_field(this, "roadCollisionGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
        jr.call(jr.get_field(this, "noMoneyGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
        jr.call(jr.get_field(this, "buildingCollisionGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
        jr.call(jr.get_field(this, "structureToCloseCollisionGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
        jr.call(jr.get_field(this, "buildingGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
        jr.call(jr.get_field(this, "mapEdgeGameNotificationEvent"), "setBasicColorP_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
    jr.JNull
}

fn c1_m14__processgamespecific(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_item, l_item_index] = jargs
    let l_item_index = jr.as_i(l_item_index)
        jr.call_super("RTSFormInput", this, "process_1", [l_layer_manager])
        jr.call(this, "buildFromMotionInput_4", [l_rts_player_layer_interface, l_layer_manager, l_item, l_item_index])
    jr.JNull
}

fn c1_m15__ispositionblocked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "dropCellPositionHistory"), "isCellPositionWithDrop_1", [jr.call_inherited(this, "BuildingRTSFormInput", "getSelectedGeographicCellPosition_0", [])])
}

fn c1_m16__isdemolocked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_item] = jargs
    jr.method(fn() {
            let l_factory_item = l_item
            let l_layer_interface_factory_interface = jr.call(l_factory_item, "getLayerInterfaceFactoryInterface_0", [])
            case jr.truth(case jr.truth(jr.call(jr.call_static("LockedUtil", "getInstance_0", []), "isLocked_0", [])) { True -> jr.call(l_layer_interface_factory_interface, "isDemoLocked_0", []) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(False))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m17__buildfrommotioninput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_player_layer_interface, l_layer_manager, l_item, l_item_index] = jargs
    let l_item_index = jr.as_i(l_item_index)
    jr.method(fn() {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_inherited(this, "BuildingRTSFormInput", "logUtil"), "putF_3", [jr.get_field(l_common_strings, "START"), this, jr.JStr("buildFromMotionInput")])
            case jr.truth(jr.eq(l_layer_manager, jr.JNull)) {
            True -> {
            jr.throw(jr.new("RuntimeException", []))
            Nil
        }
            False -> Nil
        }
            let l_geographic_map_composite_interface = l_layer_manager
            let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
            case jr.truth(jr.call(this, "isDemoLocked_1", [l_item])) {
            True -> {
            jr.call(l_rts_player_layer_interface, "add_1", [jr.call_static("ErrorSound", "getInstance_0", [])])
            jr.call(jr.call_static("LockedFeatureNotificationUtil", "getInstance_0", []), "fireWithColor_1", [jr.call(l_geographic_map_interface, "getForegroundBasicColor_0", [])])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_geographic_map_cell_position = jr.call_inherited(this, "BuildingRTSFormInput", "getSelectedGeographicCellPosition_0", [])
            case jr.truth(jr.ne(l_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) {
            True -> {
            case jr.truth(jr.not(jr.call(this, "isPositionBlocked_0", []))) {
                True -> {
                let l_geographic_map_cell_type = jr.call(l_geographic_map_interface, "getCellTypeAt_1", [l_geographic_map_cell_position])
                let l_race_track_geographic_map_cell_type_factory = jr.call(l_geographic_map_interface, "getGeographicMapCellTypeFactory_0", [])
                case jr.truth(jr.not(jr.call(l_race_track_geographic_map_cell_type_factory, "isPath_1", [l_geographic_map_cell_type]))) {
                    True -> {
                    case jr.truth(jr.eq(jr.aget(jr.get_inherited(this, "BuildingRTSFormInput", "newUnconstructedRTSLayerInterfaceArray"), l_item_index), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))) {
                        True -> {
                        jr.aset(jr.get_inherited(this, "BuildingRTSFormInput", "newUnconstructedRTSLayerInterfaceArray"), l_item_index, jr.call_inherited(this, "BuildingRTSFormInput", "getInstance_3", [l_layer_manager, l_item, l_geographic_map_cell_position]))
                        Nil
                    }
                        False -> {
                        let l_positioned_layer = jr.aget(jr.get_inherited(this, "BuildingRTSFormInput", "newUnconstructedRTSLayerInterfaceArray"), l_item_index)
                        let l_cell_point = jr.call(l_geographic_map_cell_position, "getPoint_0", [])
                        jr.call(l_positioned_layer, "setPosition_3", [jr.call(l_cell_point, "getX_0", []), jr.call(l_cell_point, "getY_0", []), jr.call(l_cell_point, "getZ_0", [])])
                        jr.call(jr.get_field(l_positioned_layer, "geographicMapCellPositionAreaBase"), "update_1", [l_geographic_map_interface])
                        Nil
                    }
                    }
                    let l_rts_layer = jr.aget(jr.get_inherited(this, "BuildingRTSFormInput", "newUnconstructedRTSLayerInterfaceArray"), l_item_index)
                    jr.call(this, "attemptBuild_4", [l_rts_player_layer_interface, l_layer_manager, l_rts_layer, l_item_index])
                    Nil
                }
                    False -> {
                    jr.call(l_rts_player_layer_interface, "add_1", [jr.call_static("ErrorSound", "getInstance_0", [])])
                    case jr.truth(jr.not(jr.call(l_rts_player_layer_interface, "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
                        True -> {
                        jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "buildOnPathGameNotificationEvent")])
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                }
                Nil
            }
                False -> {
                jr.call(l_rts_player_layer_interface, "add_1", [jr.call_static("ErrorSound", "getInstance_0", [])])
                case jr.truth(jr.not(jr.call(l_rts_player_layer_interface, "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
                    True -> {
                    jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "spotTakenGameNotificationEvent")])
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
            }
            Nil
        }
            False -> {
            jr.call(l_rts_player_layer_interface, "add_1", [jr.call_static("ErrorSound", "getInstance_0", [])])
            case jr.truth(jr.not(jr.call(l_rts_player_layer_interface, "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
                True -> {
                jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "selectBuildSpotGameNotificationEvent")])
                Nil
            }
                False -> Nil
            }
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m18__attemptbuild(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_player_layer_interface, l_layer_manager, l_layer_interface, l_item_index] = jargs
    let l_item_index = jr.as_i(l_item_index)
    jr.method(fn() {
            jr.call(jr.get_inherited(this, "BuildingRTSFormInput", "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("Layer: ")]), "append_1", [jr.call(jr.call_static("StringUtil", "getInstance_0", []), "toString_1", [l_layer_interface])]), "toString_0", []), this, jr.JStr("attemptBuild")])
            let l_geographic_map_cell_position_area = jr.get_field(l_layer_interface, "geographicMapCellPositionAreaBase")
            let l_occupy_list = jr.call(l_geographic_map_cell_position_area, "getOccupyingGeographicMapCellPositionList_0", [])
            case jr.truth(jr.not(jr.call(this, "isBuildAttemptValid_2", [l_rts_player_layer_interface, l_layer_interface]))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_geographic_map_cell_type = jr.cell(jr.JNull)
            {
            let l_index = jr.cell(jr.as_i(jr.sub(jr.call(l_occupy_list, "size_0", []), jr.JInt(1))))
            jr.for_simple(fn() { jr.ge(jr.get(l_index), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, True) Nil }, fn() {
            let l_geographic_map_composite_interface = l_layer_manager
            let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
            jr.set(l_geographic_map_cell_type, jr.call(l_geographic_map_interface, "getCellTypeAt_1", [jr.call(l_occupy_list, "get_1", [jr.get(l_index)])]))
            let l_race_track_geographic_map_cell_type_factory = jr.call(l_geographic_map_interface, "getGeographicMapCellTypeFactory_0", [])
            case jr.truth(jr.call(l_race_track_geographic_map_cell_type_factory, "isPath_1", [jr.get(l_geographic_map_cell_type)])) {
                True -> {
                jr.call(l_rts_player_layer_interface, "add_1", [jr.call_static("ErrorSound", "getInstance_0", [])])
                case jr.truth(jr.not(jr.call(l_rts_player_layer_interface, "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
                    True -> {
                    jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "roadCollisionGameNotificationEvent")])
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            let l_cost = jr.as_i(jr.call(l_layer_interface, "getCost_0", []))
            let l_capital = jr.call(l_rts_player_layer_interface, "getCapital_0", [])
            let l_string_buffer = jr.new("StringMaker", [])
            jr.call(l_string_buffer, "append_1", [jr.JStr("Trying to Build: ")])
            jr.call(l_string_buffer, "append_1", [jr.call(l_layer_interface, "getName_0", [])])
            jr.call(l_string_buffer, "append_1", [jr.JStr(" for: $")])
            jr.call(l_string_buffer, "appendint_1", [l_cost])
            jr.call(l_string_buffer, "append_1", [jr.JStr(" with ")])
            jr.call(l_string_buffer, "appendint_1", [jr.to_i(jr.call(l_capital, "getTotalMoney_0", []))])
            jr.call(jr.get_inherited(this, "BuildingRTSFormInput", "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("attemptBuild")])
            case jr.truth(jr.le(l_cost, jr.call(l_capital, "getTotalMoney_0", []))) {
            True -> {
            jr.call(l_layer_interface, "construct_1", [l_rts_player_layer_interface])
            jr.aset(jr.get_inherited(this, "BuildingRTSFormInput", "newUnconstructedRTSLayerInterfaceArray"), l_item_index, jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
            jr.call(l_capital, "removeMoney_1", [l_cost])
            jr.call(this, "add_3", [l_rts_player_layer_interface, l_layer_manager, l_layer_interface])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            jr.call(l_rts_player_layer_interface, "add_1", [jr.call_static("ErrorSound", "getInstance_0", [])])
            case jr.truth(jr.not(jr.call(l_rts_player_layer_interface, "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
                True -> {
                jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "noMoneyGameNotificationEvent")])
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.JBool(False))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m19__isbuildattemptvalid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_player_layer_interface, l_layer_interface] = jargs
    jr.method(fn() {
            let l_geographic_map_cell_position_area = jr.get_field(l_layer_interface, "geographicMapCellPositionAreaBase")
            let l_occupy_list = jr.call(l_geographic_map_cell_position_area, "getOccupyingGeographicMapCellPositionList_0", [])
            case jr.truth(jr.call(jr.get_field(this, "dropCellPositionHistory"), "anyCellPositionWithDrop_1", [l_occupy_list])) {
            True -> {
            jr.call(l_rts_player_layer_interface, "add_1", [jr.call_static("ErrorSound", "getInstance_0", [])])
            case jr.truth(jr.not(jr.call(l_rts_player_layer_interface, "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
                True -> {
                jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "buildingCollisionGameNotificationEvent")])
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.get_field(this, "isUnitProducer")) { True -> jr.call(jr.get_field(this, "dropCellPositionHistory"), "anyCellPositionWithDrop_1", [jr.call(l_geographic_map_cell_position_area, "getSurroundingGeographicMapCellPositionList_0", [])]) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_rts_player_layer_interface, "add_1", [jr.call_static("ErrorSound", "getInstance_0", [])])
            case jr.truth(jr.not(jr.call(l_rts_player_layer_interface, "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
                True -> {
                jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "structureToCloseCollisionGameNotificationEvent")])
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> {
            case jr.truth(jr.call(this, "isSurroundingCellsOffMap_1", [l_layer_interface])) {
                True -> {
                jr.call(l_rts_player_layer_interface, "add_1", [jr.call_static("ErrorSound", "getInstance_0", [])])
                case jr.truth(jr.not(jr.call(l_rts_player_layer_interface, "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
                    True -> {
                    jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "mapEdgeGameNotificationEvent")])
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            Nil
        }
        }
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m20__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_player_layer_interface, l_layer_manager, l_layer_interface] = jargs
        let l_geographic_map_cell_position_area = jr.get_field(l_layer_interface, "geographicMapCellPositionAreaBase")
        let l_occupy_list = jr.call(l_geographic_map_cell_position_area, "getOccupyingGeographicMapCellPositionList_0", [])
        jr.call(jr.get_field(this, "dropCellPositionHistory"), "addAll_2", [l_occupy_list, l_layer_interface])
        let l_rts_player_game_input = jr.call(l_rts_player_layer_interface, "getPlayerGameInput_0", [])
        jr.call(l_rts_player_game_input, "setSelectedRTSLayer_2", [l_layer_interface, jr.call_inherited(this, "BuildingRTSFormInput", "getSelectedGeographicCellPosition_0", [])])
        jr.call(l_layer_manager, "append_1", [l_layer_interface])
        jr.call(l_rts_player_layer_interface, "add_1", [jr.call_static("BuildingSound", "getInstance_0", [])])
        case jr.truth(jr.not(jr.call(l_rts_player_layer_interface, "implmentsArtificialIntelligenceCompositeInterface_0", []))) {
            True -> {
            jr.call(jr.call_static("GameNotificationEventHandler", "getInstance_0", []), "fireEvent_1", [jr.get_field(this, "buildingGameNotificationEvent")])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m21__issurroundingcellsoffmap(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_interface] = jargs
    jr.method(fn() {
            let l_geographic_map_cell_position_area = jr.get_field(l_layer_interface, "geographicMapCellPositionAreaBase")
            let l_occupy_list = jr.call(l_geographic_map_cell_position_area, "getOccupyingGeographicMapCellPositionList_0", [])
            let l_surround_list = jr.call(l_geographic_map_cell_position_area, "getSurroundingGeographicMapCellPositionList_0", [])
            let l_occupy_size = jr.as_i(jr.call(l_occupy_list, "size_0", []))
            let l_surround_size = jr.as_i(jr.call(l_surround_list, "size_0", []))
            let l_string_buffer = jr.new("StringMaker", [])
            jr.call(l_string_buffer, "append_1", [jr.JStr("occupySize: ")])
            jr.call(l_string_buffer, "appendint_1", [l_occupy_size])
            jr.call(l_string_buffer, "append_1", [jr.JStr(" surroundSize: ")])
            jr.call(l_string_buffer, "appendint_1", [l_surround_size])
            jr.call(l_string_buffer, "append_1", [jr.JStr(" surroundList: ")])
            jr.call(l_string_buffer, "append_1", [jr.call(jr.call_static("StringUtil", "getInstance_0", []), "toString_1", [l_surround_list])])
            jr.call(jr.get_inherited(this, "BuildingRTSFormInput", "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.JStr("isSurroundingCellsOffMap")])
            let l_is_surround_off_map = jr.cell(jr.JBool(False))
            case jr.truth(case jr.truth(jr.eq(l_occupy_size, jr.JInt(1))) { True -> jr.ne(l_surround_size, jr.JInt(8)) False -> jr.JBool(False) }) {
            True -> {
            jr.set(l_is_surround_off_map, jr.JBool(True))
            Nil
        }
            False -> case jr.truth(case jr.truth(jr.eq(l_occupy_size, jr.JInt(4))) { True -> jr.ne(l_surround_size, jr.JInt(12)) False -> jr.JBool(False) }) {
            True -> {
            jr.set(l_is_surround_off_map, jr.JBool(True))
            Nil
        }
            False -> Nil
        }
        }
            case jr.truth(case jr.truth(jr.eq(l_occupy_size, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.get(l_is_surround_off_map) }) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(False))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_group_interface, l_is_unit_producer] = jargs
        jr.super_init("RTSFormInput", this, [l_group_interface])
        c1_jfields(this)
        jr.set_field(this, "isUnitProducer", l_is_unit_producer)
        let l_small_integer_singleton_factory = jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", [])
        let l_basic_color_factory = jr.call_static("BasicColorFactory", "getInstance_0", [])
        jr.set_field(this, "buildOnPathGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "BUILD_ON_PATH"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "PINK"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
        jr.set_field(this, "spotTakenGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "SPOT_TAKEN"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "PINK"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
        jr.set_field(this, "selectBuildSpotGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "SELECT_BUILD_SPOT"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "PINK"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
        jr.set_field(this, "roadCollisionGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "ROAD_COLLISION"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "PINK"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
        jr.set_field(this, "noMoneyGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "NO_MONEY"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "PINK"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
        jr.set_field(this, "buildingCollisionGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "BUILDING_COLLISION"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "PINK"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
        jr.set_field(this, "structureToCloseCollisionGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "STRUCTURE_TO_CLOSE"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "PINK"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
        jr.set_field(this, "buildingGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "BUILDING"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "PINK"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
        jr.set_field(this, "mapEdgeGameNotificationEvent", jr.new("GameNotificationEvent", [this, jr.get_field(jr.call_static("RTSGameStrings", "getInstance_0", []), "MAP_EDGE"), jr.call(l_small_integer_singleton_factory, "getAt_1", [jr.JInt(2)]), jr.get_field(l_basic_color_factory, "PINK"), jr.get_field(jr.call_static("BooleanFactory", "getInstance_0", []), "FALSE")]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BuildingRTSFormInput",
        "org.allbinary.game.input.form.BuildingRTSFormInput",
        "RTSFormInput",
        [],
        False,
        [#("isUnitProducer", jr.JBool(False)), #("buildOnPathGameNotificationEvent", jr.JNull), #("spotTakenGameNotificationEvent", jr.JNull), #("selectBuildSpotGameNotificationEvent", jr.JNull), #("roadCollisionGameNotificationEvent", jr.JNull), #("noMoneyGameNotificationEvent", jr.JNull), #("buildingCollisionGameNotificationEvent", jr.JNull), #("structureToCloseCollisionGameNotificationEvent", jr.JNull), #("buildingGameNotificationEvent", jr.JNull), #("mapEdgeGameNotificationEvent", jr.JNull), #("dropCellPositionHistory", jr.JNull)],
        [],
        [
            jr.Method("setAllBinaryGameLayerManager_1", ["AllBinaryGameLayerManager"], False, c1_m13__setallbinarygamelayermanager), 
            jr.Method("processGameSpecific_5", ["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "ABCustomItem", "int"], False, c1_m14__processgamespecific), 
            jr.Method("isPositionBlocked_0", [], False, c1_m15__ispositionblocked), 
            jr.Method("isDemoLocked_1", ["ABCustomItem"], False, c1_m16__isdemolocked), 
            jr.Method("buildFromMotionInput_4", ["RTSPlayerLayerInterface", "AllBinaryLayerManager", "ABCustomItem", "int"], False, c1_m17__buildfrommotioninput), 
            jr.Method("attemptBuild_4", ["RTSPlayerLayerInterface", "AllBinaryLayerManager", "RTSLayer", "int"], False, c1_m18__attemptbuild), 
            jr.Method("isBuildAttemptValid_2", ["RTSPlayerLayerInterface", "RTSLayer"], False, c1_m19__isbuildattemptvalid), 
            jr.Method("add_3", ["RTSPlayerLayerInterface", "AllBinaryLayerManager", "RTSLayer"], False, c1_m20__add), 
            jr.Method("isSurroundingCellsOffMap_1", ["RTSLayer"], False, c1_m21__issurroundingcellsoffmap), 
            jr.Method("jinit_2", ["GameGroupArr", "boolean"], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

