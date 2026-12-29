// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RTSLayer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "debug", jr.JBool(True))
    jr.set_field(this, "showMoreCaptionStates", jr.get_field(this, "debug"))
    jr.set_field(this, "inputProcessorArray", jr.new_array("L", 1, [jr.get_field(jr.call_static("InputFactory", "getInstance_0", []), "MAX")]))
    jr.set_field(this, "rtsLayer2LogHelper", jr.call_static("RTSLayer2LogHelper", "getInstance_0", []))
    jr.set_field(this, "waypointLogHelperP", jr.call_static("WaypointLogHelper", "getInstance_0", []))
    jr.set_field(this, "waypoint2LogHelperP", jr.call_static("Waypoint2LogHelper", "getInstance_0", []))
    jr.set_field(this, "waypointRunnableLogHelperP", jr.call_static("WaypointRunnableLogHelper", "getInstance_0", []))
    jr.set_field(this, "buildFrameTimeHelper", jr.new("TimeDelayHelper", [jr.JInt(50)]))
    jr.set_field(this, "fireTimeHelper", jr.new("TimeDelayHelper", [jr.JInt(700)]))
    jr.set_field(this, "hashtable", jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", []))
    jr.set_field(this, "BUILD_VALUE", jr.as_i(jr.JInt(63)))
    jr.set_field(this, "healthInterface", jr.get_static("Health", "NULL_HEALTH"))
    jr.set_field(this, "level", jr.as_i(jr.JInt(1)))
    jr.set_field(this, "maxLevel", jr.as_i(jr.JInt(1)))
    jr.set_field(this, "hackVerticleBuild", jr.as_i(jr.get_field(this, "BUILD_VALUE")))
    jr.set_field(this, "slightAngle", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "destroyed", jr.JBool(False))
    jr.set_field(this, "selected", jr.JBool(False))
    jr.set_field(this, "rtsLayerUtil", jr.call_static("RTSLayerUtil", "getInstance_0", []))
    jr.set_field(this, "layerDistanceUtil", jr.call_static("LayerDistanceUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__createsimulatedinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_remote_info] = jargs
        let l_null_animation_interface_factory_interface = jr.call_static("NullAnimationFactory", "getFactoryInstance_0", [])
        let l_null_indexed_animation_interface_factory_interface = jr.call_static("NullIndexedAnimationFactory", "getFactoryInstance_0", [])
    jr.new("RTSLayer", [jr.get_static("RemoteInfo", "REMOTE_INFO"), jr.get_field(jr.call_static("GroupFactory", "getInstance_0", []), "NULL_GROUP_ARRAY"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), jr.get_static("Health", "NULL_HEALTH"), jr.call_static("NullRTSFormInputFactory", "getInstance_0", []), l_null_animation_interface_factory_interface, l_null_indexed_animation_interface_factory_interface, l_null_animation_interface_factory_interface, l_null_animation_interface_factory_interface, l_null_indexed_animation_interface_factory_interface, jr.call_static("NullIndexedAnimationFactory", "getFactoryInstance_0", []), jr.get_static("RectangleFactory", "SINGLETON"), jr.JInt(0), jr.JInt(0), jr.new("TileLayerPositionIntoViewPosition", [])])
}

fn c1_m40__setallbinarygamelayermanager(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager] = jargs
        jr.call_super("MultiPlayerGameLayer", this, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
        let l_geographic_map_composite_interface = jr.get_inherited(this, "RTSLayer", "allBinaryGameLayerManagerP")
        let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
        let l_tiled_layer = jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", [])
        let l_view_position2 = jr.call_inherited(this, "RTSLayer", "getViewPosition_0", [])
        jr.call(l_view_position2, "setTiledLayer_1", [l_tiled_layer])
        jr.call(this, "updateWaypointBehavior_1", [l_geographic_map_interface])
    jr.JNull
}

fn c1_m41__updatewaypointbehavior(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface] = jargs
        jr.call(jr.get_field(this, "geographicMapCellPositionAreaBase"), "update_1", [l_geographic_map_interface])
    jr.JNull
}

fn c1_m42__construct(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_player_layer_interface] = jargs
        jr.call(jr.call_static("ViewPositionEventHandler", "getInstance_0", []), "addListener_1", [this])
        jr.set_field(this, "animationInterface", jr.get_field(this, "buildAnimationInterface"))
        jr.set_field(this, "hackVerticleBuild", jr.as_i(jr.JInt(0)))
    jr.JNull
}

fn c1_m43__select(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "rangeAnimation", jr.get_field(this, "initRangeAnimation"))
        jr.set_field(this, "sensorRangeAnimation", jr.get_field(this, "initSensorRangeAnimation"))
        jr.call(this, "setSelected_1", [jr.JBool(True)])
    jr.JNull
}

fn c1_m44__deselect(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_animation = jr.call(jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), "getInstance_1", [jr.JInt(0)])
        jr.set_field(this, "rangeAnimation", l_animation)
        jr.set_field(this, "sensorRangeAnimation", l_animation)
        jr.call(this, "setSelected_1", [jr.JBool(False)])
    jr.JNull
}

fn c1_m45__setselected(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_selected] = jargs
        jr.set_field(this, "selected", l_selected)
    jr.JNull
}

fn c1_m46__isselected(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "selected")
}

fn c1_m47__getpercentcomplete(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "percentCompleteP"))
}

fn c1_m48__getscrollselectionform(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call_static("ScrollSelectionForm", "getNullScrollSelectionForm_0", [])
}

fn c1_m49__initinputprocessors(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_static("GameInputProcessorUtil", "init_1", [jr.get_field(this, "inputProcessorArray")])
    jr.JNull
}

fn c1_m50__processbuilttick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_layer_manager] = jargs
        jr.set_field(this, "animationInterface", jr.get_field(this, "indexedButShouldBeRotationAnimationInterface"))
    jr.JNull
}

fn c1_m51__processtick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_layer_manager] = jargs
        jr.try_catch(fn() {
            case jr.truth(jr.call(this, "isCompleted_0", [])) {
                True -> {
                jr.call(this, "processBuiltTick_1", [l_all_binary_layer_manager])
                Nil
            }
                False -> {
                jr.call(this, "build_0", [])
                Nil
            }
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "RTSLayer", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "RTSLayer", "commonStrings"), "EXCEPTION"), this, jr.JStr("processTick"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m52__processinput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_manager] = jargs
    jr.JNull
}

fn c1_m53__reload(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m54__onmovement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tracking_event] = jargs
    jr.JNull
}

fn c1_m55__onmovementfound(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tracking_event] = jargs
    jr.JNull
}

fn c1_m56__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call_super("MultiPlayerGameLayer", this, "paintFirst_1", [l_graphics])
        let l_view_position = jr.call_inherited(this, "RTSLayer", "getViewPosition_0", [])
        let l_view_x = jr.as_i(jr.call(l_view_position, "getX_0", []))
        let l_view_y = jr.as_i(jr.call(l_view_position, "getY_0", []))
        jr.call(jr.call(this, "getAnimationInterface_0", []), "paintXY_3", [l_graphics, l_view_x, l_view_y])
    jr.JNull
}

fn c1_m57__damage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_damage, l_damage_type] = jargs
    let l_damage = jr.as_i(l_damage)
    let l_damage_type = jr.as_i(l_damage_type)
    jr.JNull
}

fn c1_m58__getsourceid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_static("RTSLayer", "id"))
}

fn c1_m60__downgrade(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "rtsLayerUtil"), "downgrade_1", [this])
    jr.JNull
}

fn c1_m61__upgrade(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "rtsLayerUtil"), "upgrade_1", [this])
    jr.JNull
}

fn c1_m62__iscompleted(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.lt(jr.get_field(this, "hackVerticleBuild"), jr.get_field(this, "BUILD_VALUE"))) {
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

fn c1_m63__build(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.call(jr.get_field(this, "buildFrameTimeHelper"), "isTimeTNT_0", [])) {
            True -> {
            jr.set_field(this, "animationInterface", jr.get_field(this, "buildAnimationInterface"))
            jr.call(jr.get_field(this, "verticleBuildAnimationInterface"), "nextFrame_0", [])
            jr.incr(fn() { jr.get_field(this, "hackVerticleBuild") }, fn(jv) { jr.set_field(this, "hackVerticleBuild", jv) }, 1, True)
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "percentCompleteP", jr.as_i(jr.div(jr.mul(jr.JInt(100), jr.get_field(this, "hackVerticleBuild")), jr.get_field(this, "BUILD_VALUE"))))
        jr.call(jr.call(this, "getHudPaintable_0", []), "updateInfo_0", [])
    jr.JNull
}

fn c1_m64__isselfupgradeable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(True)
}

fn c1_m65__getcost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "rtsLayerUtil"), "getCost_1", [this]))
}

fn c1_m66__getdowngradecost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "rtsLayerUtil"), "getDowngradeCost_1", [this]))
}

fn c1_m67__getupgradecost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "rtsLayerUtil"), "getUpgradeCost_1", [this]))
}

fn c1_m68__isupgradeable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.lt(jr.call(this, "getLevel_0", []), jr.call(this, "getMaxLevel_0", []))) {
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

fn c1_m69__isdowngradeable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.gt(jr.call(this, "getLevel_0", []), jr.JInt(1))) {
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

fn c1_m70__getlevel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "level"))
}

fn c1_m71__setlevel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_level] = jargs
    let l_level = jr.as_i(l_level)
        jr.set_field(this, "level", jr.as_i(l_level))
    jr.JNull
}

fn c1_m72__getverticlebuildanimationinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "verticleBuildAnimationInterface")
}

fn c1_m73__getanimationinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "animationInterface")
}

fn c1_m74__setanimationinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation_interface] = jargs
        jr.set_field(this, "animationInterface", l_animation_interface)
    jr.JNull
}

fn c1_m76__settarget(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_target_game_layer] = jargs
        let l_another_target_distance = jr.as_i(jr.call(jr.get_field(this, "layerDistanceUtil"), "getDistance_2", [this, l_target_game_layer]))
        let l_waypoint_behavior_base = jr.call(this, "getWaypointBehavior_0", [])
        jr.call(l_waypoint_behavior_base, "setTargetWithDistance_2", [l_target_game_layer, l_another_target_distance])
    jr.JNull
}

fn c1_m77__createhudpaintable(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m78__gethudpaintable(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m79__getmaxlevel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "maxLevel"))
}

fn c1_m80__setmaxlevel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_max_level] = jargs
    let l_max_level = jr.as_i(l_max_level)
        jr.set_field(this, "maxLevel", jr.as_i(l_max_level))
    jr.JNull
}

fn c1_m81__gethealthinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "healthInterface")
}

fn c1_m82__sethealthinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_health_interface] = jargs
        jr.set_field(this, "healthInterface", l_health_interface)
    jr.JNull
}

fn c1_m83__getrtsforminput(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "rtsFormInput")
}

fn c1_m84__isdestroyed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "destroyed")
}

fn c1_m85__setdestroyed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_destroyed] = jargs
        jr.set_field(this, "destroyed", l_destroyed)
        case jr.truth(jr.call(this, "isDestroyed_0", [])) {
            True -> {
            jr.call(jr.call_static("DestroyedLayerProcessor", "getInstance_0", []), "add_1", [this])
            jr.call(jr.call_static("ViewPositionEventHandler", "getInstance_0", []), "removeListener_1", [this])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m86__getendgeographicmapcellpositionlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "geographicMapCellPositionAreaBase"), "getOccupyingGeographicMapCellPositionList_0", [])
}

fn c1_m87__getgeographicmapcellpositionarea(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "geographicMapCellPositionAreaBase")
}

fn c1_m88__shouldhandlestartsameasend(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(True)
}

fn c1_m89__handlecost(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer] = jargs
    jr.JNull
}

fn c1_m90__getwaypointbehavior(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m91__getparentlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m92__getrtslayer2loghelper(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "rtsLayer2LogHelper")
}

fn c1_m93__getwaypointloghelper(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "waypointLogHelperP")
}

fn c1_m94__getwaypoint2loghelper(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "waypoint2LogHelperP")
}

fn c1_m95__getwaypointrunnableloghelper(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "waypointRunnableLogHelperP")
}

fn c1_m96__shouldaddwaypointfrombuilding(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(False)
}

fn c1_m97__getcaptionanimationhelper(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m98__isshowmorecaptionstates(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "showMoreCaptionStates")
}

fn c1_m99__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_history, l_geographic_map_cell_position_basic_array_list] = jargs
    jr.JNull
}

fn c1_m100__getcurrentgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m101__gettopleftgeographicmapcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m102__getmoveoutofbuildareapath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m103__setclosestgeographicmapcellhistory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_paths_list] = jargs
    jr.JNull
}

fn c1_m104__teleportto(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
    jr.JNull
}

fn c1_m105__setload(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_resource] = jargs
    let l_resource = jr.as_i(l_resource)
    jr.JNull
}

fn c1_m106__getsurroundinggeographicmapcellpositionlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m107__trackto(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_reason] = jargs
    jr.JNull
}

fn c1_m108__tracktodxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_dx, l_dy] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
    jr.JNull
}

fn c1_m109__iswaypointlistemptyoronlytargets(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(False)
}

fn c1_m110__gettrackingevent(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.throw(jr.new("RuntimeException", []))
    jr.JNull
}

fn c1_m111__buildingchase(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_allbinary_layer, l_cell_position] = jargs
    jr.JBool(False)
}

fn c1_m112__allstop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m113__getminstatictype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(1))
}

fn c1_m114__getmaxstatictype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(4))
}

fn c1_m115__isrtslayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_interface] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.ge(jr.call(l_layer_interface, "getType_0", []), jr.call_static("RTSLayer", "getMinStaticType_0", []))) { True -> jr.le(jr.call(l_layer_interface, "getType_0", []), jr.call_static("RTSLayer", "getMaxStaticType_0", [])) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m116__implmentstickableinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(True)
}

fn c1_m117__implmentsgameinputinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(True)
}

fn c1_m118__getrootname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "rootName")
}

fn c1_m119__getrotationanimationinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "indexedButShouldBeRotationAnimationInterface")
}

fn c1_m120__setframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
        jr.call(jr.call(this, "getRotationAnimationInterface_0", []), "setFrame_1", [l_index])
    jr.JNull
}

fn c1_m121__setrotationanimationinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rotation_animation_interface] = jargs
        jr.set_field(this, "indexedButShouldBeRotationAnimationInterface", l_rotation_animation_interface)
    jr.JNull
}

fn c1_jinit39(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_remote_info, l_group_interface, l_root_name, l_name, l_health_interface, l_rts_form_input, l_animation_interface_factory_interface, l_empty_animation_interface_factory_interface, l_base_animation_interface_factory_interface, l_build_animation_interface_factory_interface, l_verticle_build_animation_interface_factory_interface, l_procedural_animation_interface_factory_interface, l_rectangle, l_x, l_y, l_view_position] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.super_init("MultiPlayerGameLayer", this, [l_remote_info, l_group_interface, l_name, l_rectangle, l_view_position])
        c1_jfields(this)
        jr.call(this, "initInputProcessors_0", [])
        jr.set_field(this, "rootName", l_root_name)
        jr.set_field(this, "healthInterface", l_health_interface)
        jr.set_field(this, "rtsFormInput", l_rts_form_input)
        jr.call_inherited(this, "RTSLayer", "setPosition_3", [l_x, l_y, jr.get_inherited(this, "RTSLayer", "z")])
        jr.set_field(this, "verticleBuildAnimationInterface", jr.call(l_verticle_build_animation_interface_factory_interface, "getInstance_1", [jr.JInt(0)]))
        jr.set_field(this, "buildAnimationInterface", jr.call(l_build_animation_interface_factory_interface, "getInstance_1", [jr.JInt(0)]))
        jr.set_field(this, "baseAnimationInterface", jr.call(l_base_animation_interface_factory_interface, "getInstance_1", [jr.JInt(0)]))
        jr.set_field(this, "emptyAnimationInterface", jr.call(l_empty_animation_interface_factory_interface, "getInstance_1", [jr.JInt(0)]))
        jr.set_field(this, "indexedButShouldBeRotationAnimationInterface", jr.call(l_animation_interface_factory_interface, "getInstance_1", [jr.JInt(0)]))
        jr.set_field(this, "initAnimationInterface", jr.get_field(this, "indexedButShouldBeRotationAnimationInterface"))
        jr.set_field(this, "destroyAnimationInterface", jr.call(l_procedural_animation_interface_factory_interface, "getInstanceAnimation_1", [jr.get_field(this, "indexedButShouldBeRotationAnimationInterface")]))
        let l_animation = jr.call(jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), "getInstance_1", [jr.JInt(0)])
        jr.set_field(this, "rangeAnimation", l_animation)
        jr.set_field(this, "initRangeAnimation", l_animation)
        jr.set_field(this, "sensorRangeAnimation", l_animation)
        jr.set_field(this, "initSensorRangeAnimation", l_animation)
        jr.set_field(this, "animationInterface", jr.get_field(this, "initAnimationInterface"))
        jr.set_field(this, "geographicMapCellPositionAreaBase", jr.new("GeographicMapCellPositionArea", [this]))
    this
}

fn c1_methods_1(tail: List(jr.Method)) -> List(jr.Method) {
    [
            jr.Method("createSimulatedInstance_1", ["RemoteInfo"], True, c1_m1__createsimulatedinstance), 
            jr.Method("setAllBinaryGameLayerManager_1", ["AllBinaryGameLayerManager"], False, c1_m40__setallbinarygamelayermanager), 
            jr.Method("updateWaypointBehavior_1", ["BasicGeographicMap"], False, c1_m41__updatewaypointbehavior), 
            jr.Method("construct_1", ["RTSPlayerLayerInterface"], False, c1_m42__construct), 
            jr.Method("select_0", [], False, c1_m43__select), 
            jr.Method("deselect_0", [], False, c1_m44__deselect), 
            jr.Method("setSelected_1", ["boolean"], False, c1_m45__setselected), 
            jr.Method("isSelected_0", [], False, c1_m46__isselected), 
            jr.Method("getPercentComplete_0", [], False, c1_m47__getpercentcomplete), 
            jr.Method("getScrollSelectionForm_0", [], False, c1_m48__getscrollselectionform), 
            jr.Method("initInputProcessors_0", [], False, c1_m49__initinputprocessors), 
            jr.Method("processBuiltTick_1", ["AllBinaryLayerManager"], False, c1_m50__processbuilttick), 
            jr.Method("processTick_1", ["AllBinaryLayerManager"], False, c1_m51__processtick), 
            jr.Method("processInput_1", ["AllBinaryLayerManager"], False, c1_m52__processinput), 
            jr.Method("reload_0", [], False, c1_m53__reload), 
            jr.Method("onMovement_1", ["TrackingEvent"], False, c1_m54__onmovement), 
            jr.Method("onMovementFound_1", ["TrackingEvent"], False, c1_m55__onmovementfound), 
            jr.Method("paint_1", ["Graphics"], False, c1_m56__paint), 
            jr.Method("damage_2", ["int", "int"], False, c1_m57__damage), 
            jr.Method("getSourceId_0", [], False, c1_m58__getsourceid), 
            jr.Method("downgrade_0", [], False, c1_m60__downgrade), 
            jr.Method("upgrade_0", [], False, c1_m61__upgrade), 
            jr.Method("isCompleted_0", [], False, c1_m62__iscompleted), 
            jr.Method("build_0", [], False, c1_m63__build), 
            jr.Method("isSelfUpgradeable_0", [], False, c1_m64__isselfupgradeable), 
            jr.Method("getCost_0", [], False, c1_m65__getcost), 
            jr.Method("getDowngradeCost_0", [], False, c1_m66__getdowngradecost), 
            jr.Method("getUpgradeCost_0", [], False, c1_m67__getupgradecost), 
            jr.Method("isUpgradeable_0", [], False, c1_m68__isupgradeable), 
            jr.Method("isDowngradeable_0", [], False, c1_m69__isdowngradeable), 
            jr.Method("getLevel_0", [], False, c1_m70__getlevel), 
            jr.Method("setLevel_1", ["int"], False, c1_m71__setlevel), 
            jr.Method("getVerticleBuildAnimationInterface_0", [], False, c1_m72__getverticlebuildanimationinterface), 
            jr.Method("getAnimationInterface_0", [], False, c1_m73__getanimationinterface), 
            jr.Method("setAnimationInterface_1", ["Animation"], False, c1_m74__setanimationinterface), 
            jr.Method("setTarget_1", ["PathFindingLayerInterface"], False, c1_m76__settarget), 
            jr.Method("createHudPaintable_0", [], False, c1_m77__createhudpaintable), 
            jr.Method("getHudPaintable_0", [], False, c1_m78__gethudpaintable), 
            jr.Method("getMaxLevel_0", [], False, c1_m79__getmaxlevel), 
            jr.Method("setMaxLevel_1", ["int"], False, c1_m80__setmaxlevel), 
            jr.Method("getHealthInterface_0", [], False, c1_m81__gethealthinterface), 
            jr.Method("setHealthInterface_1", ["Health"], False, c1_m82__sethealthinterface), 
            jr.Method("getRTSFormInput_0", [], False, c1_m83__getrtsforminput), 
            jr.Method("isDestroyed_0", [], False, c1_m84__isdestroyed), 
            jr.Method("setDestroyed_1", ["boolean"], False, c1_m85__setdestroyed), 
            jr.Method("getEndGeographicMapCellPositionList_0", [], False, c1_m86__getendgeographicmapcellpositionlist), 
            jr.Method("getGeographicMapCellPositionArea_0", [], False, c1_m87__getgeographicmapcellpositionarea), 
            jr.Method("shouldHandleStartSameAsEnd_0", [], False, c1_m88__shouldhandlestartsameasend), 
            jr.Method("handleCost_1", ["PathFindingLayerInterface"], False, c1_m89__handlecost), 
            jr.Method("getWaypointBehavior_0", [], False, c1_m90__getwaypointbehavior), 
            jr.Method("getParentLayer_0", [], False, c1_m91__getparentlayer), 
            jr.Method("getRTSLayer2LogHelper_0", [], False, c1_m92__getrtslayer2loghelper), 
            jr.Method("getWaypointLogHelper_0", [], False, c1_m93__getwaypointloghelper), 
            jr.Method("getWaypoint2LogHelper_0", [], False, c1_m94__getwaypoint2loghelper), 
            jr.Method("getWaypointRunnableLogHelper_0", [], False, c1_m95__getwaypointrunnableloghelper), 
            jr.Method("shouldAddWaypointFromBuilding_0", [], False, c1_m96__shouldaddwaypointfrombuilding), 
            jr.Method("getCaptionAnimationHelper_0", [], False, c1_m97__getcaptionanimationhelper), 
            jr.Method("isShowMoreCaptionStates_0", [], False, c1_m98__isshowmorecaptionstates), 
            jr.Method("init_2", ["GeographicMapCellHistory", "BasicArrayList"], False, c1_m99__init), 
            jr.Method("getCurrentGeographicMapCellPosition_0", [], False, c1_m100__getcurrentgeographicmapcellposition), 
            jr.Method("getTopLeftGeographicMapCellPosition_0", [], False, c1_m101__gettopleftgeographicmapcellposition), 
            jr.Method("getMoveOutOfBuildAreaPath_1", ["GeographicMapCellPosition"], False, c1_m102__getmoveoutofbuildareapath), 
            jr.Method("setClosestGeographicMapCellHistory_1", ["BasicArrayList"], False, c1_m103__setclosestgeographicmapcellhistory), 
            jr.Method("teleportTo_1", ["GeographicMapCellPosition"], False, c1_m104__teleportto), ..c1_methods_2(tail)]
}

fn c1_methods_2(tail: List(jr.Method)) -> List(jr.Method) {
    [
            jr.Method("setLoad_1", ["int"], False, c1_m105__setload), 
            jr.Method("getSurroundingGeographicMapCellPositionList_0", [], False, c1_m106__getsurroundinggeographicmapcellpositionlist), 
            jr.Method("trackTo_1", ["String"], False, c1_m107__trackto), 
            jr.Method("trackToDXY_2", ["int", "int"], False, c1_m108__tracktodxy), 
            jr.Method("isWaypointListEmptyOrOnlyTargets_0", [], False, c1_m109__iswaypointlistemptyoronlytargets), 
            jr.Method("getTrackingEvent_0", [], False, c1_m110__gettrackingevent), 
            jr.Method("buildingChase_2", ["AllBinaryLayer", "GeographicMapCellPosition"], False, c1_m111__buildingchase), 
            jr.Method("allStop_0", [], False, c1_m112__allstop), 
            jr.Method("getMinStaticType_0", [], True, c1_m113__getminstatictype), 
            jr.Method("getMaxStaticType_0", [], True, c1_m114__getmaxstatictype), 
            jr.Method("isRTSLayer_1", ["AllBinaryLayer"], True, c1_m115__isrtslayer), 
            jr.Method("implmentsTickableInterface_0", [], False, c1_m116__implmentstickableinterface), 
            jr.Method("implmentsGameInputInterface_0", [], False, c1_m117__implmentsgameinputinterface), 
            jr.Method("getRootName_0", [], False, c1_m118__getrootname), 
            jr.Method("getRotationAnimationInterface_0", [], False, c1_m119__getrotationanimationinterface), 
            jr.Method("setFrame_1", ["int"], False, c1_m120__setframe), 
            jr.Method("setRotationAnimationInterface_1", ["RotationAnimation"], False, c1_m121__setrotationanimationinterface), ..tail]
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RTSLayer",
        "org.allbinary.game.layer.RTSLayer",
        "MultiPlayerGameLayer",
        ["TickableInterface", "GameInputInterface", "GameKeyEventSourceInterface", "RTSInterface", "PathFindingLayerInterface"],
        False,
        [#("debug", jr.JBool(False)), #("showMoreCaptionStates", jr.JBool(False)), #("inputProcessorArray", jr.JNull), #("rtsLayer2LogHelper", jr.JNull), #("waypointLogHelperP", jr.JNull), #("waypoint2LogHelperP", jr.JNull), #("waypointRunnableLogHelperP", jr.JNull), #("rtsFormInput", jr.JNull), #("verticleBuildAnimationInterface", jr.JNull), #("rangeAnimation", jr.JNull), #("initRangeAnimation", jr.JNull), #("sensorRangeAnimation", jr.JNull), #("initSensorRangeAnimation", jr.JNull), #("baseAnimationInterface", jr.JNull), #("buildFrameTimeHelper", jr.JNull), #("buildAnimationInterface", jr.JNull), #("animationInterface", jr.JNull), #("initAnimationInterface", jr.JNull), #("indexedButShouldBeRotationAnimationInterface", jr.JNull), #("emptyAnimationInterface", jr.JNull), #("destroyAnimationInterface", jr.JNull), #("fireTimeHelper", jr.JNull), #("rootName", jr.JNull), #("hashtable", jr.JNull), #("BUILD_VALUE", jr.JInt(0)), #("geographicMapCellPositionAreaBase", jr.JNull), #("healthInterface", jr.JNull), #("level", jr.JInt(0)), #("maxLevel", jr.JInt(0)), #("hackVerticleBuild", jr.JInt(0)), #("slightAngle", jr.JInt(0)), #("percentCompleteP", jr.JInt(0)), #("destroyed", jr.JBool(False)), #("selected", jr.JBool(False)), #("rtsLayerUtil", jr.JNull), #("layerDistanceUtil", jr.JNull)],
        [#("id", jr.as_i(jr.JInt(0))), #("MAIN_INDEX", jr.as_i(jr.JInt(0))), #("SECONDARY_INDEX", jr.as_i(jr.JInt(1)))],
        c1_methods_1([
            jr.Method("jinit_16", ["RemoteInfo", "GameGroupArr", "String", "String", "Health", "RTSFormInput", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "AnimationInterfaceFactoryInterface", "ProceduralAnimationInterfaceFactoryInterface", "GameRectangle", "int", "int", "ViewPositionBase"], False, c1_jinit39)]),
        c1_jfields,
        c1_jclinit,
    )
}

