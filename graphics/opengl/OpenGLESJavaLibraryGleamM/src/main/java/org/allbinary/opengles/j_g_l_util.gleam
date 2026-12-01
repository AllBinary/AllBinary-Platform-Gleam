// Generated Code Do Not Modify
// package org.allbinary.opengles
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GLUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "BYTES_PER_FLOAT", jr.as_i(jr.JInt(4)))
    jr.set_field(this, "NULL_FLOAT_BUFFER", jr.call(jr.call_static("ByteBuffer", "allocateDirect_1", [jr.JInt(0)]), "asFloatBuffer_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GLUtil", "instance", jr.new("GLUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GLUtil", "instance")
}

fn c1_m5__makefloatbuffer3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_p__a, l_p__b, l_p__c] = jargs
    let l_p__a = jr.as_f(l_p__a)
    let l_p__b = jr.as_f(l_p__b)
    let l_p__c = jr.as_f(l_p__c)
        let l_b = jr.call_static("ByteBuffer", "allocateDirect_1", [jr.mul(jr.JInt(3), jr.get_field(this, "BYTES_PER_FLOAT"))])
        jr.call(l_b, "order_1", [jr.call_static("ByteOrder", "nativeOrder_0", [])])
        let l_buffer = jr.call(l_b, "asFloatBuffer_0", [])
        jr.call(l_buffer, "put_1", [l_p__a])
        jr.call(l_buffer, "put_1", [l_p__b])
        jr.call(l_buffer, "put_1", [l_p__c])
        jr.call(this, "position_2", [l_buffer, jr.JInt(0)])
    l_buffer
}

fn c1_m6__makefloatbuffer4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_p__a, l_p__b, l_p__c, l_p__d] = jargs
    let l_p__a = jr.as_f(l_p__a)
    let l_p__b = jr.as_f(l_p__b)
    let l_p__c = jr.as_f(l_p__c)
    let l_p__d = jr.as_f(l_p__d)
        let l_b = jr.call_static("ByteBuffer", "allocateDirect_1", [jr.mul(jr.JInt(4), jr.get_field(this, "BYTES_PER_FLOAT"))])
        jr.call(l_b, "order_1", [jr.call_static("ByteOrder", "nativeOrder_0", [])])
        let l_buffer = jr.call(l_b, "asFloatBuffer_0", [])
        jr.call(l_buffer, "put_1", [l_p__a])
        jr.call(l_buffer, "put_1", [l_p__b])
        jr.call(l_buffer, "put_1", [l_p__c])
        jr.call(l_buffer, "put_1", [l_p__d])
        jr.call(this, "position_2", [l_buffer, jr.JInt(0)])
    l_buffer
}

fn c1_m7__makefloatbuffer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_byte_buffer] = jargs
        let l_b = jr.call_static("ByteBuffer", "allocateDirect_1", [jr.mul(jr.call(l_byte_buffer, "limit_0", []), jr.get_field(this, "BYTES_PER_FLOAT"))])
        jr.call(l_b, "order_1", [jr.call_static("ByteOrder", "nativeOrder_0", [])])
        let l_buffer = jr.call(l_b, "asFloatBuffer_0", [])
        let l_unsigned = jr.cell(jr.as_i(jr.JInt(0)))
        let l_v = jr.cell(jr.as_f(jr.JFloat(0.0)))
        jr.while_loop("", fn() { jr.call(l_byte_buffer, "hasRemaining_0", []) }, fn() {
            jr.set(l_unsigned, jr.as_i(jr.band(jr.to_i(jr.call(l_byte_buffer, "get_0", [])), jr.JInt(jr.wrap_i(0xFF)))))
            jr.set(l_v, jr.as_f(jr.div(jr.to_f(jr.get(l_unsigned)), jr.JFloat(255.0))))
            jr.call(l_buffer, "put_1", [jr.get(l_v)])
            Nil
        })
        jr.call(this, "position_2", [l_buffer, jr.JInt(0)])
    l_buffer
}

fn c1_m8__position(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_buffer, l_new_position] = jargs
    let l_new_position = jr.as_i(l_new_position)
    jr.call(l_buffer, "position_1", [l_new_position])
}

fn c1_m9__rotateuvs(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_uvs, l_angle_degrees, l_pivot_u, l_pivot_v] = jargs
    let l_angle_degrees = jr.as_f(l_angle_degrees)
    let l_pivot_u = jr.as_f(l_pivot_u)
    let l_pivot_v = jr.as_f(l_pivot_v)
        let l_angle_rad = jr.as_d(jr.call_static("Math", "toRadians_1", [jr.to_d(l_angle_degrees)]))
        let l_cos_a = jr.as_d(jr.call_static("Math", "cos_1", [l_angle_rad]))
        let l_sin_a = jr.as_d(jr.call_static("Math", "sin_1", [l_angle_rad]))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.alen(l_uvs)) }, fn() { jr.compound(fn() { jr.get(l_i) }, fn(jv) { jr.add(jv, jr.JInt(2)) }, fn(jv) { jr.set(l_i, jv) }) Nil }, fn() {
            let l_u = jr.as_f(jr.aget(l_uvs, jr.get(l_i)))
            let l_v = jr.as_f(jr.aget(l_uvs, jr.add(jr.get(l_i), jr.JInt(1))))
            let l_du = jr.as_f(jr.sub(l_u, l_pivot_u))
            let l_dv = jr.as_f(jr.sub(l_v, l_pivot_v))
            let l_ru = jr.as_f(jr.add(jr.to_f(jr.sub(jr.mul(jr.to_d(l_du), l_cos_a), jr.mul(jr.to_d(l_dv), l_sin_a))), l_pivot_u))
            let l_rv = jr.as_f(jr.add(jr.to_f(jr.add(jr.mul(jr.to_d(l_du), l_sin_a), jr.mul(jr.to_d(l_dv), l_cos_a))), l_pivot_v))
            jr.aset(l_uvs, jr.get(l_i), jr.as_f(l_ru))
            jr.aset(l_uvs, jr.add(jr.get(l_i), jr.JInt(1)), jr.as_f(l_rv))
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
        "GLUtil",
        "org.allbinary.opengles.GLUtil",
        "Object",
        [],
        False,
        [#("BYTES_PER_FLOAT", jr.JInt(0)), #("NULL_FLOAT_BUFFER", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("makeFloatBuffer3_3", ["float", "float", "float"], False, c1_m5__makefloatbuffer3), 
            jr.Method("makeFloatBuffer4_4", ["float", "float", "float", "float"], False, c1_m6__makefloatbuffer4), 
            jr.Method("makeFloatBuffer_1", ["ByteBuffer"], False, c1_m7__makefloatbuffer), 
            jr.Method("position_2", ["Buffer", "int"], False, c1_m8__position), 
            jr.Method("rotateUVs_4", ["floatArr", "float", "float", "float"], False, c1_m9__rotateuvs), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

