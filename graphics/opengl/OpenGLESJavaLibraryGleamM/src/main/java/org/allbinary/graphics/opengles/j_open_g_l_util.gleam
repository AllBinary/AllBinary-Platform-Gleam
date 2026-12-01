// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class OpenGLUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "renderStrings", jr.call_static("RendererStrings", "getInstance_0", []))
    jr.set_field(this, "canvasStrings", jr.call_static("CanvasStrings", "getInstance_0", []))
    jr.set_field(this, "displayInfoSingleton", jr.call_static("DisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "preResourceImageUtil", jr.call_static("PreResourceImageUtil", "getInstance_0", []))
    jr.set_field(this, "lockObject", jr.new("SynchObject", []))
    jr.set_field(this, "anyType", jr.new("SynchObject", []))
    jr.set_field(this, "list", jr.new("BasicArrayListD", []))
    jr.set_field(this, "runnableList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "created", jr.JBool(False))
    jr.set_field(this, "surfaceCreatedAndInitialized", jr.JBool(False))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("OpenGLUtil", "instance", jr.new("OpenGLUtil", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("OpenGLUtil", "instance")
}

fn c1_m14__onsurfacecreated(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl] = jargs
        jr.try_catch(fn() {
            case jr.truth(jr.not(jr.get_field(this, "created"))) {
                True -> {
                jr.set_field(this, "created", jr.JBool(True))
                jr.call_static("PreLogUtil", "put_3", [jr.concat(jr.get_field(jr.call_static("CommonLabels", "getInstance_0", []), "START_LABEL"), jr.call(jr.call_static("OpenGLCapabilities", "getInstance_0", []), "toString_0", [])), this, jr.get_field(jr.get_field(this, "renderStrings"), "ON_SURFACE_CREATED")])
                Nil
            }
                False -> Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "renderStrings"), "ON_SURFACE_CREATED"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m15__onsurfacecreated(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_load_textures] = jargs
        jr.try_catch(fn() {
            jr.call(l_load_textures, "load_1", [l_gl])
            jr.call(jr.call_static("OpenGLLogUtil", "getInstance_0", []), "logError_1", [l_gl])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "renderStrings"), "ON_SURFACE_CREATED"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m17__onsurfacechanged(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_graphics] = jargs
        case jr.truth(jr.not(jr.get_field(this, "surfaceCreatedAndInitialized"))) {
            True -> {
            jr.call(l_graphics, "init_0", [])
            jr.set_field(this, "surfaceCreatedAndInitialized", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
        jr.call(l_graphics, "update_0", [])
        let l_progress_canvas = jr.call_static("ProgressCanvasFactory", "getInstance_0", [])
        jr.call(l_progress_canvas, "update_1", [l_graphics])
        jr.call(jr.call_static("OpenGLImageCacheFactory", "getInstance_0", []), "update_1", [l_gl])
        jr.call(this, "processRunnables_0", [])
        jr.call(this, "set_1", [l_gl])
    jr.JNull
}

fn c1_m18__addimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image] = jargs
    jr.method(fn() {
            let l_encapsulate_image = jr.call(jr.get_field(this, "preResourceImageUtil"), "encapsulate_1", [l_image])
            case jr.truth(jr.ne(l_encapsulate_image, l_image)) {
            True -> {
            {
                jr.call(jr.get_field(this, "list"), "add_1", [l_encapsulate_image])
                Nil
            }
            jr.ret(l_encapsulate_image)
            Nil
        }
            False -> Nil
        }
            jr.ret(l_image)
        jr.JNull
    })
}

fn c1_m19__clear(this: jr.V, jargs: List(jr.V)) -> jr.V {
        {
            jr.call(jr.get_field(this, "list"), "clear_0", [])
            Nil
        }
    jr.JNull
}

fn c1_m20__addrunnable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_runnable] = jargs
        {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "runnableList"), "contains_1", [l_runnable]))) {
                True -> {
                jr.call(jr.get_field(this, "runnableList"), "add_1", [l_runnable])
                jr.call(jr.get_field(this, "displayInfoSingleton"), "add_1", [jr.get_field(jr.get_field(this, "canvasStrings"), "SCALED_IMAGES")])
                Nil
            }
                False -> Nil
            }
            Nil
        }
    jr.JNull
}

fn c1_m21__processrunnables(this: jr.V, jargs: List(jr.V)) -> jr.V {
        {
            let l_runnable = jr.cell(jr.JNull)
            let l_size = jr.as_i(jr.call(jr.get_field(this, "runnableList"), "size_0", []))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l_runnable, jr.call(jr.get_field(this, "runnableList"), "get_1", [jr.get(l_index)]))
                jr.call(jr.get(l_runnable), "run_0", [])
                Nil
            })
                Nil
            }
            jr.call(jr.get_field(this, "runnableList"), "clear_0", [])
            Nil
        }
    jr.JNull
}

fn c1_m22__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl] = jargs
        let l_size = jr.as_i(jr.call(jr.get_field(this, "list"), "size_0", []))
        let l_image = jr.cell(jr.JNull)
        {
            let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_index2), l_size) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
            jr.set(l_image, jr.call(jr.get_field(this, "list"), "get_1", [jr.get(l_index2)]))
            jr.call(jr.get(l_image), "set_1", [l_gl])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "OpenGLUtil",
        "org.allbinary.graphics.opengles.OpenGLUtil",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("renderStrings", jr.JNull), #("canvasStrings", jr.JNull), #("displayInfoSingleton", jr.JNull), #("preResourceImageUtil", jr.JNull), #("lockObject", jr.JNull), #("anyType", jr.JNull), #("list", jr.JNull), #("runnableList", jr.JNull), #("created", jr.JBool(False)), #("surfaceCreatedAndInitialized", jr.JBool(False))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("onSurfaceCreated_1", ["GL10"], False, c1_m14__onsurfacecreated), 
            jr.Method("onSurfaceCreated_2", ["GL10", "LoadTextures"], False, c1_m15__onsurfacecreated), 
            jr.Method("onSurfaceChanged_2", ["GL10", "OpenGLESGraphics"], False, c1_m17__onsurfacechanged), 
            jr.Method("addImage_1", ["MidpImage"], False, c1_m18__addimage), 
            jr.Method("clear_0", [], False, c1_m19__clear), 
            jr.Method("addRunnable_1", ["Runnable"], False, c1_m20__addrunnable), 
            jr.Method("processRunnables_0", [], False, c1_m21__processrunnables), 
            jr.Method("set_1", ["GL10"], False, c1_m22__set), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

