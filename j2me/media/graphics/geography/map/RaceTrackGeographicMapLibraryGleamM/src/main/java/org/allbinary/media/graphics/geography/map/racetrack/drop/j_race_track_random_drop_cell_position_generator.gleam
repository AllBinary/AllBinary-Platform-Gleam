// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack.drop
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class RaceTrackRandomDropCellPositionGenerator

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "myRandomFactory", jr.call_static("MyRandomFactory", "getInstance_0", []))
    jr.set_field(this, "cellsPerRowOrColumn", jr.as_i(jr.JInt(3)))
    jr.set_field(this, "totalCells", jr.as_i(jr.mul(jr.get_field(this, "cellsPerRowOrColumn"), jr.get_field(this, "cellsPerRowOrColumn"))))
    jr.set_field(this, "rowArray", jr.array_of("I", [jr.JInt(0), jr.JInt(1), jr.JInt(2), jr.JInt(0), jr.JInt(1), jr.JInt(2), jr.JInt(0), jr.JInt(1), jr.JInt(2)]))
    jr.set_field(this, "columnArray", jr.array_of("I", [jr.JInt(0), jr.JInt(0), jr.JInt(0), jr.JInt(1), jr.JInt(1), jr.JInt(1), jr.JInt(2), jr.JInt(2), jr.JInt(2)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("RaceTrackRandomDropCellPositionGenerator", "SINGLETON", jr.new("RaceTrackRandomDropCellPositionGenerator", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("RaceTrackRandomDropCellPositionGenerator", "SINGLETON")
}

fn c1_m11__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_game_layer_manager, l_geographic_map_interface] = jargs
        jr.call_super("RaceTrackDropCellPositionGenerator", this, "update_2", [l_all_binary_game_layer_manager, l_geographic_map_interface])
        let l_tiled_layer = jr.call(l_geographic_map_interface, "getAllBinaryTiledLayer_0", [])
        jr.set_field(this, "cellWidth", jr.as_i(jr.div(jr.call(l_tiled_layer, "getCellWidth_0", []), jr.get_field(this, "cellsPerRowOrColumn"))))
        jr.set_field(this, "cellHeight", jr.as_i(jr.div(jr.call(l_tiled_layer, "getCellHeight_0", []), jr.get_field(this, "cellsPerRowOrColumn"))))
    jr.JNull
}

fn c1_m12__drop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_all_binary_layer_manager, l_index] = jargs
    let l_index = jr.as_i(l_index)
        let l_geographic_map_cell_position = jr.call(jr.get_inherited(this, "RaceTrackRandomDropCellPositionGenerator", "list"), "get_1", [l_index])
        let l_point = jr.call(l_geographic_map_cell_position, "getPoint_0", [])
        let l_random_cell = jr.as_i(jr.call(jr.get_field(this, "myRandomFactory"), "getAbsoluteNextInt_1", [jr.get_field(this, "totalCells")]))
        let l_row = jr.as_i(jr.aget(jr.get_field(this, "rowArray"), l_random_cell))
        let l_column = jr.as_i(jr.aget(jr.get_field(this, "columnArray"), l_random_cell))
        let l_x = jr.as_i(jr.add(jr.call(l_point, "getX_0", []), jr.mul(l_row, jr.get_field(this, "cellWidth"))))
        let l_y = jr.as_i(jr.add(jr.call(l_point, "getY_0", []), jr.mul(l_column, jr.get_field(this, "cellHeight"))))
        let l_picked_up_layer_interface_factory = jr.call(jr.call_static("DropLayerFactory", "getInstance_0", []), "getRandomInstance_0", [])
        let l_tiled_layer = jr.call(jr.get_inherited(this, "RaceTrackRandomDropCellPositionGenerator", "raceTrackGeographicMap"), "getAllBinaryTiledLayer_0", [])
        let l_pickup_layer = jr.call(jr.call_static("PickupLayerCircularStaticPool", "getInstance_0", []), "getInstanceXYZ_4", [l_picked_up_layer_interface_factory, l_x, l_y, jr.add(jr.call(l_tiled_layer, "getZP_0", []), jr.JInt(3))])
        jr.call(l_pickup_layer, "setTiledLayer_1", [l_tiled_layer])
        jr.call(l_all_binary_layer_manager, "append_1", [l_pickup_layer])
    jr.JNull
}

fn c1_jinit10(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("RaceTrackDropCellPositionGenerator", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "RaceTrackRandomDropCellPositionGenerator",
        "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackRandomDropCellPositionGenerator",
        "RaceTrackDropCellPositionGenerator",
        [],
        False,
        [#("myRandomFactory", jr.JNull), #("cellsPerRowOrColumn", jr.JInt(0)), #("totalCells", jr.JInt(0)), #("rowArray", jr.JNull), #("columnArray", jr.JNull), #("cellWidth", jr.JInt(0)), #("cellHeight", jr.JInt(0))],
        [#("SINGLETON", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("update_2", ["AllBinaryGameLayerManager", "BasicGeographicMap"], False, c1_m11__update), 
            jr.Method("drop_2", ["AllBinaryLayerManager", "int"], False, c1_m12__drop), 
            jr.Method("jinit_0", [], False, c1_jinit10)],
        c1_jfields,
        c1_jclinit,
    )
}

