// Generated Code Do Not Modify
// package org.allbinary.animation
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class SVGAsJSONSimpleLoader

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "graphicsStrings", jr.call_static("GraphicsStrings", "getInstance_0", []))
    jr.set_field(this, "shapeTypeFactory", jr.call_static("ShapeTypeFactory", "getInstance_0", []))
    jr.set_field(this, "KEY_SVG", jr.JStr("svg"))
    jr.set_field(this, "KEY_X1", jr.JStr("x1"))
    jr.set_field(this, "KEY_Y1", jr.JStr("y1"))
    jr.set_field(this, "KEY_X2", jr.JStr("x2"))
    jr.set_field(this, "KEY_Y2", jr.JStr("y2"))
    jr.set_field(this, "KEY_CX", jr.JStr("cx"))
    jr.set_field(this, "KEY_CY", jr.JStr("cy"))
    jr.set_field(this, "KEY_R", jr.JStr("r"))
    jr.set_field(this, "KEY_X", jr.get_field(jr.call_static("PositionStrings", "getInstance_0", []), "X"))
    jr.set_field(this, "KEY_Y", jr.get_field(jr.call_static("PositionStrings", "getInstance_0", []), "Y"))
    jr.set_field(this, "ERROR_PARSE_SVG_JSON", jr.JStr("Unable to parse SVG JSON"))
    jr.set_field(this, "ERROR_MISSING_KEY_PREFIX", jr.JStr("Missing key: "))
    jr.set_field(this, "ERROR_INVALID_NUMBER_PREFIX", jr.JStr("Invalid number for key: "))
    jr.set_field(this, "ERROR_EXPECTED_OBJECT_PREFIX", jr.JStr("Expected object for: "))
    jr.set_field(this, "EMPTY_POINTS", jr.call_static("PrimitiveIntUtil", "getTwoDimensionalArrayInstance_0", []))
    jr.set_field(this, "SHAPE_SEPARATOR", jr.array_of("I", [jr.JInt(1000), jr.JInt(1000)]))
    jr.set_field(this, "CIRCLE_SEGMENTS", jr.as_i(jr.JInt(16)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("SVGAsJSONSimpleLoader", "instance", jr.new("SVGAsJSONSimpleLoader", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("SVGAsJSONSimpleLoader", "instance")
}

fn c1_m22__load(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_svg_as_json] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(l_svg_as_json, jr.JNull)) {
            True -> {
            jr.ret(jr.get_field(this, "EMPTY_POINTS"))
            Nil
        }
            False -> Nil
        }
            jr.try_catch(fn() {
            let l_root = jr.new("JSONObject", [l_svg_as_json])
            let l_svg_value = jr.call(l_root, "opt_1", [jr.get_field(this, "KEY_SVG")])
            let l_svg = case jr.truth(jr.eq(l_svg_value, jr.JNull)) { True -> l_root False -> jr.call(this, "asObject_2", [l_svg_value, jr.get_field(this, "KEY_SVG")]) }
            let l_point_vector = jr.new("BasicArrayListD", [])
            let l_object_array = jr.call(l_svg, "keysAsArray_0", [])
            let l_size = jr.as_i(jr.alen(l_object_array))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                let l_key = jr.aget(l_object_array, jr.get(l_index))
                let l_value = jr.call(l_svg, "opt_1", [l_key])
                case jr.truth(jr.call(jr.get_field(jr.get_field(this, "shapeTypeFactory"), "KEY_LINE"), "equals_1", [l_key])) {
                    True -> {
                    jr.call(this, "addShapes_3", [l_point_vector, l_value, jr.get_field(jr.get_field(this, "shapeTypeFactory"), "LINE")])
                    Nil
                }
                    False -> case jr.truth(jr.call(jr.get_field(this, "shapeTypeFactory"), "equals_1", [l_key])) {
                    True -> {
                    jr.call(this, "addShapes_3", [l_point_vector, l_value, jr.get_field(jr.get_field(this, "shapeTypeFactory"), "CIRCLE")])
                    Nil
                }
                    False -> case jr.truth(case jr.truth(jr.call(jr.get_field(jr.get_field(this, "shapeTypeFactory"), "KEY_RECT"), "equals_1", [l_key])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(jr.get_field(this, "shapeTypeFactory"), "KEY_RECTANGLE"), "equals_1", [l_key]) }) {
                    True -> {
                    jr.call(this, "addShapes_3", [l_point_vector, l_value, jr.get_field(jr.get_field(this, "shapeTypeFactory"), "RECTANGLE")])
                    Nil
                }
                    False -> Nil
                }
                }
                }
                Nil
            })
                Nil
            }
            jr.ret(jr.call(this, "toPoints_1", [l_point_vector]))
            Nil
        }, [#(["JSONException"], fn(l_e) { {
            jr.throw(jr.new("IllegalArgumentException", [jr.get_field(this, "ERROR_PARSE_SVG_JSON"), l_e]))
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_m23__addshapes(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_point_vector, l_value, l_shape_type] = jargs
        case jr.truth(jr.instance_of(l_value, "JSONArray")) {
            True -> {
            let l_array = l_value
            let l_size = jr.as_i(jr.call(l_array, "length_0", []))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.call(this, "addShape_3", [l_point_vector, jr.call(l_array, "opt_1", [jr.get(l_index)]), l_shape_type])
                Nil
            })
                Nil
            }
            Nil
        }
            False -> {
            jr.call(this, "addShape_3", [l_point_vector, l_value, l_shape_type])
            Nil
        }
        }
    jr.JNull
}

fn c1_m24__addshape(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_point_vector, l_value, l_shape_type] = jargs
        let l_shape = jr.call(this, "asObject_2", [l_value, jr.call(l_shape_type, "getName_0", [])])
        case jr.truth(jr.eq(l_shape_type, jr.get_field(jr.get_field(this, "shapeTypeFactory"), "LINE"))) {
            True -> {
            jr.call(this, "addLine_2", [l_point_vector, l_shape])
            Nil
        }
            False -> case jr.truth(jr.eq(l_shape_type, jr.get_field(jr.get_field(this, "shapeTypeFactory"), "CIRCLE"))) {
            True -> {
            jr.call(this, "addCircle_2", [l_point_vector, l_shape])
            Nil
        }
            False -> {
            jr.call(this, "addRectangle_2", [l_point_vector, l_shape])
            Nil
        }
        }
        }
    jr.JNull
}

fn c1_m25__addline(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_point_vector, l_line] = jargs
        jr.call(this, "addPoint_3", [l_point_vector, jr.call(this, "readInt_2", [l_line, jr.get_field(this, "KEY_X1")]), jr.call(this, "readInt_2", [l_line, jr.get_field(this, "KEY_Y1")])])
        jr.call(this, "addPoint_3", [l_point_vector, jr.call(this, "readInt_2", [l_line, jr.get_field(this, "KEY_X2")]), jr.call(this, "readInt_2", [l_line, jr.get_field(this, "KEY_Y2")])])
        jr.call(this, "addSeparator_1", [l_point_vector])
    jr.JNull
}

fn c1_m26__addcircle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_point_vector, l_circle] = jargs
        let l_cx = jr.as_i(jr.call(this, "readInt_2", [l_circle, jr.get_field(this, "KEY_CX")]))
        let l_cy = jr.as_i(jr.call(this, "readInt_2", [l_circle, jr.get_field(this, "KEY_CY")]))
        let l_radius = jr.as_i(jr.call(this, "readInt_2", [l_circle, jr.get_field(this, "KEY_R")]))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.le(jr.get(l_index), jr.get_field(this, "CIRCLE_SEGMENTS")) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_angle = jr.as_d(jr.div(jr.mul(jr.mul(jr.get_static("Math", "PI"), jr.JDouble(2.0)), jr.to_d(jr.get(l_index))), jr.to_d(jr.get_field(this, "CIRCLE_SEGMENTS"))))
            let l_x = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.to_d(l_cx), jr.mul(jr.call_static("Math", "cos_1", [l_angle]), jr.to_d(l_radius)))])))
            let l_y = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.to_d(l_cy), jr.mul(jr.call_static("Math", "sin_1", [l_angle]), jr.to_d(l_radius)))])))
            jr.call(this, "addPoint_3", [l_point_vector, l_x, l_y])
            Nil
        })
            Nil
        }
        jr.call(this, "addSeparator_1", [l_point_vector])
    jr.JNull
}

fn c1_m27__addrectangle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_point_vector, l_rectangle] = jargs
        let l_x = jr.as_i(jr.call(this, "readInt_3", [l_rectangle, jr.get_field(this, "KEY_X"), jr.JInt(0)]))
        let l_y = jr.as_i(jr.call(this, "readInt_3", [l_rectangle, jr.get_field(this, "KEY_Y"), jr.JInt(0)]))
        let l_width = jr.as_i(jr.call(this, "readInt_2", [l_rectangle, jr.get_field(jr.get_field(this, "graphicsStrings"), "WIDTH")]))
        let l_height = jr.as_i(jr.call(this, "readInt_2", [l_rectangle, jr.get_field(jr.get_field(this, "graphicsStrings"), "HEIGHT")]))
        jr.call(this, "addPoint_3", [l_point_vector, l_x, l_y])
        jr.call(this, "addPoint_3", [l_point_vector, jr.add(l_x, l_width), l_y])
        jr.call(this, "addPoint_3", [l_point_vector, jr.add(l_x, l_width), jr.add(l_y, l_height)])
        jr.call(this, "addPoint_3", [l_point_vector, l_x, jr.add(l_y, l_height)])
        jr.call(this, "addPoint_3", [l_point_vector, l_x, l_y])
        jr.call(this, "addSeparator_1", [l_point_vector])
    jr.JNull
}

fn c1_m28__addpoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_point_vector, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.call(l_point_vector, "add_1", [jr.array_of("I", [l_x, l_y])])
    jr.JNull
}

fn c1_m29__addseparator(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_point_vector] = jargs
        jr.call(l_point_vector, "add_1", [jr.array_of("I", [jr.aget(jr.get_field(this, "SHAPE_SEPARATOR"), jr.JInt(0)), jr.aget(jr.get_field(this, "SHAPE_SEPARATOR"), jr.JInt(1))])])
    jr.JNull
}

fn c1_m30__readint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type, l_key] = jargs
        let l_value = jr.call(l_any_type, "get_1", [l_key])
        case jr.truth(jr.eq(l_value, jr.JNull)) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.get_field(this, "ERROR_MISSING_KEY_PREFIX"), l_key)]))
            Nil
        }
            False -> Nil
        }
    jr.as_i(jr.call(this, "toInt_2", [l_value, l_key]))
}

fn c1_m31__readint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type, l_key, l_default_value] = jargs
    let l_default_value = jr.as_i(l_default_value)
    jr.method(fn() {
            jr.try_catch(fn() {
            case jr.truth(jr.call(l_any_type, "has_1", [l_key])) {
                True -> {
                let l_value = jr.call(l_any_type, "get_1", [l_key])
                jr.ret(jr.as_i(jr.call(this, "toInt_2", [l_value, l_key])))
                Nil
            }
                False -> Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(l_e, "printStackTrace_0", [])
            Nil
        } })], fn() { Nil })
            jr.ret(jr.as_i(l_default_value))
        jr.JNull
    })
}

fn c1_m32__toint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value, l_key] = jargs
    jr.method(fn() {
            case jr.truth(jr.instance_of(l_value, "Number")) {
            True -> {
            jr.ret(jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.call(l_value, "doubleValue_0", [])]))))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_value, "String")) {
            True -> {
            jr.ret(jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.call_static("Double", "parseDouble_1", [l_value])]))))
            Nil
        }
            False -> Nil
        }
            jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.get_field(this, "ERROR_INVALID_NUMBER_PREFIX"), l_key)]))
        jr.JNull
    })
}

fn c1_m33__asobject(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value, l_name] = jargs
    jr.method(fn() {
            case jr.truth(jr.instance_of(l_value, "JSONObject")) {
            True -> {
            jr.ret(l_value)
            Nil
        }
            False -> Nil
        }
            jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.get_field(this, "ERROR_EXPECTED_OBJECT_PREFIX"), l_name)]))
        jr.JNull
    })
}

fn c1_m34__topoints(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_point_vector] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(jr.call(l_point_vector, "size_0", []), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_field(this, "EMPTY_POINTS"))
            Nil
        }
            False -> Nil
        }
            let l_points = jr.new_array("I", 2, [jr.call(l_point_vector, "size_0", []), jr.JInt(2)])
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_point_vector, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_point = jr.call(l_point_vector, "get_1", [jr.get(l_index)])
            jr.aset(l_points, jr.get(l_index), l_point)
            Nil
        })
            Nil
        }
            jr.ret(l_points)
        jr.JNull
    })
}

fn c1_m35__main(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_args] = jargs
        let l_svg_as_json = jr.concat(jr.concat(jr.concat(jr.concat(jr.concat(jr.concat(jr.concat(jr.concat(jr.concat(jr.JStr("{\"svg\": {\n"), jr.JStr("    \"rect\": {\n")), jr.JStr("        \"width\": 20,\n")), jr.JStr("        \"fill\": \"#008c00\",\n")), jr.JStr("        \"height\": 20\n")), jr.JStr("    },\n")), jr.JStr("    \"xmlns\": \"http://www.w3.org/2000/svg\",\n")), jr.JStr("    \"width\": 20,\n")), jr.JStr("    \"height\": 20\n")), jr.JStr("}}\n"))
        let l_points = jr.call(jr.call_static("SVGAsJSONSimpleLoader", "getInstance_0", []), "load_1", [l_svg_as_json])
        let l_string_builder = jr.new("StringMaker", [])
        let l_size = jr.as_i(jr.alen(l_points))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_size2 = jr.as_i(jr.alen(jr.aget(l_points, jr.get(l_index))))
            {
                let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                jr.call(l_string_builder, "appendint_1", [jr.to_i(jr.aget(jr.aget(l_points, jr.get(l_index)), jr.get(l_index2)))])
                jr.call(l_string_builder, "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "COMMA")])
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
        jr.call(jr.get_static("System", "out"), "println_1", [jr.call(l_string_builder, "toString_0", [])])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "SVGAsJSONSimpleLoader",
        "org.allbinary.animation.SVGAsJSONSimpleLoader",
        "Object",
        [],
        False,
        [#("graphicsStrings", jr.JNull), #("shapeTypeFactory", jr.JNull), #("KEY_SVG", jr.JNull), #("KEY_X1", jr.JNull), #("KEY_Y1", jr.JNull), #("KEY_X2", jr.JNull), #("KEY_Y2", jr.JNull), #("KEY_CX", jr.JNull), #("KEY_CY", jr.JNull), #("KEY_R", jr.JNull), #("KEY_X", jr.JNull), #("KEY_Y", jr.JNull), #("ERROR_PARSE_SVG_JSON", jr.JNull), #("ERROR_MISSING_KEY_PREFIX", jr.JNull), #("ERROR_INVALID_NUMBER_PREFIX", jr.JNull), #("ERROR_EXPECTED_OBJECT_PREFIX", jr.JNull), #("EMPTY_POINTS", jr.JNull), #("SHAPE_SEPARATOR", jr.JNull), #("CIRCLE_SEGMENTS", jr.JInt(0))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("load_1", ["String"], False, c1_m22__load), 
            jr.Method("addShapes_3", ["BasicArrayList", "Object", "ShapeType"], False, c1_m23__addshapes), 
            jr.Method("addShape_3", ["BasicArrayList", "Object", "ShapeType"], False, c1_m24__addshape), 
            jr.Method("addLine_2", ["BasicArrayList", "JSONObject"], False, c1_m25__addline), 
            jr.Method("addCircle_2", ["BasicArrayList", "JSONObject"], False, c1_m26__addcircle), 
            jr.Method("addRectangle_2", ["BasicArrayList", "JSONObject"], False, c1_m27__addrectangle), 
            jr.Method("addPoint_3", ["BasicArrayList", "int", "int"], False, c1_m28__addpoint), 
            jr.Method("addSeparator_1", ["BasicArrayList"], False, c1_m29__addseparator), 
            jr.Method("readInt_2", ["JSONObject", "String"], False, c1_m30__readint), 
            jr.Method("readInt_3", ["JSONObject", "String", "int"], False, c1_m31__readint), 
            jr.Method("toInt_2", ["Object", "String"], False, c1_m32__toint), 
            jr.Method("asObject_2", ["Object", "String"], False, c1_m33__asobject), 
            jr.Method("toPoints_1", ["BasicArrayList"], False, c1_m34__topoints), 
            jr.Method("main_1", ["StringArr"], True, c1_m35__main), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

