// Generated Code Do Not Modify
// package org.allbinary.graphics.canvas.transition.progress
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class LazyProgressCanvas

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__start(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_super("ProgressCanvas", this, "start_0", [])
        jr.set_inherited(this, "LazyProgressCanvas", "hasPainted", jr.JBool(False))
    jr.JNull
}

fn c1_m3__end(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.try_catch(fn() {
            jr.call(jr.get_inherited(this, "LazyProgressCanvas", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "LazyProgressCanvas", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "LazyProgressCanvas", "commonStrings"), "END_METHOD_NAME")])
            jr.call_inherited(this, "LazyProgressCanvas", "endActual_0", [])
            jr.set_inherited(this, "LazyProgressCanvas", "paintable", jr.get_inherited(this, "LazyProgressCanvas", "GAUGE_PAINTABLE"))
            jr.call(jr.call_static("ImageCacheFactory", "getInstance_0", []), "runTask_0", [])
            jr.call(jr.call_static("ImageCacheFactory", "getInstance_0", []), "progressEnded_0", [])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "LazyProgressCanvas", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "LazyProgressCanvas", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "LazyProgressCanvas", "commonStrings"), "END_METHOD_NAME")])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m4__ingame(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_inherited(this, "LazyProgressCanvas", "inGameProcessor", jr.call_static("Processor", "getInstance_0", []))
    jr.JNull
}

fn c1_m5__endfrominitiallazyloadingcomplete(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_super("ProgressCanvas", this, "endFromInitialLazyLoadingComplete_0", [])
        jr.set_inherited(this, "LazyProgressCanvas", "paintable", jr.call_static("NullPaintable", "getInstance_0", []))
    jr.JNull
}

fn c1_m6__endifpaintedsincestart(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(case jr.truth(jr.eq(jr.get_inherited(this, "LazyProgressCanvas", "paintable"), jr.get_inherited(this, "LazyProgressCanvas", "GAUGE_PAINTABLE"))) { True -> jr.get_inherited(this, "LazyProgressCanvas", "hasPainted") False -> jr.JBool(False) }) {
            True -> {
            jr.call(this, "endFromInitialLazyLoadingComplete_0", [])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_title, l_background_basic_color, l_foreground_basic_color] = jargs
        jr.super_init("ProgressCanvas", this, [l_title, l_background_basic_color, l_foreground_basic_color])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "LazyProgressCanvas",
        "org.allbinary.graphics.canvas.transition.progress.LazyProgressCanvas",
        "ProgressCanvas",
        [],
        False,
        [],
        [],
        [
            jr.Method("start_0", [], False, c1_m2__start), 
            jr.Method("end_0", [], False, c1_m3__end), 
            jr.Method("inGame_0", [], False, c1_m4__ingame), 
            jr.Method("endFromInitialLazyLoadingComplete_0", [], False, c1_m5__endfrominitiallazyloadingcomplete), 
            jr.Method("endIfPaintedSinceStart_0", [], False, c1_m6__endifpaintedsincestart), 
            jr.Method("jinit_3", ["String", "BasicColor", "BasicColor"], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

