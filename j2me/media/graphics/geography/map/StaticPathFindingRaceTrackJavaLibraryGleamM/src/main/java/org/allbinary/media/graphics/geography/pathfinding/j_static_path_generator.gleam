// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class StaticPathGenerator

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "basicArrayListUtil", jr.call_static("BasicArrayListUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_total_paths] = jargs
    let l_total_paths = jr.as_i(l_total_paths)
    jr.JNull
}

fn c1_m5__getgeographicmapcellpositionlistfrombasicgeographicmapcellpositionlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_cell_position_factory, l_path_list] = jargs
        let l_list = jr.new("BasicArrayListD", [])
        let l_size = jr.as_i(jr.call(l_path_list, "size_0", []))
        let l_basic_geographic_map_cell_position = jr.cell(jr.JNull)
        let l_geographic_map_cell_position = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_basic_geographic_map_cell_position, jr.call(l_path_list, "get_1", [jr.get(l_index)]))
            jr.set(l_geographic_map_cell_position, jr.call(l_geographic_map_cell_position_factory, "getAt_2", [jr.call(jr.get(l_basic_geographic_map_cell_position), "getColumn_0", []), jr.call(jr.get(l_basic_geographic_map_cell_position), "getRow_0", [])]))
            jr.call(l_list, "add_1", [jr.get(l_geographic_map_cell_position)])
            Nil
        })
            Nil
        }
    l_list
}

fn c1_m6__createlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface, l_geographic_map_cell_history, l_path_finding_info, l_total_paths] = jargs
    let l_total_paths = jr.as_i(l_total_paths)
    jr.method(fn() {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.try_catch(fn() {
            let l_path_cache_factory = jr.call_static("PathCacheFactory", "getInstance_0", [])
            let l_map_id_integer = jr.call(jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", []), "getDataId_0", [])
            let l_list = jr.cell(jr.call(l_path_cache_factory, "getOrCreate_1", [l_map_id_integer]))
            case jr.truth(jr.eq(jr.get(l_list), jr.call(jr.get_field(this, "basicArrayListUtil"), "getImmutableInstance_0", []))) {
                True -> {
                jr.set(l_list, jr.new("BasicArrayListD", []))
                let l_small_integer_singleton_factory = jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", [])
                let l_geographic_map_cell_position_factory = jr.call(l_geographic_map_interface, "getGeographicMapCellPositionFactory_0", [])
                let l_id = jr.as_i(jr.add(jr.get_field(jr.call_static("GeographicPathData", "getInstance_0", []), "OFFSET"), jr.call(l_map_id_integer, "intValue_0", [])))
                let l_basic_list = jr.call(l_path_cache_factory, "getOrCreate_1", [jr.call(l_small_integer_singleton_factory, "getAt_1", [l_id])])
                let l_size = jr.as_i(jr.call(l_basic_list, "size_0", []))
                let l_path_list = jr.cell(jr.JNull)
                {
                    let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                    jr.set(l_path_list, jr.call(this, "getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2", [l_geographic_map_cell_position_factory, jr.call(l_basic_list, "get_1", [jr.get(l_index)])]))
                    jr.call(jr.get(l_list), "add_1", [jr.get(l_path_list)])
                    Nil
                })
                    Nil
                }
                jr.call(l_path_cache_factory, "add_2", [l_map_id_integer, jr.get(l_list)])
                jr.call(l_path_cache_factory, "remove_1", [jr.call(l_small_integer_singleton_factory, "getAt_1", [l_id])])
                Nil
            }
                False -> Nil
            }
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("Using Cached Path(s): ")]), "append_1", [jr.call(jr.call_static("StringUtil", "getInstance_0", []), "toString_1", [jr.get(l_list)])]), "toString_0", []), this, jr.get_field(l_common_strings, "GET_INSTANCE")])
            jr.ret(jr.get(l_list))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.get_field(l_common_strings, "GET_INSTANCE"), l_e])
            jr.ret(jr.new("BasicArrayListD", []))
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.call_static("PreLogUtil", "put_3", [jr.JStr("Using Static Path Finding"), this, jr.get_field(jr.call_static("CommonStrings", "getInstance_0", []), "CONSTRUCTOR")])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "StaticPathGenerator",
        "org.allbinary.media.graphics.geography.pathfinding.StaticPathGenerator",
        "Object",
        ["PathGeneratorInterface"],
        False,
        [#("logUtil", jr.JNull), #("basicArrayListUtil", jr.JNull)],
        [],
        [
            jr.Method("init_2", ["Object", "int"], False, c1_m4__init), 
            jr.Method("getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2", ["BasicGeographicMapCellPositionFactory", "BasicArrayList"], False, c1_m5__getgeographicmapcellpositionlistfrombasicgeographicmapcellpositionlist), 
            jr.Method("createList_4", ["BasicGeographicMap", "GeographicMapCellHistory", "PathFindingInfo", "int"], False, c1_m6__createlist), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

