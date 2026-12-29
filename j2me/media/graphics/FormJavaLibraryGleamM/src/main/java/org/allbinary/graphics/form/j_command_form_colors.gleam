// Generated Code Do Not Modify
// package org.allbinary.graphics.form
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class CommandFormColors

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "textBasicColor", jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "NULL_COLOR"))
    jr.set_field(this, "buttonBasicColor", jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "NULL_COLOR"))
    jr.set_field(this, "selectedButtonBasicColor", jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "NULL_COLOR"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("CommandFormColors", "instance", jr.new("CommandFormColors", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("CommandFormColors", "instance")
}

fn c1_m7__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_text_basic_color, l_button_basic_color, l_selected_button_basic_color] = jargs
        jr.set_field(this, "textBasicColor", l_text_basic_color)
        jr.set_field(this, "buttonBasicColor", l_button_basic_color)
        jr.set_field(this, "selectedButtonBasicColor", l_selected_button_basic_color)
    jr.JNull
}

fn c1_m8__isset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.ne(jr.get_field(this, "textBasicColor"), jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "NULL_COLOR"))
}

fn c1_m9__gettextbasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "textBasicColor")
}

fn c1_m10__getbuttonbasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "buttonBasicColor")
}

fn c1_m11__getselectedbuttonbasiccolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "selectedButtonBasicColor")
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "CommandFormColors",
        "org.allbinary.graphics.form.CommandFormColors",
        "Object",
        [],
        False,
        [#("textBasicColor", jr.JNull), #("buttonBasicColor", jr.JNull), #("selectedButtonBasicColor", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("set_3", ["BasicColor", "BasicColor", "BasicColor"], False, c1_m7__set), 
            jr.Method("isSet_0", [], False, c1_m8__isset), 
            jr.Method("getTextBasicColor_0", [], False, c1_m9__gettextbasiccolor), 
            jr.Method("getButtonBasicColor_0", [], False, c1_m10__getbuttonbasiccolor), 
            jr.Method("getSelectedButtonBasicColor_0", [], False, c1_m11__getselectedbuttonbasiccolor), 
            jr.Method("jinit_0", [], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

