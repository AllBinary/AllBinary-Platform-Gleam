// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class CollidableRTSBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__iscollision(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer, l_collidable_interface_composite_interface] = jargs
    jr.method(fn() {
            let l_collision_type_factory = jr.call_static("CollisionTypeFactory", "getInstance_0", [])
            let l_collision_type = jr.call(jr.call(l_collidable_interface_composite_interface, "getCollidableInferface_0", []), "getCollisionTypeWith_1", [l_owner_layer])
            case jr.truth(jr.eq(l_collision_type, jr.get_field(l_collision_type_factory, "PICKUP"))) {
            True -> {
            Nil
        }
            False -> case jr.truth(jr.eq(l_collision_type, jr.get_field(l_collision_type_factory, "COLLISION"))) {
            True -> {
            jr.ret(jr.call_super("CollidableDestroyableDamageableBehavior", this, "isCollision_2", [l_owner_layer, l_collidable_interface_composite_interface]))
            Nil
        }
            False -> {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.le(jr.call(l_collidable_interface_composite_interface, "getX2_0", []), jr.call(l_owner_layer, "getXP_0", []))) { True -> jr.JBool(True) False -> jr.le(jr.call(l_collidable_interface_composite_interface, "getY2_0", []), jr.call(l_owner_layer, "getYP_0", [])) }) { True -> jr.JBool(True) False -> jr.ge(jr.call(l_collidable_interface_composite_interface, "getYP_0", []), jr.call(l_owner_layer, "getY2_0", [])) }) { True -> jr.JBool(True) False -> jr.ge(jr.call(l_collidable_interface_composite_interface, "getXP_0", []), jr.call(l_owner_layer, "getX2_0", [])) }) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> {
                jr.ret(jr.JBool(True))
                Nil
            }
            }
            Nil
        }
        }
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m3__collide(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer, l_collidable_interface_composite_interface] = jargs
        let l_collision_type_factory = jr.call_static("CollisionTypeFactory", "getInstance_0", [])
        let l_collision_type = jr.call(jr.call(l_collidable_interface_composite_interface, "getCollidableInferface_0", []), "getCollisionTypeWith_1", [l_owner_layer])
        case jr.truth(jr.eq(l_collision_type, jr.get_field(l_collision_type_factory, "PICKUP"))) {
            True -> {
            Nil
        }
            False -> case jr.truth(jr.eq(l_collision_type, jr.get_field(l_collision_type_factory, "COLLISION"))) {
            True -> {
            jr.call_super("CollidableDestroyableDamageableBehavior", this, "collide_2", [l_owner_layer, l_collidable_interface_composite_interface])
            Nil
        }
            False -> {
            jr.call(this, "collideNone_2", [l_owner_layer, l_collidable_interface_composite_interface])
            Nil
        }
        }
        }
    jr.JNull
}

fn c1_m4__collidenone(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer, l_collidable_interface] = jargs
    jr.JNull
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_collidable] = jargs
        jr.super_init("CollidableDestroyableDamageableBehavior", this, [l_collidable])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "CollidableRTSBehavior",
        "org.allbinary.game.layer.CollidableRTSBehavior",
        "CollidableDestroyableDamageableBehavior",
        [],
        False,
        [],
        [],
        [
            jr.Method("isCollision_2", ["CollidableCompositeLayer", "CollidableCompositeLayer"], False, c1_m2__iscollision), 
            jr.Method("collide_2", ["CollidableCompositeLayer", "CollidableCompositeLayer"], False, c1_m3__collide), 
            jr.Method("collideNone_2", ["CollidableCompositeLayer", "CollidableCompositeLayer"], False, c1_m4__collidenone), 
            jr.Method("jinit_1", ["boolean"], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

