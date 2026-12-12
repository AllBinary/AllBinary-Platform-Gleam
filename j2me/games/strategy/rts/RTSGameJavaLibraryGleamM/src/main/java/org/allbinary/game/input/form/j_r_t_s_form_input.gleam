// Generated Code Do Not Modify
// package org.allbinary.game.input.form
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RTSFormInput

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "groupCommonFactory", jr.call_static("GroupCommonFactory", "getInstance_0", []))
    jr.set_field(this, "hashtable", jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", []))
    jr.set_field(this, "newUnconstructedRTSLayerInterfaceArray", jr.new_array("L", 1, [jr.JInt(7)]))
    jr.set_field(this, "selectedGeographicCellPosition", jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
    jr.set_field(this, "selectedStickyItem", jr.call_static("ABCustomItem", "getNullInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m11__setallbinarygamelayermanager(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager] = jargs
    jr.JNull
}

fn c1_m12__processatpoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_point] = jargs
    jr.method(fn() {
            let l_index = jr.as_i(jr.call(this, "getIndexAt_2", [l_rts_player_layer_interface, l_point]))
            case jr.truth(jr.lt(l_index, jr.JInt(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_scroll_selection_form = jr.call(l_rts_player_layer_interface, "getCurrentScrollSelectionForm_0", [])
            let l_item = jr.call(l_scroll_selection_form, "get_1", [l_index])
            case jr.truth(jr.eq(l_item, jr.JNull)) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call(this, "processGameSpecific_5", [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_item, l_index])
        jr.JNull
    })
}

fn c1_m13__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_manager] = jargs
        jr.call(this, "setAllBinaryGameLayerManager_1", [l_layer_manager])
    jr.JNull
}

fn c1_m14__processgamespecific(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_item, l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.JNull
}

fn c1_m15__processsticky(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_point] = jargs
    jr.method(fn() {
            let l_index = jr.as_i(jr.call(this, "getIndexAt_2", [l_rts_player_layer_interface, l_point]))
            case jr.truth(jr.lt(l_index, jr.JInt(0))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_scroll_selection_form = jr.call(l_rts_player_layer_interface, "getCurrentScrollSelectionForm_0", [])
            let l_item = jr.call(l_scroll_selection_form, "get_1", [l_index])
            case jr.truth(jr.eq(l_item, jr.JNull)) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.call(this, "processStickyGameSpecific_5", [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_item, l_index])
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m16__processstickygamespecific(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_item, l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.JNull
}

fn c1_m17__getitemat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_player_layer_interface, l_point] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("Point: ")]), "append_1", [jr.call(jr.call_static("StringUtil", "getInstance_0", []), "toString_1", [l_point])]), "toString_0", []), this, jr.JStr("getItemAt")])
        let l_scroll_selection_form = jr.call(l_rts_player_layer_interface, "getCurrentScrollSelectionForm_0", [])
    jr.call(l_scroll_selection_form, "getSelectedItem_1", [l_point])
}

fn c1_m18__getindexat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rts_player_layer_interface, l_point] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("Point: ")]), "append_1", [jr.call(jr.call_static("StringUtil", "getInstance_0", []), "toString_1", [l_point])]), "toString_0", []), this, jr.JStr("getItemAt")])
        let l_scroll_selection_form = jr.call(l_rts_player_layer_interface, "getCurrentScrollSelectionForm_0", [])
    jr.as_i(jr.call(l_scroll_selection_form, "getSelectedIndexForPoint_1", [l_point]))
}

fn c1_m19__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_manager, l_a_item, l_geographic_map_cell_position] = jargs
    jr.method(fn() {
            let l_item = l_a_item
            let l_layer_interface_factory_interface = jr.call(l_item, "getLayerInterfaceFactoryInterface_0", [])
            let l_cell_point = jr.call(l_geographic_map_cell_position, "getPoint_0", [])
            case jr.truth(jr.ne(l_layer_interface_factory_interface, jr.JNull)) {
            True -> {
            jr.call(jr.get_field(this, "hashtable"), "put_2", [jr.get_static("AllBinaryGameLayerManager", "ID"), l_layer_manager])
            jr.ret(jr.call(l_layer_interface_factory_interface, "getNextInstance_4", [jr.call(this, "getHashtable_0", []), jr.call(l_cell_point, "getX_0", []), jr.call(l_cell_point, "getY_0", []), jr.call(l_cell_point, "getZ_0", [])]))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
        jr.JNull
    })
}

fn c1_m20__getselectedgeographiccellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "selectedGeographicCellPosition")
}

fn c1_m21__setselectedgeographiccellposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_selected_geographic_cell_position] = jargs
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("Selected GeographicMapCellPosition: ")]), "append_1", [jr.call(l_selected_geographic_cell_position, "toString_0", [])]), "toString_0", []), this, jr.JStr("setSelectedGeographicCellPosition")])
        jr.set_field(this, "selectedGeographicCellPosition", l_selected_geographic_cell_position)
    jr.JNull
}

fn c1_m22__isstickyitemselected(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "stickyItemSelected")
}

fn c1_m23__setstickyitemselected(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_sticky_item_selected] = jargs
        jr.set_field(this, "stickyItemSelected", l_sticky_item_selected)
    jr.JNull
}

fn c1_m24__getselectedstickyitem(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "selectedStickyItem")
}

fn c1_m25__setselectedstickyitem(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_selected_sticky_item] = jargs
        jr.set_field(this, "selectedStickyItem", l_selected_sticky_item)
    jr.JNull
}

fn c1_m26__getselectedstickyitemindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "selectedStickyItemIndex"))
}

fn c1_m27__setselectedstickyitemindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_selected_sticky_item_index] = jargs
    let l_selected_sticky_item_index = jr.as_i(l_selected_sticky_item_index)
        jr.set_field(this, "selectedStickyItemIndex", jr.as_i(l_selected_sticky_item_index))
    jr.JNull
}

fn c1_m28__gethashtable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "hashtable")
}

fn c1_jinit10(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_group_interface_array] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_size = jr.as_i(jr.alen(jr.get_field(this, "newUnconstructedRTSLayerInterfaceArray")))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.aset(jr.get_field(this, "newUnconstructedRTSLayerInterfaceArray"), jr.get(l_index), jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", []))
            Nil
        })
            Nil
        }
        jr.set_field(this, "groupInterfaceArray", l_group_interface_array)
        jr.call(jr.get_field(this, "hashtable"), "put_2", [jr.get_field(jr.call_static("DirectionFactory", "getInstance_0", []), "NAME"), jr.get_field(jr.call_static("DirectionFactory", "getInstance_0", []), "DOWN")])
        case jr.truth(jr.ne(l_group_interface_array, jr.JNull)) {
            True -> {
            jr.call(jr.get_field(this, "hashtable"), "put_2", [jr.get_field(jr.get_field(this, "groupCommonFactory"), "ID"), l_group_interface_array])
            Nil
        }
            False -> Nil
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RTSFormInput",
        "org.allbinary.game.input.form.RTSFormInput",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("groupCommonFactory", jr.JNull), #("hashtable", jr.JNull), #("newUnconstructedRTSLayerInterfaceArray", jr.JNull), #("groupInterfaceArray", jr.JNull), #("selectedGeographicCellPosition", jr.JNull), #("stickyItemSelected", jr.JBool(False)), #("selectedStickyItemIndex", jr.JInt(0)), #("selectedStickyItem", jr.JNull)],
        [],
        [
            jr.Method("setAllBinaryGameLayerManager_1", ["AllBinaryGameLayerManager"], False, c1_m11__setallbinarygamelayermanager), 
            jr.Method("processAtPoint_4", ["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "GPoint"], False, c1_m12__processatpoint), 
            jr.Method("process_1", ["AllBinaryLayerManager"], False, c1_m13__process), 
            jr.Method("processGameSpecific_5", ["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "ABCustomItem", "int"], False, c1_m14__processgamespecific), 
            jr.Method("processSticky_4", ["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "GPoint"], False, c1_m15__processsticky), 
            jr.Method("processStickyGameSpecific_5", ["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "ABCustomItem", "int"], False, c1_m16__processstickygamespecific), 
            jr.Method("getItemAt_2", ["RTSPlayerLayerInterface", "GPoint"], False, c1_m17__getitemat), 
            jr.Method("getIndexAt_2", ["RTSPlayerLayerInterface", "GPoint"], False, c1_m18__getindexat), 
            jr.Method("getInstance_3", ["AllBinaryLayerManager", "ABCustomItem", "GeographicMapCellPosition"], False, c1_m19__getinstance), 
            jr.Method("getSelectedGeographicCellPosition_0", [], False, c1_m20__getselectedgeographiccellposition), 
            jr.Method("setSelectedGeographicCellPosition_1", ["GeographicMapCellPosition"], False, c1_m21__setselectedgeographiccellposition), 
            jr.Method("isStickyItemSelected_0", [], False, c1_m22__isstickyitemselected), 
            jr.Method("setStickyItemSelected_1", ["boolean"], False, c1_m23__setstickyitemselected), 
            jr.Method("getSelectedStickyItem_0", [], False, c1_m24__getselectedstickyitem), 
            jr.Method("setSelectedStickyItem_1", ["ABCustomItem"], False, c1_m25__setselectedstickyitem), 
            jr.Method("getSelectedStickyItemIndex_0", [], False, c1_m26__getselectedstickyitemindex), 
            jr.Method("setSelectedStickyItemIndex_1", ["int"], False, c1_m27__setselectedstickyitemindex), 
            jr.Method("getHashtable_0", [], False, c1_m28__gethashtable), 
            jr.Method("jinit_1", ["GameGroupArr"], False, c1_jinit10)],
        c1_jfields,
        c1_jclinit,
    )
}

