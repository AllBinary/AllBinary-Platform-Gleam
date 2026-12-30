// Generated Code Do Not Modify
// package org.allbinary.thread
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class ConcurrentImageLoadingProcessor

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__runtask(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.not(jr.call(jr.get_field(this, "runnable"), "isRunning_0", []))) {
            True -> {
            jr.call(jr.call_static("ImageThreadPool", "getInstance_0", []), "runTask_1", [jr.get_field(this, "runnable")])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image_cache] = jargs
    jr.super_init("BaseImageLoadingProcessor", this, [])
    c1_jfields(this)
        jr.set_field(this, "runnable", jr.new_with("ConcurrentImageLoadingProcessor$ImageCacheRunnable", this, [], [l_image_cache]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ConcurrentImageLoadingProcessor",
        "org.allbinary.thread.ConcurrentImageLoadingProcessor",
        "BaseImageLoadingProcessor",
        [],
        False,
        [#("logUtil", jr.JNull), #("runnable", jr.JNull)],
        [],
        [
            jr.Method("runTask_0", [], False, c1_m5__runtask), 
            jr.Method("jinit_1", ["ImageCache"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

// class ConcurrentImageLoadingProcessor$ImageCacheRunnable

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m3__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_log_util = jr.call_static("LogUtil", "getInstance_0", [])
            jr.try_catch(fn() {
                jr.call_inherited(this, "ConcurrentImageLoadingProcessor$ImageCacheRunnable", "setRunning_1", [jr.JBool(True)])
                jr.call(jr.get_field(this, "imageCache"), "waitForLoadNow_0", [])
                jr.call(jr.get_field(this, "imageCache"), "loadImages_0", [])
                jr.call(jr.get_field(this, "imageCache"), "loadRemainingAnimations_0", [])
                jr.call_inherited(this, "ConcurrentImageLoadingProcessor$ImageCacheRunnable", "setRunning_1", [jr.JBool(False)])
                let l_progress_canvas = jr.call_static("ProgressCanvasFactory", "getInstance_0", [])
                case jr.truth(jr.not(jr.get_field(l_progress_canvas, "inProgress"))) {
                    True -> {
                    jr.call(l_progress_canvas, "endFromInitialLazyLoadingComplete_0", [])
                    Nil
                }
                    False -> Nil
                }
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call_inherited(this, "ConcurrentImageLoadingProcessor$ImageCacheRunnable", "setRunning_1", [jr.JBool(False)])
                let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
                jr.call(l_log_util, "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.get_field(l_common_strings, "RUN"), l_e])
                Nil
            } })], fn() { Nil })
    jr.JNull
}

fn c2_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image_cache] = jargs
    jr.super_init("ABRunnable", this, [])
    c2_jfields(this)
            jr.set_field(this, "imageCache", l_image_cache)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "ConcurrentImageLoadingProcessor$ImageCacheRunnable",
        "org.allbinary.thread.ConcurrentImageLoadingProcessor$ImageCacheRunnable",
        "ABRunnable",
        [],
        False,
        [#("jouter", jr.JNull), #("imageCache", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c2_m3__run), 
            jr.Method("jinit_1", ["ImageCache"], False, c2_jinit2)],
        c2_jfields,
        c2_jclinit,
    )
}

