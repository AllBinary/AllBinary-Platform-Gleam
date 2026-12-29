// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BaseAdaptiveQuality

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "QUALITY", jr.JStr(" quality="))
    jr.set_field(this, "CACHED", jr.JStr(" cached="))
    jr.set_field(this, "START_METHOD", jr.JStr("start"))
    jr.set_field(this, "MEASURED", jr.JStr(" measured="))
    jr.set_field(this, "SCENE", jr.JStr(" scene="))
    jr.set_field(this, "DEMO", jr.JStr("demo"))
    jr.set_field(this, "AVERAGE_MS", jr.JStr(" averageMs="))
    jr.set_field(this, "TARGET_MS", jr.JStr(" targetMs="))
    jr.set_field(this, "LATE_PERCENT", jr.JStr(" latePercent="))
    jr.set_field(this, "STABLE", jr.JStr(" stable="))
    jr.set_field(this, "NEXT_LAUNCH", jr.JStr(" nextLaunch="))
    jr.set_field(this, "MEASURE_METHOD", jr.JStr("measure"))
    jr.set_field(this, "sampler", jr.new("FrameQuality", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m22__restore(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_saved] = jargs
    let l_saved = jr.as_i(l_saved)
        jr.set_field(this, "saved", jr.as_i(l_saved))
        jr.set_field(this, "qualityLevel", jr.as_i(case jr.truth(case jr.truth(jr.ge(l_saved, jr.get_static("FrameQuality", "LEGACY"))) { True -> jr.le(l_saved, jr.get_static("FrameQuality", "ULTRA")) False -> jr.JBool(False) }) { True -> l_saved False -> jr.get_static("FrameQuality", "ULTRA") }))
    jr.JNull
}

fn c1_m23__save(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_level] = jargs
    let l_level = jr.as_i(l_level)
    jr.JNull
}

fn c1_m24__qualitylevel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "qualityLevel"))
}

fn c1_m25__legacy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.eq(jr.get_field(this, "qualityLevel"), jr.get_static("FrameQuality", "LEGACY"))
}

fn c1_m26__start(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_maximum] = jargs
    let l_maximum = jr.as_i(l_maximum)
        jr.set_field(this, "qualityLevel", jr.as_i(jr.call_static("Math", "min_2", [l_maximum, jr.get_field(this, "qualityLevel")])))
        jr.call(jr.get_field(this, "sampler"), "reset_0", [])
        jr.set_field(this, "lastScene", jr.as_i(jr.get_static("FrameQuality", "NONE")))
        jr.set_field(this, "reportedStable", jr.JBool(False))
        jr.call(jr.call_static("LogUtil", "getInstance_0", []), "putF_3", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.get_field(this, "tag")]), "append_1", [jr.get_field(this, "QUALITY")]), "append_1", [jr.call_static("FrameQuality", "name_1", [jr.get_field(this, "qualityLevel")])]), "append_1", [jr.get_field(this, "CACHED")]), "appendboolean_1", [jr.eq(jr.get_field(this, "saved"), jr.get_field(this, "qualityLevel"))]), "toString_0", []), this, jr.get_field(this, "START_METHOD")])
    jr.JNull
}

fn c1_m27__samplingdemo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.eq(jr.call(jr.get_field(this, "source"), "scene_0", []), jr.get_static("FrameQuality", "DEMO"))) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ne(jr.get_field(this, "lastScene"), jr.get_static("FrameQuality", "NONE"))) {
            True -> {
            jr.set_field(this, "lastScene", jr.as_i(jr.get_static("FrameQuality", "NONE")))
            jr.call(jr.get_field(this, "sampler"), "reset_0", [])
            jr.set_field(this, "reportedStable", jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m28__measure(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_now, l_drew_scene, l_can_restart_demo] = jargs
    let l_now = jr.as_j(l_now)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.call(this, "legacy_0", [])) { True -> jr.JBool(True) False -> jr.get_field(this, "pendingLegacy") }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_scene = jr.as_i(case jr.truth(l_drew_scene) { True -> jr.call(jr.get_field(this, "source"), "scene_0", []) False -> jr.get_static("FrameQuality", "NONE") })
            case jr.truth(jr.ne(l_scene, jr.get_field(this, "lastScene"))) {
            True -> {
            jr.set_field(this, "lastScene", jr.as_i(l_scene))
            jr.set_field(this, "reportedStable", jr.JBool(False))
            jr.call(jr.get_field(this, "sampler"), "reset_0", [])
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ne(l_scene, jr.get_static("FrameQuality", "DEMO"))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_target = jr.as_i(jr.call(jr.get_field(this, "source"), "targetMs_0", []))
            let l_result = jr.as_i(jr.call(jr.get_field(this, "sampler"), "sample_4", [l_now, l_scene, l_target, jr.get_field(this, "qualityLevel")]))
            case jr.truth(jr.lt(l_result, jr.JInt(0))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_stable = jr.eq(l_result, jr.get_field(this, "qualityLevel"))
            case jr.truth(case jr.truth(l_stable) { True -> jr.get_field(this, "reportedStable") False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "reportedStable", l_stable)
            jr.set_field(this, "pendingLegacy", case jr.truth(jr.eq(l_result, jr.get_static("FrameQuality", "LEGACY"))) { True -> jr.not(l_can_restart_demo) False -> jr.JBool(False) })
            jr.call(jr.call_static("LogUtil", "getInstance_0", []), "putF_3", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.get_field(this, "tag")]), "append_1", [jr.get_field(this, "MEASURED")]), "append_1", [jr.call_static("FrameQuality", "name_1", [jr.get_field(this, "qualityLevel")])]), "append_1", [jr.get_field(this, "SCENE")]), "append_1", [jr.get_field(this, "DEMO")]), "append_1", [jr.get_field(this, "AVERAGE_MS")]), "appendint_1", [jr.to_i(jr.call(jr.get_field(this, "sampler"), "averageMs_0", []))]), "append_1", [jr.get_field(this, "TARGET_MS")]), "appendint_1", [l_target]), "append_1", [jr.get_field(this, "LATE_PERCENT")]), "appendint_1", [jr.to_i(jr.call(jr.get_field(this, "sampler"), "latePercent_0", []))]), "append_1", [jr.get_field(this, "QUALITY")]), "append_1", [jr.call_static("FrameQuality", "name_1", [l_result])]), "append_1", [jr.get_field(this, "STABLE")]), "appendboolean_1", [l_stable]), "append_1", [jr.get_field(this, "NEXT_LAUNCH")]), "appendboolean_1", [jr.get_field(this, "pendingLegacy")]), "toString_0", []), this, jr.get_field(this, "MEASURE_METHOD")])
            case jr.truth(jr.ne(l_result, jr.get_field(this, "saved"))) {
            True -> {
            jr.call(this, "save_1", [l_result])
            jr.set_field(this, "saved", jr.as_i(l_result))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(l_stable) { True -> jr.JBool(True) False -> jr.get_field(this, "pendingLegacy") }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "qualityLevel", jr.as_i(l_result))
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m29__scaledsize(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_size, l_level] = jargs
    let l_size = jr.as_i(l_size)
    let l_level = jr.as_i(l_level)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.eq(l_level, jr.get_static("FrameQuality", "LOW"))) { True -> jr.JBool(True) False -> jr.eq(l_level, jr.get_static("FrameQuality", "MEDIUM")) }) {
            True -> {
            jr.ret(jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.div(jr.mul(l_size, case jr.truth(jr.eq(l_level, jr.get_static("FrameQuality", "MEDIUM"))) { True -> jr.JInt(3) False -> jr.JInt(2) }), jr.JInt(4))])))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_i(l_size))
        jr.JNull
    })
}

fn c1_jinit21(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_source, l_tag] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "source", l_source)
        jr.set_field(this, "tag", l_tag)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BaseAdaptiveQuality",
        "org.allbinary.graphics.opengles.BaseAdaptiveQuality",
        "Object",
        [],
        False,
        [#("QUALITY", jr.JNull), #("CACHED", jr.JNull), #("START_METHOD", jr.JNull), #("MEASURED", jr.JNull), #("SCENE", jr.JNull), #("DEMO", jr.JNull), #("AVERAGE_MS", jr.JNull), #("TARGET_MS", jr.JNull), #("LATE_PERCENT", jr.JNull), #("STABLE", jr.JNull), #("NEXT_LAUNCH", jr.JNull), #("MEASURE_METHOD", jr.JNull), #("sampler", jr.JNull), #("source", jr.JNull), #("tag", jr.JNull), #("saved", jr.JInt(0)), #("qualityLevel", jr.JInt(0)), #("reportedStable", jr.JBool(False)), #("lastScene", jr.JInt(0)), #("pendingLegacy", jr.JBool(False))],
        [],
        [
            jr.Method("restore_1", ["int"], False, c1_m22__restore), 
            jr.Method("save_1", ["int"], False, c1_m23__save), 
            jr.Method("qualityLevel_0", [], False, c1_m24__qualitylevel), 
            jr.Method("legacy_0", [], False, c1_m25__legacy), 
            jr.Method("start_1", ["int"], False, c1_m26__start), 
            jr.Method("samplingDemo_0", [], False, c1_m27__samplingdemo), 
            jr.Method("measure_3", ["long", "boolean", "boolean"], False, c1_m28__measure), 
            jr.Method("scaledSize_2", ["int", "int"], True, c1_m29__scaledsize), 
            jr.Method("jinit_2", ["BaseRenderQualitySource", "String"], False, c1_jinit21)],
        c1_jfields,
        c1_jclinit,
    )
}

