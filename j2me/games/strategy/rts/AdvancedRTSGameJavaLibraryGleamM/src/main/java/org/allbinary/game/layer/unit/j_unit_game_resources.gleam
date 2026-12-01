// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class UnitGameResources

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "NAME", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "RESOURCE_ICON_ANIMATION", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "RESOURCE_ICON_BUILD", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "RESOURCE_ICON", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "ICON_SIZE", jr.JStr("_64_by_64.png"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("UnitGameResources", "ICON_BUILD", jr.concat(jr.JStr("_icon"), jr.get_static("UnitGameResources", "BUILD")))
    jr.JNull
}

fn c1_m11__append(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l__r_o_o_t, l_size_string] = jargs
        jr.call_super("BasicGameResources", this, "append_2", [l__r_o_o_t, l_size_string])
        let l_string = jr.call(jr.call_static("GameGraphicsResourceUtil", "getInstance_0", []), "getName_0", [])
        jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "delete_2", [jr.JInt(0), jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "length_0", [])])
        jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "append_1", [l__r_o_o_t])
        jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "append_1", [jr.get_static("UnitGameResources", "DESTROY")])
        jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "append_1", [l_string])
        jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "append_1", [l_size_string])
        jr.set_inherited(this, "UnitGameResources", "RESOURCE_DESTROY", jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "toString_0", []))
        jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "delete_2", [jr.JInt(0), jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "length_0", [])])
        jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "append_1", [jr.get_static("UnitGameResources", "ICON")])
        jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "append_1", [l__r_o_o_t])
        jr.set_field(this, "RESOURCE_ICON_ANIMATION", jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "toString_0", []))
        jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "delete_2", [jr.JInt(0), jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "length_0", [])])
        jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "append_1", [l__r_o_o_t])
        jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "append_1", [jr.get_static("UnitGameResources", "ICON")])
        jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "append_1", [l_string])
        jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "append_1", [jr.get_field(this, "ICON_SIZE")])
        jr.set_field(this, "RESOURCE_ICON", jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "toString_0", []))
        jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "delete_2", [jr.JInt(0), jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "length_0", [])])
        jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "append_1", [l__r_o_o_t])
        jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "append_1", [jr.get_static("UnitGameResources", "ICON_BUILD")])
        jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "append_1", [l_string])
        jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "append_1", [jr.get_field(this, "ICON_SIZE")])
        jr.set_field(this, "RESOURCE_ICON_BUILD", jr.call(jr.get_static("BasicGameResources", "stringBuffer"), "toString_0", []))
    jr.JNull
}

fn c1_m12__getstring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.call_static("AndroidUtil", "isAndroid_0", [])) {
            True -> {
            jr.ret(jr.call(jr.call_static("GameGraphicsResourceUtil", "getInstance_0", []), "getStringForFeature_1", [jr.get_field(jr.call_static("GraphicsFeatureFactory", "getInstance_0", []), "SPRITE_QUARTER_ROTATION_GRAPHICS")]))
            Nil
        }
            False -> {
            jr.ret(jr.call_super("BasicGameResources", this, "getString_0", []))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BasicGameResources", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "UnitGameResources",
        "org.allbinary.game.layer.unit.UnitGameResources",
        "BasicGameResources",
        [],
        False,
        [#("NAME", jr.JNull), #("RESOURCE_ICON_ANIMATION", jr.JNull), #("RESOURCE_ICON_BUILD", jr.JNull), #("RESOURCE_ICON", jr.JNull), #("ICON_SIZE", jr.JNull)],
        [#("ICON", jr.JStr("_icon")), #("BUILD", jr.JStr("_build")), #("DESTROY", jr.JStr("_destroy")), #("ICON_BUILD", jr.JNull)],
        [
            jr.Method("append_2", ["String", "String"], False, c1_m11__append), 
            jr.Method("getString_0", [], False, c1_m12__getstring), 
            jr.Method("jinit_0", [], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

