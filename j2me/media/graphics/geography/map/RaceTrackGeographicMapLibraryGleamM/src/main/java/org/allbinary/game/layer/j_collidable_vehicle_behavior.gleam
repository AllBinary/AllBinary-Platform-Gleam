// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class CollidableVehicleBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "totalImpactVelocity", jr.as_j(jr.JLong(0)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__collide(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer, l_collidable_interface_composite_interface] = jargs
        let l_collision_type_factory = jr.call_static("CollisionTypeFactory", "getInstance_0", [])
        let l_collision_type = jr.call(jr.call(l_collidable_interface_composite_interface, "getCollidableInferface_0", []), "getCollisionTypeWith_1", [l_owner_layer])
        case jr.truth(jr.eq(l_collision_type, jr.get_field(l_collision_type_factory, "PICKUP"))) {
            True -> {
            let l_collidable_destroyable_damageable_layer = l_owner_layer
            jr.call(jr.call(l_collidable_destroyable_damageable_layer, "getPickupBehavior_0", []), "doPickupLayer_1", [l_collidable_interface_composite_interface])
            Nil
        }
            False -> case jr.truth(jr.eq(l_collision_type, jr.get_field(l_collision_type_factory, "COLLISION"))) {
            True -> {
            jr.call_super("CollidableDestroyableDamageableBehavior", this, "collide_2", [l_owner_layer, l_collidable_interface_composite_interface])
            Nil
        }
            False -> {
            jr.call(this, "collideVehicle_2", [l_owner_layer, l_collidable_interface_composite_interface])
            Nil
        }
        }
        }
    jr.JNull
}

fn c1_m4__collideinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer, l_collidable_interface_composite_interface] = jargs
        jr.call_static("ForcedLogUtil", "log_2", [jr.JStr("Don't Use Interface Version It Is Slower"), this])
    jr.JNull
}

fn c1_m7__collidevehicle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer, l_vehicle_properties_composite_interface] = jargs
        let l_owner_vehicle_layer_interface = l_owner_layer
        let l_owner_vehicle_properties = jr.call(l_owner_vehicle_layer_interface, "getVehicleProperties_0", [])
        let l_vehicle_properties = jr.call(l_vehicle_properties_composite_interface, "getVehicleProperties_0", [])
        let l_impact_velocity_x = jr.as_j(jr.sub(jr.call(jr.call(jr.call(l_owner_vehicle_properties, "getVelocityProperties_0", []), "getVelocityXBasicDecimalP_0", []), "getUnscaled_0", []), jr.call(jr.call(jr.call(l_vehicle_properties, "getVelocityProperties_0", []), "getVelocityXBasicDecimalP_0", []), "getUnscaled_0", [])))
        let l_impact_velocity_y = jr.as_j(jr.sub(jr.call(jr.call(jr.call(l_owner_vehicle_properties, "getVelocityProperties_0", []), "getVelocityYBasicDecimalP_0", []), "getUnscaled_0", []), jr.call(jr.call(jr.call(l_vehicle_properties, "getVelocityProperties_0", []), "getVelocityYBasicDecimalP_0", []), "getUnscaled_0", [])))
        case jr.truth(jr.ne(l_impact_velocity_x, jr.JLong(0))) {
            True -> {
            jr.set_field(this, "halfImpactVelocityX", jr.as_j(jr.shr(l_impact_velocity_x, jr.JInt(1))))
            jr.call(jr.call(jr.call(l_owner_vehicle_properties, "getVelocityProperties_0", []), "getVelocityXBasicDecimalP_0", []), "addlong_1", [jr.get_field(this, "halfImpactVelocityX")])
            jr.call(jr.call(jr.call(l_vehicle_properties, "getVelocityProperties_0", []), "getVelocityXBasicDecimalP_0", []), "addlong_1", [jr.get_field(this, "halfImpactVelocityX")])
            Nil
        }
            False -> {
            Nil
        }
        }
        case jr.truth(jr.ne(l_impact_velocity_y, jr.JLong(0))) {
            True -> {
            jr.set_field(this, "halfImpactVelocityY", jr.as_j(jr.shr(l_impact_velocity_y, jr.JInt(1))))
            jr.call(jr.call(jr.call(l_owner_vehicle_properties, "getVelocityProperties_0", []), "getVelocityYBasicDecimalP_0", []), "addlong_1", [jr.get_field(this, "halfImpactVelocityY")])
            jr.call(jr.call(jr.call(l_vehicle_properties, "getVelocityProperties_0", []), "getVelocityXBasicDecimalP_0", []), "addlong_1", [jr.get_field(this, "halfImpactVelocityY")])
            Nil
        }
            False -> {
            Nil
        }
        }
        jr.call(this, "collideFriction_1", [l_owner_vehicle_layer_interface])
        jr.call(this, "collideFriction_1", [l_vehicle_properties_composite_interface])
        jr.set_field(this, "totalImpactVelocity", jr.as_j(jr.add(l_impact_velocity_x, l_impact_velocity_y)))
    jr.JNull
}

fn c1_m8__collidefriction(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_vehicle_properties_composite_interface] = jargs
        let l_vehicle_friction_properties = jr.call(jr.call(l_vehicle_properties_composite_interface, "getVehicleProperties_0", []), "getVehicleFrictionProperties_0", [])
        jr.call(jr.call(jr.call(l_vehicle_properties_composite_interface, "getVehicleProperties_0", []), "getVehicleFrictionProperties_0", []), "friction_2", [jr.call(jr.call(l_vehicle_properties_composite_interface, "getVehicleProperties_0", []), "getVelocityProperties_0", []), jr.call(l_vehicle_friction_properties, "getCrashFrictionNominator_0", [])])
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_collidable] = jargs
        jr.super_init("CollidableDestroyableDamageableBehavior", this, [l_collidable])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "CollidableVehicleBehavior",
        "org.allbinary.game.layer.CollidableVehicleBehavior",
        "CollidableDestroyableDamageableBehavior",
        [],
        False,
        [#("totalImpactVelocity", jr.JLong(0)), #("halfImpactVelocityX", jr.JLong(0)), #("halfImpactVelocityY", jr.JLong(0))],
        [],
        [
            jr.Method("collide_2", ["CollidableCompositeLayer", "CollidableCompositeLayer"], False, c1_m3__collide), 
            jr.Method("collideInterface_2", ["CollidableCompositeLayer", "CollidableInterfaceCompositeInterface"], False, c1_m4__collideinterface), 
            jr.Method("collideVehicle_2", ["CollidableCompositeLayer", "VehiclePropertiesCompositeInterface"], False, c1_m7__collidevehicle), 
            jr.Method("collideFriction_1", ["VehiclePropertiesCompositeInterface"], False, c1_m8__collidefriction), 
            jr.Method("jinit_1", ["boolean"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

