// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class VehicleProperties

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__getvehiclefrictionproperties(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "vehicleFrictionProperties")
}

fn c1_m5__setvehiclefrictionproperties(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_vehicle_friction_properties] = jargs
        jr.set_field(this, "vehicleFrictionProperties", l_vehicle_friction_properties)
    jr.JNull
}

fn c1_m6__getvelocityproperties(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "velocityProperties")
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_velocity_properties, l_vehicle_friction_properties] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "velocityProperties", l_velocity_properties)
        jr.set_field(this, "vehicleFrictionProperties", l_vehicle_friction_properties)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "VehicleProperties",
        "org.allbinary.game.layer.VehicleProperties",
        "Object",
        [],
        False,
        [#("velocityProperties", jr.JNull), #("vehicleFrictionProperties", jr.JNull)],
        [],
        [
            jr.Method("getVehicleFrictionProperties_0", [], False, c1_m4__getvehiclefrictionproperties), 
            jr.Method("setVehicleFrictionProperties_1", ["VehicleFrictionProperties"], False, c1_m5__setvehiclefrictionproperties), 
            jr.Method("getVelocityProperties_0", [], False, c1_m6__getvelocityproperties), 
            jr.Method("jinit_2", ["VelocityProperties", "VehicleFrictionProperties"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

