// Generated Code Do Not Modify
// package org.allbinary.game.layer.geological.resources
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeologicalGameResources

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GeologicalGameResources", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_static("GeologicalGameResources", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -> {
            jr.set_static("GeologicalGameResources", "instance", jr.new("GeologicalGameResources", []))
            Nil
        }
            False -> Nil
        }
    jr.get_static("GeologicalGameResources", "instance")
}

fn c1_m4__append(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l__r_o_o_t, l_size_string] = jargs
        jr.call_super("BasicGameResources", this, "append_2", [l__r_o_o_t, l_size_string])
    jr.JNull
}

fn c1_m5__getstring(this: jr.V, jargs: List(jr.V)) -> jr.V {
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

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BasicGameResources", this, [])
    c1_jfields(this)
        let l__r_o_o_t = jr.JStr("/resource")
        let l__s_m_a_l_l = jr.JStr("_20_by_20.png")
        let l__m_e_d_i_u_m = l__s_m_a_l_l
        let l__s_i_z_e___f_o_u_r = l__s_m_a_l_l
        let l__s_i_z_e___f_i_v_e = l__s_m_a_l_l
        let l__s_i_z_e___s_i_x = l__s_m_a_l_l
        let l__s_i_z_e = jr.array_of("L", [l__s_m_a_l_l, l__m_e_d_i_u_m, l__s_i_z_e___f_o_u_r, l__s_i_z_e___f_i_v_e, l__s_i_z_e___s_i_x])
        jr.call_super("BasicGameResources", this, "init_2", [l__r_o_o_t, l__s_i_z_e])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeologicalGameResources",
        "org.allbinary.game.layer.geological.resources.GeologicalGameResources",
        "BasicGameResources",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("append_2", ["String", "String"], False, c1_m4__append), 
            jr.Method("getString_0", [], False, c1_m5__getstring), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

