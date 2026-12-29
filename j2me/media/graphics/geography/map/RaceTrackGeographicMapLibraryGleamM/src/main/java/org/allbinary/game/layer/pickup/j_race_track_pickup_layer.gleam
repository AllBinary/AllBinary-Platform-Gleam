// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RaceTrackPickupLayer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "viewPositionEventHandler", jr.call_static("ViewPositionEventHandler", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__settiledlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tiled_layer] = jargs
        let l_view_position = jr.call_inherited(this, "RaceTrackPickupLayer", "getViewPosition_0", [])
        jr.call(l_view_position, "setTiledLayer_1", [l_tiled_layer])
        jr.call(jr.get_field(this, "viewPositionEventHandler"), "addListener_1", [this])
    jr.JNull
}

fn c1_m5__setdestroyed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_destroyed] = jargs
        jr.call_super("PickupLayer", this, "setDestroyed_1", [l_destroyed])
        case jr.truth(jr.call_inherited(this, "RaceTrackPickupLayer", "isDestroyed_0", [])) {
            True -> {
            jr.call(jr.get_field(this, "viewPositionEventHandler"), "removeListener_1", [this])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.super_init("PickupLayer", this, [jr.get_static("RaceTrackPickupLayer", "NAME"), jr.get_static("RemoteInfo", "REMOTE_INFO"), jr.JInt(0), jr.get_static("CountedPickedUpLayerInterfaceFactory", "NULL_COUNTED_PICKUP_LAYER_FACTORY"), jr.call(jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), "getInstance_1", [jr.JInt(0)]), jr.new("GameRectangle", [jr.get_field(jr.call_static("PointFactory", "getInstance_0", []), "ZERO_ZERO"), jr.JInt(0), jr.JInt(0)]), jr.new("TileLayerPositionIntoViewPosition", [])])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RaceTrackPickupLayer",
        "org.allbinary.game.layer.pickup.RaceTrackPickupLayer",
        "PickupLayer",
        [],
        False,
        [#("viewPositionEventHandler", jr.JNull)],
        [#("NAME", jr.JStr("RaceTrackPickupLayer"))],
        [
            jr.Method("setTiledLayer_1", ["AllBinaryTiledLayer"], False, c1_m4__settiledlayer), 
            jr.Method("setDestroyed_1", ["boolean"], False, c1_m5__setdestroyed), 
            jr.Method("jinit_0", [], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

