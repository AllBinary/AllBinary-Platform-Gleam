// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BasicGeographicMap

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "mathUtil", jr.call_static("MathUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("BasicGeographicMap", "NULL_BASIC_GEOGRAPHIC_MAP_ARRAY", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_m7__getcellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_direction, l_old_geographic_map_cell_position] = jargs
    let l_direction = jr.as_i(l_direction)
    jr.method(fn() {
            {
        jr.switch(l_direction, [
        #(False, [jr.JInt(0)], fn() {
                jr.ret(jr.call(jr.get_field(this, "geographicMapCellPositionFactory"), "getAt_2", [jr.sub(jr.call(l_old_geographic_map_cell_position, "getColumn_0", []), jr.JInt(1)), jr.call(l_old_geographic_map_cell_position, "getRow_0", [])]))
            Nil
        }),
        #(False, [jr.JInt(1)], fn() {
                jr.ret(jr.call(jr.get_field(this, "geographicMapCellPositionFactory"), "getAt_2", [jr.add(jr.call(l_old_geographic_map_cell_position, "getColumn_0", []), jr.JInt(1)), jr.call(l_old_geographic_map_cell_position, "getRow_0", [])]))
            Nil
        }),
        #(False, [jr.JInt(2)], fn() {
                jr.ret(jr.call(jr.get_field(this, "geographicMapCellPositionFactory"), "getAt_2", [jr.call(l_old_geographic_map_cell_position, "getColumn_0", []), jr.sub(jr.call(l_old_geographic_map_cell_position, "getRow_0", []), jr.JInt(1))]))
            Nil
        }),
        #(False, [jr.JInt(3)], fn() {
                jr.ret(jr.call(jr.get_field(this, "geographicMapCellPositionFactory"), "getAt_2", [jr.call(l_old_geographic_map_cell_position, "getColumn_0", []), jr.add(jr.call(l_old_geographic_map_cell_position, "getRow_0", []), jr.JInt(1))]))
            Nil
        }),
        #(True, [], fn() {
                jr.throw(jr.new("Exception", [jr.JStr("Only Four Directions")]))
            Nil
        })])
        Nil
        }
        jr.JNull
    })
}

fn c1_m8__getcellpositionnothrow(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_direction, l_old_geographic_map_cell_position] = jargs
    let l_direction = jr.as_i(l_direction)
    jr.method(fn() {
            {
        jr.switch(l_direction, [
        #(False, [jr.JInt(0)], fn() {
                case jr.truth(jr.ge(jr.sub(jr.call(l_old_geographic_map_cell_position, "getColumn_0", []), jr.JInt(1)), jr.JInt(0))) {
                    True -> {
                    jr.ret(jr.call(jr.get_field(this, "geographicMapCellPositionFactory"), "getAt_2", [jr.sub(jr.call(l_old_geographic_map_cell_position, "getColumn_0", []), jr.JInt(1)), jr.call(l_old_geographic_map_cell_position, "getRow_0", [])]))
                    Nil
                }
                    False -> {
                    jr.ret(jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
                    Nil
                }
                }
            Nil
        }),
        #(False, [jr.JInt(1)], fn() {
                case jr.truth(jr.lt(jr.add(jr.call(l_old_geographic_map_cell_position, "getColumn_0", []), jr.JInt(1)), jr.call(jr.call(this, "getAllBinaryTiledLayer_0", []), "getColumns_0", []))) {
                    True -> {
                    jr.ret(jr.call(jr.get_field(this, "geographicMapCellPositionFactory"), "getAt_2", [jr.add(jr.call(l_old_geographic_map_cell_position, "getColumn_0", []), jr.JInt(1)), jr.call(l_old_geographic_map_cell_position, "getRow_0", [])]))
                    Nil
                }
                    False -> {
                    jr.ret(jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
                    Nil
                }
                }
            Nil
        }),
        #(False, [jr.JInt(2)], fn() {
                case jr.truth(jr.ge(jr.sub(jr.call(l_old_geographic_map_cell_position, "getRow_0", []), jr.JInt(1)), jr.JInt(0))) {
                    True -> {
                    jr.ret(jr.call(jr.get_field(this, "geographicMapCellPositionFactory"), "getAt_2", [jr.call(l_old_geographic_map_cell_position, "getColumn_0", []), jr.sub(jr.call(l_old_geographic_map_cell_position, "getRow_0", []), jr.JInt(1))]))
                    Nil
                }
                    False -> {
                    jr.ret(jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
                    Nil
                }
                }
            Nil
        }),
        #(False, [jr.JInt(3)], fn() {
                case jr.truth(jr.lt(jr.add(jr.call(l_old_geographic_map_cell_position, "getRow_0", []), jr.JInt(1)), jr.call(jr.call(this, "getAllBinaryTiledLayer_0", []), "getRows_0", []))) {
                    True -> {
                    jr.ret(jr.call(jr.get_field(this, "geographicMapCellPositionFactory"), "getAt_2", [jr.call(l_old_geographic_map_cell_position, "getColumn_0", []), jr.add(jr.call(l_old_geographic_map_cell_position, "getRow_0", []), jr.JInt(1))]))
                    Nil
                }
                    False -> {
                    jr.ret(jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
                    Nil
                }
                }
            Nil
        }),
        #(True, [], fn() {
                jr.ret(jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
            Nil
        })])
        Nil
        }
        jr.JNull
    })
}

fn c1_m9__isoffourdirections(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_old_geographic_map_cell_position, l_new_geographic_map_cell_position] = jargs
    jr.method(fn() {
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), jr.JInt(4)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            case jr.truth(jr.eq(l_new_geographic_map_cell_position, jr.call(this, "getCellPositionNoThrow_2", [jr.get(l_index), l_old_geographic_map_cell_position]))) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m10__getcellpositionatxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_all_binary_tiled_layer = jr.call(this, "getAllBinaryTiledLayer_0", [])
        let l_i__column = jr.as_i(jr.call(jr.get_field(this, "mathUtil"), "abs_1", [jr.div(l_x, jr.call(l_all_binary_tiled_layer, "getCellHeight_0", []))]))
        let l_i__row = jr.as_i(jr.call(jr.get_field(this, "mathUtil"), "abs_1", [jr.div(l_y, jr.call(l_all_binary_tiled_layer, "getCellWidth_0", []))]))
    jr.call(jr.get_field(this, "geographicMapCellPositionFactory"), "getAt_2", [l_i__column, l_i__row])
}

fn c1_m11__getcellpositionatxynothrow(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            let l_all_binary_tiled_layer = jr.call(this, "getAllBinaryTiledLayer_0", [])
            let l_i__column = jr.as_i(jr.call(jr.get_field(this, "mathUtil"), "abs_1", [jr.div(l_x, jr.call(l_all_binary_tiled_layer, "getCellHeight_0", []))]))
            let l_i__row = jr.as_i(jr.call(jr.get_field(this, "mathUtil"), "abs_1", [jr.div(l_y, jr.call(l_all_binary_tiled_layer, "getCellWidth_0", []))]))
            case jr.truth(case jr.truth(jr.gt(jr.call(l_all_binary_tiled_layer, "getColumns_0", []), l_i__column)) { True -> jr.gt(jr.call(l_all_binary_tiled_layer, "getRows_0", []), l_i__row) False -> jr.JBool(False) }) {
            True -> {
            jr.try_catch(fn() {
                jr.ret(jr.call(jr.get_field(this, "geographicMapCellPositionFactory"), "getAt_2", [l_i__column, l_i__row]))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.ret(jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
                Nil
            } })], fn() { Nil })
            Nil
        }
            False -> {
            jr.ret(jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m12__isonmap(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position] = jargs
    jr.method(fn() {
            let l_all_binary_tiled_layer = jr.call(this, "getAllBinaryTiledLayer_0", [])
            let l_i__column = jr.as_i(jr.call(l_geographic_map_cell_position, "getColumn_0", []))
            let l_i__row = jr.as_i(jr.call(l_geographic_map_cell_position, "getRow_0", []))
            case jr.truth(case jr.truth(jr.gt(jr.call(l_all_binary_tiled_layer, "getColumns_0", []), l_i__column)) { True -> jr.gt(jr.call(l_all_binary_tiled_layer, "getRows_0", []), l_i__row) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(False))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m13__getcellpositionatnothrow(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_x2, l_y2, l_geographic_map_cell_position_list] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_x2 = jr.as_i(l_x2)
    let l_y2 = jr.as_i(l_y2)
        jr.call(l_geographic_map_cell_position_list, "clear_0", [])
        let l_all_binary_tiled_layer = jr.call(this, "getAllBinaryTiledLayer_0", [])
        let l_i__column_min = jr.as_i(jr.call(jr.get_field(this, "mathUtil"), "abs_1", [jr.div(l_x, jr.call(l_all_binary_tiled_layer, "getCellHeight_0", []))]))
        let l_i__row_min = jr.as_i(jr.call(jr.get_field(this, "mathUtil"), "abs_1", [jr.div(l_y, jr.call(l_all_binary_tiled_layer, "getCellWidth_0", []))]))
        let l_i__column_max = jr.as_i(jr.add(jr.call(jr.get_field(this, "mathUtil"), "abs_1", [jr.div(l_x2, jr.call(l_all_binary_tiled_layer, "getCellHeight_0", []))]), jr.JInt(1)))
        let l_i__row_max = jr.as_i(jr.add(jr.call(jr.get_field(this, "mathUtil"), "abs_1", [jr.div(l_y2, jr.call(l_all_binary_tiled_layer, "getCellWidth_0", []))]), jr.JInt(1)))
        {
            let l_column_index = jr.cell(jr.as_i(l_i__column_min))
            jr.for_loop("", fn() { jr.lt(jr.get(l_column_index), l_i__column_max) }, fn() { jr.incr(fn() { jr.get(l_column_index) }, fn(jv) { jr.set(l_column_index, jv) }, 1, True) Nil }, fn() {
            {
                let l_row_index = jr.cell(jr.as_i(l_i__row_min))
                jr.for_loop("", fn() { jr.lt(jr.get(l_row_index), l_i__row_max) }, fn() { jr.incr(fn() { jr.get(l_row_index) }, fn(jv) { jr.set(l_row_index, jv) }, 1, True) Nil }, fn() {
                case jr.truth(case jr.truth(jr.gt(jr.call(l_all_binary_tiled_layer, "getColumns_0", []), jr.get(l_column_index))) { True -> jr.gt(jr.call(l_all_binary_tiled_layer, "getRows_0", []), jr.get(l_row_index)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(l_geographic_map_cell_position_list, "add_1", [jr.call(jr.get_field(this, "geographicMapCellPositionFactory"), "getAt_2", [jr.get(l_column_index), jr.get(l_row_index)])])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
    l_geographic_map_cell_position_list
}

fn c1_m14__getcellpositionsat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_current_cell_position_array, l_cell_position_array] = jargs
        let l_has_changed = jr.cell(jr.JBool(False))
        let l_size = jr.as_i(jr.alen(l_cell_position_array))
        let l_size2 = jr.as_i(jr.alen(jr.aget(l_cell_position_array, jr.JInt(0))))
        let l_x_portion = jr.as_i(jr.div(jr.call(l_layer, "getXP_0", []), jr.sub(l_size, jr.JInt(1))))
        let l_y_portion = jr.as_i(jr.div(jr.call(l_layer, "getYP_0", []), jr.sub(l_size, jr.JInt(1))))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            {
                let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_index2), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                let l_x = jr.as_i(jr.mul(l_x_portion, jr.get(l_index)))
                let l_y = jr.as_i(jr.mul(l_y_portion, jr.get(l_index)))
                jr.aset(jr.aget(l_cell_position_array, jr.get(l_index)), jr.get(l_index2), jr.call(this, "getCellPositionAtXY_2", [l_x, l_y]))
                case jr.truth(jr.ne(jr.aget(jr.aget(l_current_cell_position_array, jr.get(l_index)), jr.get(l_index2)), jr.aget(jr.aget(l_cell_position_array, jr.get(l_index)), jr.get(l_index2)))) {
                    True -> {
                    jr.set(l_has_changed, jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
    jr.get(l_has_changed)
}

fn c1_m15__getcelltypeatxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_cell_position = jr.call(this, "getCellPositionAtXY_2", [l_x, l_y])
    jr.call(this, "getCellTypeAt_1", [l_cell_position])
}

fn c1_m16__getgeographicmapcellpositionfactory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "geographicMapCellPositionFactory")
}

fn c1_m17__getgeographicmapcellpositionfactoryinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "geographicMapCellPositionFactoryInterface")
}

fn c1_m18__getgeographicmapcelltypefactory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "geographicMapCellTypeFactory_BasicGeographicMap")
}

fn c1_m19__getid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call_super("SimpleGeographicMap", this, "getId_0", [])
}

fn c1_m20__getname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call_super("SimpleGeographicMap", this, "getName_0", [])
}

fn c1_m21__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_super("SimpleGeographicMap", this, "reset_0", [])
    jr.JNull
}

fn c1_m22__getallbinarytiledlayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call_super("SimpleGeographicMap", this, "getAllBinaryTiledLayer_0", [])
}

fn c1_m23__getcelltypefrommapcelltypeint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell_type_id] = jargs
    let l_cell_type_id = jr.as_i(l_cell_type_id)
    jr.as_i(jr.call_super("SimpleGeographicMap", this, "getCellTypeFromMapCellTypeInt_1", [l_cell_type_id]))
}

fn c1_m24__getcelltypeat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell_position] = jargs
    jr.call_super("SimpleGeographicMap", this, "getCellTypeAt_1", [l_cell_position])
}

fn c1_m25__getforegroundbasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call_super("SimpleGeographicMap", this, "getForegroundBasicColor_0", [])
}

fn c1_m26__getbackgroundbasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call_super("SimpleGeographicMap", this, "getBackgroundBasicColor_0", [])
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_name, l_cell_type_id_to_geographic_map_cell_type, l_tiled_layer, l_foreground_basic_color, l_background_basic_color, l_geographic_map_cell_position_factory_interface, l_geographic_map_cell_position_base_factory, l_geographic_map_cell_type_factory] = jargs
        jr.super_init("SimpleGeographicMap", this, [l_id, l_name, l_cell_type_id_to_geographic_map_cell_type, l_tiled_layer, l_foreground_basic_color, l_background_basic_color])
        c1_jfields(this)
        jr.set_field(this, "geographicMapCellPositionFactoryInterface", l_geographic_map_cell_position_factory_interface)
        jr.set_field(this, "geographicMapCellPositionFactory", jr.call(l_geographic_map_cell_position_base_factory, "getInstance_1", [this]))
        jr.set_field(this, "geographicMapCellTypeFactory_BasicGeographicMap", l_geographic_map_cell_type_factory)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BasicGeographicMap",
        "org.allbinary.media.graphics.geography.map.BasicGeographicMap",
        "SimpleGeographicMap",
        ["GeographicMapInterface"],
        False,
        [#("mathUtil", jr.JNull), #("geographicMapCellPositionFactory", jr.JNull), #("geographicMapCellPositionFactoryInterface", jr.JNull), #("geographicMapCellTypeFactory_BasicGeographicMap", jr.JNull)],
        [#("NULL_BASIC_GEOGRAPHIC_MAP_ARRAY", jr.JNull)],
        [
            jr.Method("getCellPosition_2", ["int", "GeographicMapCellPosition"], False, c1_m7__getcellposition), 
            jr.Method("getCellPositionNoThrow_2", ["int", "GeographicMapCellPosition"], False, c1_m8__getcellpositionnothrow), 
            jr.Method("isOfFourDirections_2", ["GeographicMapCellPosition", "GeographicMapCellPosition"], False, c1_m9__isoffourdirections), 
            jr.Method("getCellPositionAtXY_2", ["int", "int"], False, c1_m10__getcellpositionatxy), 
            jr.Method("getCellPositionAtXYNoThrow_2", ["int", "int"], False, c1_m11__getcellpositionatxynothrow), 
            jr.Method("isOnMap_1", ["GeographicMapCellPosition"], False, c1_m12__isonmap), 
            jr.Method("getCellPositionAtNoThrow_5", ["int", "int", "int", "int", "BasicArrayList"], False, c1_m13__getcellpositionatnothrow), 
            jr.Method("getCellPositionsAt_3", ["Layer", "GeographicMapCellPositionArrArr", "GeographicMapCellPositionArrArr"], False, c1_m14__getcellpositionsat), 
            jr.Method("getCellTypeAtXY_2", ["int", "int"], False, c1_m15__getcelltypeatxy), 
            jr.Method("getGeographicMapCellPositionFactory_0", [], False, c1_m16__getgeographicmapcellpositionfactory), 
            jr.Method("getGeographicMapCellPositionFactoryInterface_0", [], False, c1_m17__getgeographicmapcellpositionfactoryinterface), 
            jr.Method("getGeographicMapCellTypeFactory_0", [], False, c1_m18__getgeographicmapcelltypefactory), 
            jr.Method("getId_0", [], False, c1_m19__getid), 
            jr.Method("getName_0", [], False, c1_m20__getname), 
            jr.Method("reset_0", [], False, c1_m21__reset), 
            jr.Method("getAllBinaryTiledLayer_0", [], False, c1_m22__getallbinarytiledlayer), 
            jr.Method("getCellTypeFromMapCellTypeInt_1", ["int"], False, c1_m23__getcelltypefrommapcelltypeint), 
            jr.Method("getCellTypeAt_1", ["GeographicMapCellPosition"], False, c1_m24__getcelltypeat), 
            jr.Method("getForegroundBasicColor_0", [], False, c1_m25__getforegroundbasiccolor), 
            jr.Method("getBackgroundBasicColor_0", [], False, c1_m26__getbackgroundbasiccolor), 
            jr.Method("jinit_9", ["Integer", "String", "intArr", "AllBinaryTiledLayer", "BasicColor", "BasicColor", "GeographicMapCellPositionFactoryInterface", "GeographicMapCellPositionBaseFactory", "GeographicMapCellTypeFactory"], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

