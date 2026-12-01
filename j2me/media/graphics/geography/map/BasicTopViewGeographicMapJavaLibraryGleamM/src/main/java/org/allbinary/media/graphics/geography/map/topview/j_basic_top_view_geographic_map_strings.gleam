// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.topview
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BasicTopViewGeographicMapStrings

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "DEFAULT", jr.JStr("Default"))
    jr.set_field(this, "OTHER", jr.JStr("Other"))
    jr.set_field(this, "WALL", jr.JStr("Wall"))
    jr.set_field(this, "OFF_MAP", jr.JStr("OffMap"))
    jr.set_field(this, "FLOOR", jr.JStr("Floor"))
    jr.set_field(this, "DOOR", jr.JStr("Door"))
    jr.set_field(this, "STAIRS_UP", jr.JStr("StairsUp"))
    jr.set_field(this, "STAIRS_DOWN", jr.JStr("StairsDown"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("BasicTopViewGeographicMapStrings", "instance", jr.new("BasicTopViewGeographicMapStrings", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("BasicTopViewGeographicMapStrings", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BasicTopViewGeographicMapStrings",
        "org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapStrings",
        "Object",
        [],
        False,
        [#("DEFAULT", jr.JNull), #("OTHER", jr.JNull), #("WALL", jr.JNull), #("OFF_MAP", jr.JNull), #("FLOOR", jr.JNull), #("DOOR", jr.JNull), #("STAIRS_UP", jr.JNull), #("STAIRS_DOWN", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

