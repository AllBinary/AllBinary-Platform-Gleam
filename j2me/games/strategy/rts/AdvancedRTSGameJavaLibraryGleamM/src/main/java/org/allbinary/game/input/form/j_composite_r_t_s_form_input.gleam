// Generated Code Do Not Modify
// package org.allbinary.game.input.form
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class CompositeRTSFormInput

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__setallbinarygamelayermanager(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager] = jargs
        jr.call_super("RTSFormInput", this, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
        let l_geographic_map_composite_interface = l_all_binary_game_layer_manager
        let l_geographic_map_interface = jr.aget(jr.call(l_geographic_map_composite_interface, "getGeographicMapInterface_0", []), jr.JInt(0))
        let l_size = jr.as_i(jr.alen(jr.get_field(this, "rtsFormInputArray")))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.aget(jr.get_field(this, "rtsFormInputArray"), jr.get(l_index)), "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m6__processatpoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_point] = jargs
        let l_scroll_selection_form = jr.call(l_rts_player_layer_interface, "getCurrentScrollSelectionForm_0", [])
        let l_index = jr.as_i(jr.call(l_scroll_selection_form, "getSelectedIndexForPoint_1", [l_point]))
        case jr.truth(case jr.truth(jr.call(this, "isStickyItemSelected_0", [])) { True -> jr.eq(l_associated_rts_layer, jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", [])) False -> jr.JBool(False) }) {
            True -> {
            case jr.truth(jr.le(jr.call(this, "getSelectedStickyItemIndex_0", []), jr.aget(jr.get_field(this, "itemIndex"), jr.JInt(0)))) {
                True -> {
                jr.call(jr.aget(jr.get_field(this, "rtsFormInputArray"), jr.JInt(0)), "processAtPoint_4", [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_point])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> case jr.truth(jr.gt(l_index, jr.aget(jr.get_field(this, "itemIndex"), jr.JInt(0)))) {
            True -> {
            jr.call(jr.aget(jr.get_field(this, "rtsFormInputArray"), jr.JInt(1)), "processAtPoint_4", [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_point])
            Nil
        }
            False -> Nil
        }
        }
    jr.JNull
}

fn c1_m7__processgamespecific(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_item, l_index] = jargs
    let l_index = jr.as_i(l_index)
        let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
        jr.call(jr.get_inherited(this, "CompositeRTSFormInput", "logUtil"), "putF_3", [jr.concat(jr.concat(jr.concat(jr.get_field(jr.call_static("CommonLabels", "getInstance_0", []), "INDEX_LABEL"), l_index), jr.JStr(" > ")), jr.aget(jr.get_field(this, "itemIndex"), jr.JInt(0))), this, jr.get_field(l_common_strings, "PROCESS")])
        case jr.truth(case jr.truth(jr.call(this, "isStickyItemSelected_0", [])) { True -> jr.eq(l_associated_rts_layer, jr.call_static("CollidableDestroyableDamageableLayer", "getNullInstance_0", [])) False -> jr.JBool(False) }) {
            True -> {
            case jr.truth(jr.le(jr.call(this, "getSelectedStickyItemIndex_0", []), jr.aget(jr.get_field(this, "itemIndex"), jr.JInt(0)))) {
                True -> {
                jr.call(jr.aget(jr.get_field(this, "rtsFormInputArray"), jr.JInt(0)), "processGameSpecific_5", [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_item, l_index])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> case jr.truth(jr.gt(l_index, jr.aget(jr.get_field(this, "itemIndex"), jr.JInt(0)))) {
            True -> {
            jr.call(jr.aget(jr.get_field(this, "rtsFormInputArray"), jr.JInt(1)), "processGameSpecific_5", [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_item, l_index])
            Nil
        }
            False -> Nil
        }
        }
    jr.JNull
}

fn c1_m8__processsticky(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_point] = jargs
    jr.call(jr.aget(jr.get_field(this, "rtsFormInputArray"), jr.JInt(0)), "processSticky_4", [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_point])
}

fn c1_m9__processstickygamespecific(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_item, l_index] = jargs
    let l_index = jr.as_i(l_index)
        jr.call(jr.aget(jr.get_field(this, "rtsFormInputArray"), jr.JInt(0)), "processStickyGameSpecific_5", [l_associated_rts_layer, l_rts_player_layer_interface, l_layer_manager, l_item, l_index])
    jr.JNull
}

fn c1_m10__getselectedstickyitemindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "rtsFormInputArray"), jr.JInt(0)), "getSelectedStickyItemIndex_0", []))
}

fn c1_m11__isstickyitemselected(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.aget(jr.get_field(this, "rtsFormInputArray"), jr.JInt(0)), "isStickyItemSelected_0", [])
}

fn c1_m12__setstickyitemselected(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_sticky_item_selected] = jargs
        jr.call(jr.aget(jr.get_field(this, "rtsFormInputArray"), jr.JInt(0)), "setStickyItemSelected_1", [l_sticky_item_selected])
    jr.JNull
}

fn c1_m13__getselectedstickyitem(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.aget(jr.get_field(this, "rtsFormInputArray"), jr.JInt(0)), "getSelectedStickyItem_0", [])
}

fn c1_m14__setselectedstickyitem(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_selected_sticky_item] = jargs
        jr.call(jr.aget(jr.get_field(this, "rtsFormInputArray"), jr.JInt(0)), "setSelectedStickyItem_1", [l_selected_sticky_item])
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_group_interface, l_is_primary_waypoint_creator, l_item_index] = jargs
        jr.super_init("RTSFormInput", this, [l_group_interface])
        c1_jfields(this)
        jr.set_field(this, "itemIndex", l_item_index)
        jr.set_field(this, "isPrimaryWaypointCreator", l_is_primary_waypoint_creator)
        jr.set_field(this, "rtsFormInputArray", jr.new_array("L", 1, [jr.JInt(2)]))
        jr.aset(jr.get_field(this, "rtsFormInputArray"), jr.JInt(0), jr.new("WaypointRTSFormInput", [jr.get_inherited(this, "CompositeRTSFormInput", "groupInterfaceArray"), l_is_primary_waypoint_creator]))
        jr.aset(jr.get_field(this, "rtsFormInputArray"), jr.JInt(1), jr.new("UnitRTSFormInput", [jr.get_inherited(this, "CompositeRTSFormInput", "groupInterfaceArray")]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "CompositeRTSFormInput",
        "org.allbinary.game.input.form.CompositeRTSFormInput",
        "RTSFormInput",
        [],
        False,
        [#("rtsFormInputArray", jr.JNull), #("itemIndex", jr.JNull), #("isPrimaryWaypointCreator", jr.JBool(False))],
        [],
        [
            jr.Method("setAllBinaryGameLayerManager_1", ["AllBinaryGameLayerManager"], False, c1_m5__setallbinarygamelayermanager), 
            jr.Method("processAtPoint_4", ["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "GPoint"], False, c1_m6__processatpoint), 
            jr.Method("processGameSpecific_5", ["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "ABCustomItem", "int"], False, c1_m7__processgamespecific), 
            jr.Method("processSticky_4", ["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "GPoint"], False, c1_m8__processsticky), 
            jr.Method("processStickyGameSpecific_5", ["CollidableDestroyableDamageableLayer", "RTSPlayerLayerInterface", "AllBinaryLayerManager", "ABCustomItem", "int"], False, c1_m9__processstickygamespecific), 
            jr.Method("getSelectedStickyItemIndex_0", [], False, c1_m10__getselectedstickyitemindex), 
            jr.Method("isStickyItemSelected_0", [], False, c1_m11__isstickyitemselected), 
            jr.Method("setStickyItemSelected_1", ["boolean"], False, c1_m12__setstickyitemselected), 
            jr.Method("getSelectedStickyItem_0", [], False, c1_m13__getselectedstickyitem), 
            jr.Method("setSelectedStickyItem_1", ["ABCustomItem"], False, c1_m14__setselectedstickyitem), 
            jr.Method("jinit_3", ["GameGroupArr", "boolean", "intArr"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

