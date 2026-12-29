// Generated Code Do Not Modify
// package org.allbinary.game.health
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class HealthBarThreedAnimation

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "basicColorFactory_pHealthBarThreedAnimation", jr.call_static("BasicColorFactory", "getInstance_0", []))
    jr.set_field(this, "object3dProcessor", jr.call(jr.call_static("Object3dProcessorUtil", "getInstance_0", []), "getInstanceObject3dProcessor_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__updatecolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_color_buffer_list = jr.call(jr.call(jr.get_field(this, "rectangle"), "getVertices_0", []), "getColor4BufferList_0", [])
        let l_size = jr.as_i(jr.call(l_color_buffer_list, "size_0", []))
        {
            let l_index = jr.cell(jr.as_i(l_size))
            jr.for_simple(fn() { jr.ge(jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, -1, False), jr.JInt(0)) }, fn() { Nil }, fn() {
            jr.call(l_color_buffer_list, "set_2", [jr.get(l_index), jr.get_inherited(this, "HealthBarThreedAnimation", "basicColor")])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m5__updatesize(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_number3d_buffer_list = jr.call(jr.call(jr.get_field(this, "rectangle"), "getVertices_0", []), "getPointsOnFacesNumber3dBufferList_0", [])
        let l_width = jr.as_i(jr.get_inherited(this, "HealthBarThreedAnimation", "x2"))
        let l_height = jr.as_i(jr.mul(jr.get_inherited(this, "HealthBarThreedAnimation", "thickness"), jr.JInt(2)))
        let l_segs_h = jr.as_i(jr.JInt(1))
        let l_segs_w = jr.as_i(jr.JInt(1))
        let l_row = jr.cell(jr.as_i(jr.JInt(0)))
        let l_col = jr.cell(jr.as_i(jr.JInt(0)))
        let l_w = jr.as_f(jr.to_f(jr.div(l_width, l_segs_w)))
        let l_h = jr.as_f(jr.to_f(jr.div(l_height, l_segs_h)))
        let l_width5 = jr.as_f(jr.div(jr.to_f(l_width), jr.JFloat(2.0)))
        let l_height5 = jr.as_f(jr.div(jr.to_f(l_height), jr.JFloat(2.0)))
        let l_index = jr.cell(jr.as_i(jr.JInt(0)))
        {
            jr.set(l_row, jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.le(jr.get(l_row), l_segs_h) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
            {
                jr.set(l_col, jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.le(jr.get(l_col), l_segs_w) }, fn() { jr.incr(fn() { jr.get(l_col) }, fn(jv) { jr.set(l_col, jv) }, 1, True) Nil }, fn() {
                jr.call(l_number3d_buffer_list, "set_4", [jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True), jr.sub(jr.mul(jr.to_f(jr.get(l_col)), l_w), l_width5), jr.sub(jr.mul(jr.to_f(jr.get(l_row)), l_h), l_height5), jr.JFloat(0.0)])
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m6__onhealthchange(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_new_x2] = jargs
    let l_new_x2 = jr.as_i(l_new_x2)
        jr.call_super("HealthBarAnimation", this, "onHealthChange_1", [l_new_x2])
        jr.call(this, "updateColor_0", [])
        jr.call(this, "updateSize_0", [])
    jr.JNull
}

fn c1_m8__paintthreedxyz(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_z] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_z = jr.as_i(l_z)
        let l_open_g_l_e_s_graphics = l_graphics
        let l_gl = jr.call(l_open_g_l_e_s_graphics, "getGl10_0", [])
        let l_view_position = jr.call(jr.get_inherited(this, "HealthBarThreedAnimation", "allbinaryLayer"), "getViewPosition_0", [])
        let l_position_number3d = jr.call(jr.get_field(this, "rectangle"), "getPosition_0", [])
        jr.set_field(l_position_number3d, "x", jr.neg(jr.to_f(jr.call(l_view_position, "getX_0", []))))
        jr.set_field(l_position_number3d, "z", jr.neg(jr.to_f(jr.call(l_view_position, "getY_0", []))))
        jr.set_field(l_position_number3d, "y", jr.add(jr.call(l_view_position, "getZ_0", []), jr.call(jr.get_inherited(this, "HealthBarThreedAnimation", "allbinaryLayer"), "getHeight_0", [])))
        jr.call(jr.get_field(this, "object3dProcessor"), "drawObject_2", [l_gl, jr.get_field(this, "rectangle")])
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_interface, l_location] = jargs
    let l_location = jr.as_i(l_location)
        jr.super_init("HealthBarAnimation", this, [l_layer_interface, l_location])
        c1_jfields(this)
        jr.set_inherited(this, "HealthBarThreedAnimation", "basicColor", jr.get_field(jr.get_field(this, "basicColorFactory_pHealthBarThreedAnimation"), "GREEN"))
        jr.set_inherited(this, "HealthBarThreedAnimation", "colorP", jr.call(jr.get_inherited(this, "HealthBarThreedAnimation", "basicColor"), "intValue_0", []))
        jr.set_field(this, "rectangle", jr.new("Rectangle", [jr.JInt(0), jr.JInt(0), jr.JInt(1), jr.JInt(1), jr.get_inherited(this, "HealthBarThreedAnimation", "basicColor")]))
        jr.call(jr.get_field(this, "rectangle"), "setDoubleSidedEnabled_1", [jr.JBool(True)])
        jr.call(jr.get_field(this, "rectangle"), "setNormalsEnabled_1", [jr.JBool(False)])
        jr.call(jr.get_field(this, "rectangle"), "setTexturesEnabled_1", [jr.JBool(False)])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "HealthBarThreedAnimation",
        "org.allbinary.game.health.HealthBarThreedAnimation",
        "HealthBarAnimation",
        [],
        False,
        [#("rectangle", jr.JNull), #("basicColorFactory_pHealthBarThreedAnimation", jr.JNull), #("object3dProcessor", jr.JNull)],
        [],
        [
            jr.Method("updateColor_0", [], False, c1_m4__updatecolor), 
            jr.Method("updateSize_0", [], False, c1_m5__updatesize), 
            jr.Method("onHealthChange_1", ["int"], False, c1_m6__onhealthchange), 
            jr.Method("paintThreedXYZ_4", ["Graphics", "int", "int", "int"], False, c1_m8__paintthreedxyz), 
            jr.Method("jinit_2", ["AllBinaryLayer", "int"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

