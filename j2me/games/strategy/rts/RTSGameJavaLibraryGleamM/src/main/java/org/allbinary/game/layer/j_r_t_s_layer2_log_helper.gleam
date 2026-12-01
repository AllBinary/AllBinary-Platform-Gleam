// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RTSLayer2LogHelper

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("RTSLayer2LogHelper", "instance", jr.new("RTSLayer2LogHelper", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("RTSLayer2LogHelper", "instance")
}

fn c1_m3__steeringup(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface] = jargs
    jr.JNull
}

fn c1_m4__steeringfireorstop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface] = jargs
    jr.JNull
}

fn c1_m5__buildingabove(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface] = jargs
    jr.JNull
}

fn c1_m6__buildingchaseleft(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface, l_angle] = jargs
    let l_angle = jr.as_i(l_angle)
    jr.JNull
}

fn c1_m7__buildingchaseright(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface, l_angle] = jargs
    let l_angle = jr.as_i(l_angle)
    jr.JNull
}

fn c1_m8__buildingdown(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface] = jargs
    jr.JNull
}

fn c1_m9__buildingchasedown(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface, l_angle] = jargs
    let l_angle = jr.as_i(l_angle)
    jr.JNull
}

fn c1_m10__buildingchaseup(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path_finding_layer_interface, l_angle] = jargs
    let l_angle = jr.as_i(l_angle)
    jr.JNull
}

fn c1_m11__buildingleft(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m12__buildingright(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RTSLayer2LogHelper",
        "org.allbinary.game.layer.RTSLayer2LogHelper",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("steeringUp_1", ["PathFindingLayerInterface"], False, c1_m3__steeringup), 
            jr.Method("steeringFireOrStop_1", ["PathFindingLayerInterface"], False, c1_m4__steeringfireorstop), 
            jr.Method("buildingAbove_1", ["PathFindingLayerInterface"], False, c1_m5__buildingabove), 
            jr.Method("buildingChaseLeft_2", ["PathFindingLayerInterface", "int"], False, c1_m6__buildingchaseleft), 
            jr.Method("buildingChaseRight_2", ["PathFindingLayerInterface", "int"], False, c1_m7__buildingchaseright), 
            jr.Method("buildingDown_1", ["PathFindingLayerInterface"], False, c1_m8__buildingdown), 
            jr.Method("buildingChaseDown_2", ["PathFindingLayerInterface", "int"], False, c1_m9__buildingchasedown), 
            jr.Method("buildingChaseUp_2", ["PathFindingLayerInterface", "int"], False, c1_m10__buildingchaseup), 
            jr.Method("buildingLeft_0", [], False, c1_m11__buildingleft), 
            jr.Method("buildingRight_0", [], False, c1_m12__buildingright), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

