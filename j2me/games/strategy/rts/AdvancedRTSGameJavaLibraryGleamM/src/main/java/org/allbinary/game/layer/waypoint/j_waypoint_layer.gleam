// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class WaypointLayer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__construct(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_player_layer_interface] = jargs
        jr.set_inherited(this, "WaypointLayer", "percentCompleteP", jr.JInt(100))
        jr.call_inherited(this, "WaypointLayer", "initVisibility_1", [l_rts_player_layer_interface])
    jr.JNull
}

fn c1_m3__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        case jr.truth(jr.call_inherited(this, "WaypointLayer", "isVisible_0", [])) {
            True -> {
            jr.call_super("AdvancedRTSGameLayer", this, "paint_1", [l_graphics])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m4__processtick(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_layer_manager] = jargs
        jr.try_catch(fn() {
            jr.call(jr.get_inherited(this, "WaypointLayer", "indexedButShouldBeRotationAnimationInterface"), "nextFrame_0", [])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "WaypointLayer", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "WaypointLayer", "commonStrings"), "EXCEPTION"), this, jr.JStr("processTick"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m5__damage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_damage, l_damage_type] = jargs
    let l_damage = jr.as_i(l_damage)
    let l_damage_type = jr.as_i(l_damage_type)
    jr.JNull
}

fn c1_m6__getdamage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_damage_type] = jargs
    let l_damage_type = jr.as_i(l_damage_type)
    jr.as_i(jr.JInt(0))
}

fn c1_m7__setdestroyed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_destroyed] = jargs
        jr.call_super("AdvancedRTSGameLayer", this, "setDestroyed_1", [l_destroyed])
        case jr.truth(jr.call_inherited(this, "WaypointLayer", "isDestroyed_0", [])) {
            True -> {
            jr.call(jr.call_static("WaypointCellPositionHistory", "getInstance_0", []), "removeLayer_1", [this])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m8__gettype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call_static("WaypointLayer", "getStaticType_0", []))
}

fn c1_m9__getstatictype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(4))
}

fn c1_m10__isselfupgradeable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(False)
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_remote_info, l_parent_layer, l_group_interface, l_root_name, l_name, l_animation_interface_factory_interface, l_procedural_animation_interface_factory_interface, l_rectangle, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.super_init("AdvancedRTSGameLayer", this, [l_remote_info, l_parent_layer, jr.call_static("AdvancedRTSProperties", "createProperties_0", []), l_group_interface, l_root_name, l_name, jr.new("Health", [jr.JInt(1000)]), jr.call_static("NullRTSFormInputFactory", "getInstance_0", []), l_animation_interface_factory_interface, l_animation_interface_factory_interface, l_animation_interface_factory_interface, l_animation_interface_factory_interface, l_animation_interface_factory_interface, l_procedural_animation_interface_factory_interface, l_rectangle, l_x, l_y, jr.new("TileLayerPositionIntoViewPosition", [])])
        c1_jfields(this)
        jr.call_inherited(this, "WaypointLayer", "setCollidableInferface_1", [jr.new("CollidableWaypointBehavior", [jr.JBool(True)])])
        jr.call(jr.call_inherited(this, "WaypointLayer", "getWaypointBehavior_0", []), "setWaypoint_1", [jr.new("Waypoint", [this, jr.call_static("AttackSound", "getInstance_0", [])])])
        jr.call_inherited(this, "WaypointLayer", "setAnimationInterface_1", [jr.get_inherited(this, "WaypointLayer", "indexedButShouldBeRotationAnimationInterface")])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "WaypointLayer",
        "org.allbinary.game.layer.waypoint.WaypointLayer",
        "AdvancedRTSGameLayer",
        [],
        False,
        [],
        [],
        [
            jr.Method("construct_1", ["RTSPlayerLayerInterface"], False, c1_m2__construct), 
            jr.Method("paint_1", ["Graphics"], False, c1_m3__paint), 
            jr.Method("processTick_1", ["AllBinaryLayerManager"], False, c1_m4__processtick), 
            jr.Method("damage_2", ["int", "int"], False, c1_m5__damage), 
            jr.Method("getDamage_1", ["int"], False, c1_m6__getdamage), 
            jr.Method("setDestroyed_1", ["boolean"], False, c1_m7__setdestroyed), 
            jr.Method("getType_0", [], False, c1_m8__gettype), 
            jr.Method("getStaticType_0", [], True, c1_m9__getstatictype), 
            jr.Method("isSelfUpgradeable_0", [], False, c1_m10__isselfupgradeable), 
            jr.Method("jinit_10", ["RemoteInfo", "PathFindingLayerInterface", "GroupArr", "String", "String", "AnimationInterfaceFactoryInterface", "ProceduralAnimationInterfaceFactoryInterface", "Rectangle", "int", "int"], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

