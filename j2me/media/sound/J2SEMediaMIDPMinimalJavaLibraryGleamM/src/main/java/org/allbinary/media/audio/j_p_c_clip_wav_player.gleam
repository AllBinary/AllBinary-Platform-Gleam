// Generated Code Do Not Modify
// package org.allbinary.media.audio
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class()]
}

// class PCClipWavPlayer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__close(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.call_static("MusicThreadPool", "getInstance_0", []), "runTask_1", [jr.new_with("PCClipWavPlayer$1", this, [], [])])
    jr.JNull
}

fn c1_m6__close2(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "clip"), "drain_0", [])
        jr.call(jr.get_field(this, "clip"), "flush_0", [])
        jr.call(jr.get_field(this, "clip"), "close_0", [])
    jr.JNull
}

fn c1_m7__getcontenttype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")
}

fn c1_m8__start(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.call_static("MusicThreadPool", "getInstance_0", []), "runTask_1", [jr.new_with("PCClipWavPlayer$2", this, [], [])])
    jr.JNull
}

fn c1_m9__start2(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "clip"), "setFramePosition_1", [jr.JInt(0)])
        jr.call(jr.get_field(this, "clip"), "loop_1", [jr.call_inherited(this, "PCClipWavPlayer", "getLoopCount_0", [])])
        jr.call(jr.get_field(this, "clip"), "start_0", [])
        jr.call_super("BasicPlayer", this, "start_0", [])
    jr.JNull
}

fn c1_m10__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_audio_input_stream] = jargs
        let l_clip = jr.call_static("AudioSystem", "getClip_0", [])
        jr.call(l_clip, "addLineListener_1", [this])
        jr.call(l_clip, "open_1", [l_audio_input_stream])
    l_clip
}

fn c1_m11__stop(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.call_static("MusicThreadPool", "getInstance_0", []), "runTask_1", [jr.new_with("PCClipWavPlayer$3", this, [], [])])
    jr.JNull
}

fn c1_m12__stop2(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "clip"), "stop_0", [])
        jr.call_super("BasicPlayer", this, "stop_0", [])
    jr.JNull
}

fn c1_m13__getcontrol(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_control_type] = jargs
    jr.new("NullControl", [])
}

fn c1_m14__getcontrols(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.new_array("L", 1, [jr.JInt(0)])
}

fn c1_m15__setvolume(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_left_volume, l_right_volume] = jargs
    let l_left_volume = jr.as_i(l_left_volume)
    let l_right_volume = jr.as_i(l_right_volume)
        jr.call(this, "setVolumeF_1", [jr.div(jr.to_f(l_left_volume), jr.JFloat(100.0))])
    jr.JNull
}

fn c1_m16__getvolume(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_master_gain_float_control = jr.call(jr.get_field(this, "clip"), "getControl_1", [jr.get_field(jr.get_static("FloatControl", "Type"), "MASTER_GAIN")])
    jr.as_f(jr.to_f(jr.call_static("Math", "pow_2", [jr.JFloat(10.0), jr.div(jr.call(l_master_gain_float_control, "getValue_0", []), jr.JFloat(20.0))])))
}

fn c1_m17__setvolumef(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_volume] = jargs
    let l_volume = jr.as_f(l_volume)
        case jr.truth(case jr.truth(jr.lt(l_volume, jr.JFloat(0.0))) { True -> jr.JBool(True) False -> jr.gt(l_volume, jr.JFloat(1.0)) }) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Volume: "), l_volume)]))
            Nil
        }
            False -> Nil
        }
        let l_master_gain_float_control = jr.call(jr.get_field(this, "clip"), "getControl_1", [jr.get_field(jr.get_static("FloatControl", "Type"), "MASTER_GAIN")])
        jr.call(l_master_gain_float_control, "setValue_1", [jr.mul(jr.JFloat(20.0), jr.to_f(jr.call_static("Math", "log10_1", [l_volume])))])
    jr.JNull
}

fn c1_m18__getduration(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_j(jr.div(jr.call(jr.get_field(this, "clip"), "getMicrosecondLength_0", []), jr.JLong(1000)))
}

fn c1_m19__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event] = jargs
        case jr.truth(jr.call(jr.call(l_event, "getType_0", []), "equals_1", [jr.get_field(jr.get_static("LineEvent", "Type"), "STOP")])) {
            True -> {
            let l_size = jr.as_i(jr.call(jr.get_inherited(this, "PCClipWavPlayer", "listenersList"), "size_0", []))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                let l_listener = jr.call(jr.get_inherited(this, "PCClipWavPlayer", "listenersList"), "get_1", [l_size])
                jr.call(l_listener, "playerUpdate_3", [this, jr.get_static("PlayerListener", "END_OF_MEDIA"), jr.JNull])
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_input_stream] = jargs
    jr.super_init("BasicPlayer", this, [])
    c1_jfields(this)
        let l_audio_input_stream = jr.cell(jr.new("AudioInputStream", [jr.new("ByteArrayInputStream", [jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_BYTE_ARRAY")]), jr.get_static("NullAudioFormat", "NULL_AUDIO_FORMAT"), jr.JInt(0)]))
        let l_clip = jr.cell(jr.new("NullClip", []))
        jr.try_catch(fn() {
            jr.set(l_audio_input_stream, jr.call_static("AudioSystem", "getAudioInputStream_1", [l_input_stream]))
            jr.set(l_clip, jr.call(this, "create_1", [jr.get(l_audio_input_stream)]))
            case jr.truth(jr.eq(jr.get(l_clip), jr.JNull)) {
                True -> {
                jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.JStr("Clip was null"), this, jr.get_field(jr.get_inherited(this, "PCClipWavPlayer", "commonStrings"), "CONSTRUCTOR"), jr.new("Exception", [])])
                jr.throw(jr.new("RuntimeException", []))
                Nil
            }
                False -> Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "PCClipWavPlayer", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "PCClipWavPlayer", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
        jr.set_field(this, "audioInputStream", jr.get(l_audio_input_stream))
        jr.set_field(this, "clip", jr.get(l_clip))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PCClipWavPlayer",
        "org.allbinary.media.audio.PCClipWavPlayer",
        "BasicPlayer",
        ["LineListener"],
        False,
        [#("logUtil", jr.JNull), #("audioInputStream", jr.JNull), #("clip", jr.JNull)],
        [],
        [
            jr.Method("close_0", [], False, c1_m5__close), 
            jr.Method("close2_0", [], False, c1_m6__close2), 
            jr.Method("getContentType_0", [], False, c1_m7__getcontenttype), 
            jr.Method("start_0", [], False, c1_m8__start), 
            jr.Method("start2_0", [], False, c1_m9__start2), 
            jr.Method("create_1", ["AudioInputStream"], False, c1_m10__create), 
            jr.Method("stop_0", [], False, c1_m11__stop), 
            jr.Method("stop2_0", [], False, c1_m12__stop2), 
            jr.Method("getControl_1", ["String"], False, c1_m13__getcontrol), 
            jr.Method("getControls_0", [], False, c1_m14__getcontrols), 
            jr.Method("setVolume_2", ["int", "int"], False, c1_m15__setvolume), 
            jr.Method("getVolume_0", [], False, c1_m16__getvolume), 
            jr.Method("setVolumeF_1", ["float"], False, c1_m17__setvolumef), 
            jr.Method("getDuration_0", [], False, c1_m18__getduration), 
            jr.Method("update_1", ["LineEvent"], False, c1_m19__update), 
            jr.Method("jinit_1", ["InputStream"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

// class PCClipWavPlayer$1

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m1__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
                jr.try_catch(fn() {
                    jr.call(jr.outer(this, 1), "close2_0", [])
                    Nil
                }, [#(["Exception"], fn(l_e) { {
                    jr.call_static("PreLogUtil", "putOE_4", [jr.get_field(jr.get_inherited(this, "PCClipWavPlayer$1", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "PCClipWavPlayer$1", "commonStrings"), "PROCESS"), l_e])
                    Nil
                } })], fn() { Nil })
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("ARunnable", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "PCClipWavPlayer$1",
        "org.allbinary.media.audio.PCClipWavPlayer$1",
        "ARunnable",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c2_m1__run), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

// class PCClipWavPlayer$2

fn c3_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m1__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
                jr.try_catch(fn() {
                    jr.call(jr.outer(this, 1), "start2_0", [])
                    Nil
                }, [#(["Exception"], fn(l_e) { {
                    jr.call_static("PreLogUtil", "putOE_4", [jr.get_field(jr.get_inherited(this, "PCClipWavPlayer$2", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "PCClipWavPlayer$2", "commonStrings"), "PROCESS"), l_e])
                    Nil
                } })], fn() { Nil })
    jr.JNull
}

fn c3_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("ARunnable", this, jargs)
    c3_jfields(this)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "PCClipWavPlayer$2",
        "org.allbinary.media.audio.PCClipWavPlayer$2",
        "ARunnable",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c3_m1__run), 
            jr.Method("jinit_0", [], False, c3_jinit)],
        c3_jfields,
        c3_jclinit,
    )
}

// class PCClipWavPlayer$3

fn c4_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_m1__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
                jr.try_catch(fn() {
                    jr.call(jr.outer(this, 1), "stop2_0", [])
                    Nil
                }, [#(["Exception"], fn(l_e) { {
                    jr.call_static("PreLogUtil", "putOE_4", [jr.get_field(jr.get_inherited(this, "PCClipWavPlayer$3", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "PCClipWavPlayer$3", "commonStrings"), "PROCESS"), l_e])
                    Nil
                } })], fn() { Nil })
    jr.JNull
}

fn c4_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("ARunnable", this, jargs)
    c4_jfields(this)
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "PCClipWavPlayer$3",
        "org.allbinary.media.audio.PCClipWavPlayer$3",
        "ARunnable",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c4_m1__run), 
            jr.Method("jinit_0", [], False, c4_jinit)],
        c4_jfields,
        c4_jclinit,
    )
}

