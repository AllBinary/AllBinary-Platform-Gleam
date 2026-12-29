// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class FrameQuality

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("FrameQuality", "NAMES", jr.array_of("L", [jr.JStr("Legacy"), jr.JStr("Low"), jr.JStr("Medium"), jr.JStr("High"), jr.JStr("Ultra")]))
    jr.JNull
}

fn c1_m22__averagems(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "averageMs"))
}

fn c1_m23__latepercent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "latePercent"))
}

fn c1_m24__name(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_level] = jargs
    let l_level = jr.as_i(l_level)
    jr.aget(jr.get_static("FrameQuality", "NAMES"), l_level)
}

fn c1_m25__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "scene", jr.as_i(jr.get_static("FrameQuality", "NONE")))
        jr.set_field(this, "slowWindows", jr.as_i(jr.JInt(0)))
    jr.JNull
}

fn c1_m26__sample(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_now, l_current_scene, l_target_ms, l_level] = jargs
    let l_now = jr.as_j(l_now)
    let l_current_scene = jr.as_i(l_current_scene)
    let l_target_ms = jr.as_i(l_target_ms)
    let l_level = jr.as_i(l_level)
    jr.method(fn() {
            let l_delta = jr.as_j(jr.sub(l_now, jr.get_field(this, "previous")))
            jr.set_field(this, "previous", jr.as_j(l_now))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ne(l_current_scene, jr.get_static("FrameQuality", "DEMO"))) { True -> jr.JBool(True) False -> jr.ne(l_current_scene, jr.get_field(this, "scene")) }) { True -> jr.JBool(True) False -> jr.le(l_delta, jr.JLong(0)) }) { True -> jr.JBool(True) False -> jr.gt(l_delta, jr.JLong(500)) }) {
            True -> {
            jr.set_field(this, "scene", jr.as_i(l_current_scene))
            jr.set_field(this, "readyAt", jr.as_j(jr.add(l_now, jr.to_j(jr.get_static("FrameQuality", "WINDOW_MS")))))
            jr.set_field(this, "elapsed", jr.as_j(jr.JLong(0)))
            jr.set_field(this, "count", jr.as_i(jr.JInt(0)))
            jr.set_field(this, "late", jr.as_i(jr.JInt(0)))
            jr.set_field(this, "slowWindows", jr.as_i(jr.JInt(0)))
            jr.ret(jr.as_i(jr.JInt(-1)))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.lt(l_now, jr.get_field(this, "readyAt"))) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(-1)))
            Nil
        }
            False -> Nil
        }
            jr.compound(fn() { jr.get_field(this, "elapsed") }, fn(jv) { jr.add(jv, l_delta) }, fn(jv) { jr.set_field(this, "elapsed", jv) })
            jr.incr(fn() { jr.get_field(this, "count") }, fn(jv) { jr.set_field(this, "count", jv) }, 1, True)
            case jr.truth(jr.gt(l_delta, jr.to_j(jr.add(l_target_ms, jr.get_static("FrameQuality", "CLOCK_TOLERANCE_MS"))))) {
            True -> {
            jr.incr(fn() { jr.get_field(this, "late") }, fn(jv) { jr.set_field(this, "late", jv) }, 1, True)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.lt(jr.get_field(this, "elapsed"), jr.to_j(jr.get_static("FrameQuality", "WINDOW_MS")))) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(-1)))
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "averageMs", jr.as_i(jr.to_i(jr.div(jr.add(jr.get_field(this, "elapsed"), jr.to_j(jr.div(jr.get_field(this, "count"), jr.JInt(2)))), jr.to_j(jr.get_field(this, "count"))))))
            jr.set_field(this, "latePercent", jr.as_i(jr.div(jr.mul(jr.get_field(this, "late"), jr.JInt(100)), jr.get_field(this, "count"))))
            let l_slow = case jr.truth(jr.ge(jr.get_field(this, "latePercent"), jr.get_static("FrameQuality", "LATE_LIMIT_PERCENT"))) { True -> jr.JBool(True) False -> case jr.truth(jr.ge(jr.get_field(this, "latePercent"), jr.JInt(10))) { True -> jr.gt(jr.get_field(this, "averageMs"), jr.add(l_target_ms, jr.get_static("FrameQuality", "CLOCK_TOLERANCE_MS"))) False -> jr.JBool(False) } }
            jr.set_field(this, "elapsed", jr.as_j(jr.JLong(0)))
            jr.set_field(this, "count", jr.as_i(jr.JInt(0)))
            jr.set_field(this, "late", jr.as_i(jr.JInt(0)))
            case jr.truth(jr.not(l_slow)) {
            True -> {
            jr.set_field(this, "slowWindows", jr.as_i(jr.JInt(0)))
            jr.ret(jr.as_i(l_level))
            Nil
        }
            False -> Nil
        }
            jr.incr(fn() { jr.get_field(this, "slowWindows") }, fn(jv) { jr.set_field(this, "slowWindows", jv) }, 1, True)
            case jr.truth(case jr.truth(jr.lt(jr.get_field(this, "slowWindows"), jr.JInt(2))) { True -> jr.lt(jr.get_field(this, "averageMs"), jr.div(jr.mul(l_target_ms, jr.JInt(3)), jr.JInt(2))) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(-1)))
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "slowWindows", jr.as_i(jr.JInt(0)))
            jr.set_field(this, "readyAt", jr.as_j(jr.add(l_now, jr.JLong(750))))
            jr.ret(jr.as_i(jr.call_static("Math", "max_2", [jr.get_static("FrameQuality", "LEGACY"), jr.sub(l_level, jr.JInt(1))])))
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "FrameQuality",
        "org.allbinary.graphics.opengles.FrameQuality",
        "Object",
        [],
        False,
        [#("scene", jr.JInt(0)), #("previous", jr.JLong(0)), #("readyAt", jr.JLong(0)), #("elapsed", jr.JLong(0)), #("count", jr.JInt(0)), #("late", jr.JInt(0)), #("slowWindows", jr.JInt(0)), #("averageMs", jr.JInt(0)), #("latePercent", jr.JInt(0))],
        [#("LEGACY", jr.as_i(jr.JInt(0))), #("LOW", jr.as_i(jr.JInt(1))), #("MEDIUM", jr.as_i(jr.JInt(2))), #("HIGH", jr.as_i(jr.JInt(3))), #("ULTRA", jr.as_i(jr.JInt(4))), #("NONE", jr.as_i(jr.JInt(0))), #("DEMO", jr.as_i(jr.JInt(1))), #("GAME_START", jr.as_i(jr.JInt(2))), #("NAMES", jr.JNull), #("WINDOW_MS", jr.as_i(jr.JInt(3000))), #("CLOCK_TOLERANCE_MS", jr.as_i(jr.JInt(1))), #("LATE_LIMIT_PERCENT", jr.as_i(jr.JInt(20)))],
        [
            jr.Method("averageMs_0", [], False, c1_m22__averagems), 
            jr.Method("latePercent_0", [], False, c1_m23__latepercent), 
            jr.Method("name_1", ["int"], True, c1_m24__name), 
            jr.Method("reset_0", [], False, c1_m25__reset), 
            jr.Method("sample_4", ["long", "int", "int", "int"], False, c1_m26__sample), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

