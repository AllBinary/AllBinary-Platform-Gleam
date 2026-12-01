// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RTSLayer2SelectedLogHelper

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "TRACK_TO_FIRE_OR_MOVE", jr.JStr("trackTo:fireOrMove"))
    jr.set_field(this, "BUILDING_CHASE", jr.JStr("buildingChase"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("RTSLayer2SelectedLogHelper", "instanceC", jr.new("RTSLayer2SelectedLogHelper", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("RTSLayer2SelectedLogHelper", "instanceC")
}

fn c1_m6__steeringup(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_path_finding_layer_interface, "getName_0", [])]), "append_1", [jr.JStr(" steering - Up")]), "toString_0", []), this, jr.get_field(this, "TRACK_TO_FIRE_OR_MOVE")])
    jr.JNull
}

fn c1_m7__steeringfireorstop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_path_finding_layer_interface, "getName_0", [])]), "append_1", [jr.JStr(" steering - Fire/All Stop")]), "toString_0", []), this, jr.get_field(this, "TRACK_TO_FIRE_OR_MOVE")])
    jr.JNull
}

fn c1_m8__buildingabove(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_path_finding_layer_interface, "getName_0", [])]), "append_1", [jr.JStr(" Building Above")]), "toString_0", []), this, jr.get_field(this, "BUILDING_CHASE")])
    jr.JNull
}

fn c1_m9__buildingchaseleft(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface, l_angle] = jargs
    let l_angle = jr.as_i(l_angle)
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_path_finding_layer_interface, "getName_0", [])]), "append_1", [jr.JStr(" steering - Going Left: ")]), "appendint_1", [l_angle]), "toString_0", []), this, jr.get_field(this, "BUILDING_CHASE")])
    jr.JNull
}

fn c1_m10__buildingchaseright(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface, l_angle] = jargs
    let l_angle = jr.as_i(l_angle)
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_path_finding_layer_interface, "getName_0", [])]), "append_1", [jr.JStr(" steering - Going Right: ")]), "appendint_1", [l_angle]), "toString_0", []), this, jr.get_field(this, "BUILDING_CHASE")])
    jr.JNull
}

fn c1_m11__buildingdown(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_path_finding_layer_interface, "getName_0", [])]), "append_1", [jr.JStr(" Building Below")]), "toString_0", []), this, jr.get_field(this, "BUILDING_CHASE")])
    jr.JNull
}

fn c1_m12__buildingchasedown(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface, l_angle] = jargs
    let l_angle = jr.as_i(l_angle)
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_path_finding_layer_interface, "getName_0", [])]), "append_1", [jr.JStr(" steering - Going Down: ")]), "appendint_1", [l_angle]), "toString_0", []), this, jr.get_field(this, "BUILDING_CHASE")])
    jr.JNull
}

fn c1_m13__buildingchaseup(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface, l_angle] = jargs
    let l_angle = jr.as_i(l_angle)
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_path_finding_layer_interface, "getName_0", [])]), "append_1", [jr.JStr(" steering - Going Up: ")]), "appendint_1", [l_angle]), "toString_0", []), this, jr.get_field(this, "BUILDING_CHASE")])
    jr.JNull
}

fn c1_m14__buildingleft(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_path_finding_layer_interface, "getName_0", [])]), "append_1", [jr.JStr(" Building Left")]), "toString_0", []), this, jr.get_field(this, "BUILDING_CHASE")])
    jr.JNull
}

fn c1_m15__buildingright(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(l_path_finding_layer_interface, "getName_0", [])]), "append_1", [jr.JStr(" Building Right")]), "toString_0", []), this, jr.get_field(this, "BUILDING_CHASE")])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("RTSLayer2LogHelper", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RTSLayer2SelectedLogHelper",
        "org.allbinary.game.layer.RTSLayer2SelectedLogHelper",
        "RTSLayer2LogHelper",
        [],
        False,
        [#("logUtil", jr.JNull), #("TRACK_TO_FIRE_OR_MOVE", jr.JNull), #("BUILDING_CHASE", jr.JNull)],
        [#("instanceC", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("steeringUp_1", ["PathFindingLayerInterface"], False, c1_m6__steeringup), 
            jr.Method("steeringFireOrStop_1", ["PathFindingLayerInterface"], False, c1_m7__steeringfireorstop), 
            jr.Method("buildingAbove_1", ["PathFindingLayerInterface"], False, c1_m8__buildingabove), 
            jr.Method("buildingChaseLeft_2", ["PathFindingLayerInterface", "int"], False, c1_m9__buildingchaseleft), 
            jr.Method("buildingChaseRight_2", ["PathFindingLayerInterface", "int"], False, c1_m10__buildingchaseright), 
            jr.Method("buildingDown_1", ["PathFindingLayerInterface"], False, c1_m11__buildingdown), 
            jr.Method("buildingChaseDown_2", ["PathFindingLayerInterface", "int"], False, c1_m12__buildingchasedown), 
            jr.Method("buildingChaseUp_2", ["PathFindingLayerInterface", "int"], False, c1_m13__buildingchaseup), 
            jr.Method("buildingLeft_1", ["PathFindingLayerInterface"], False, c1_m14__buildingleft), 
            jr.Method("buildingRight_1", ["PathFindingLayerInterface"], False, c1_m15__buildingright), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

