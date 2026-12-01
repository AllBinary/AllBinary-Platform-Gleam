// Generated Code Do Not Modify
// package org.allbinary.animation
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PGUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("PGUtil", "instance", jr.new("PGUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("PGUtil", "instance")
}

fn c1_m3__flattencubicbezier(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x0, l_y0, l_x1, l_y1, l_x2, l_y2, l_x3, l_y3, l_out_x, l_out_y, l_count, l_max_points] = jargs
    let l_x0 = jr.as_i(l_x0)
    let l_y0 = jr.as_i(l_y0)
    let l_x1 = jr.as_i(l_x1)
    let l_y1 = jr.as_i(l_y1)
    let l_x2 = jr.as_i(l_x2)
    let l_y2 = jr.as_i(l_y2)
    let l_x3 = jr.as_i(l_x3)
    let l_y3 = jr.as_i(l_y3)
    let l_max_points = jr.as_i(l_max_points)
        let l_fixed_point = jr.call_static("FixedPoint", "getInstance_0", [])
        let l_steps = jr.as_i(jr.JInt(10))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(1)))
            jr.for_loop("", fn() { jr.le(jr.get(l_i), l_steps) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_t = jr.as_i(jr.call(l_fixed_point, "div_2", [jr.call(l_fixed_point, "toFixed_1", [jr.to_d(jr.get(l_i))]), jr.call(l_fixed_point, "toFixed_1", [l_steps])]))
            let l_mt = jr.as_i(jr.sub(jr.get_field(l_fixed_point, "ONE"), l_t))
            let l_mt3 = jr.as_i(jr.call(l_fixed_point, "mul_2", [jr.call(l_fixed_point, "mul_2", [l_mt, l_mt]), l_mt]))
            let l_mt2t3 = jr.as_i(jr.mul(jr.JInt(3), jr.call(l_fixed_point, "mul_2", [jr.call(l_fixed_point, "mul_2", [l_mt, l_mt]), l_t])))
            let l_mtt23 = jr.as_i(jr.mul(jr.JInt(3), jr.call(l_fixed_point, "mul_2", [jr.call(l_fixed_point, "mul_2", [l_mt, l_t]), l_t])))
            let l_t3 = jr.as_i(jr.call(l_fixed_point, "mul_2", [jr.call(l_fixed_point, "mul_2", [l_t, l_t]), l_t]))
            let l_x = jr.as_i(jr.add(jr.add(jr.add(jr.call(l_fixed_point, "mul_2", [l_mt3, l_x0]), jr.call(l_fixed_point, "mul_2", [l_mt2t3, l_x1])), jr.call(l_fixed_point, "mul_2", [l_mtt23, l_x2])), jr.call(l_fixed_point, "mul_2", [l_t3, l_x3])))
            let l_y = jr.as_i(jr.add(jr.add(jr.add(jr.call(l_fixed_point, "mul_2", [l_mt3, l_y0]), jr.call(l_fixed_point, "mul_2", [l_mt2t3, l_y1])), jr.call(l_fixed_point, "mul_2", [l_mtt23, l_y2])), jr.call(l_fixed_point, "mul_2", [l_t3, l_y3])))
            case jr.truth(jr.lt(jr.aget(l_count, jr.JInt(0)), l_max_points)) {
                True -> {
                jr.aset(l_out_x, jr.aget(l_count, jr.JInt(0)), jr.as_i(l_x))
                jr.aset(l_out_y, jr.aget(l_count, jr.JInt(0)), jr.as_i(l_y))
                jr.incr(fn() { jr.aget(l_count, jr.JInt(0)) }, fn(jv) { jr.aset(l_count, jr.JInt(0), jv) }, 1, True)
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PGUtil",
        "org.allbinary.animation.PGUtil",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("flattenCubicBezier_12", ["int", "int", "int", "int", "int", "int", "int", "int", "intArr", "intArr", "intArr", "int"], False, c1_m3__flattencubicbezier), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

