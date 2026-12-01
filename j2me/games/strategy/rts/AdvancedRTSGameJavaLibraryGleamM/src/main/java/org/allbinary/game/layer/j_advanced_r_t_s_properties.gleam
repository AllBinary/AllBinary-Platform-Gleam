// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class AdvancedRTSProperties

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__createpropertiessimulated(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.new("AdvancedRTSProperties", [jr.get_static("NoShakeAnimationListener", "NO_SHAKE_ANIMATION_LISTENER"), jr.get_static("AllBinaryNoVibration", "NO_VIBRATION"), jr.JInt(0), jr.new("WaypointBehaviorBase", [])])
}

fn c1_m2__createproperties(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.new("AdvancedRTSProperties", [jr.call_static("ShakeAnimationListenerFactory", "getInstance_0", []), jr.call_static("AllBinaryVibration", "getInstance_0", []), jr.mul(jr.call(jr.call(jr.get_field(jr.call_static("GameConfigurationCentral", "getInstance_0", []), "VIBRATION"), "getValue_0", []), "intValue_0", []), jr.JInt(100)), jr.new("WaypointBehaviorBase", [])])
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_shake_listener, l_vibration, l_duration, l_waypoint_behavior_base] = jargs
    let l_duration = jr.as_i(l_duration)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "shakeListener", l_shake_listener)
        jr.set_field(this, "vibration", l_vibration)
        jr.set_field(this, "duration", jr.as_i(l_duration))
        jr.set_field(this, "waypointBehaviorBase", l_waypoint_behavior_base)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "AdvancedRTSProperties",
        "org.allbinary.game.layer.AdvancedRTSProperties",
        "Object",
        [],
        False,
        [#("shakeListener", jr.JNull), #("vibration", jr.JNull), #("duration", jr.JInt(0)), #("waypointBehaviorBase", jr.JNull)],
        [],
        [
            jr.Method("createPropertiesSimulated_0", [], True, c1_m1__createpropertiessimulated), 
            jr.Method("createProperties_0", [], True, c1_m2__createproperties), 
            jr.Method("jinit_4", ["ShakeAnimationListener", "AllBinaryVibrationME", "int", "TickableInterface"], False, c1_jinit7)],
        c1_jfields,
        c1_jclinit,
    )
}

