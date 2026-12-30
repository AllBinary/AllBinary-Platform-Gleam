// Generated Code Do Not Modify
// package org.allbinary.media.audio
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class PCClipWavPlayer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "clip", jr.new("NullClip", []))
    jr.set_field(this, "sourceFormat", jr.get_static("NullAudioFormat", "NULL_AUDIO_FORMAT"))
    jr.set_field(this, "samples", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_BYTE_ARRAY"))
    jr.set_field(this, "rate", jr.as_i(jr.get_static("PCClipWavPlayer", "NORMAL_RATE")))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m9__getmediatime(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.monitor(jr.get_inherited(this, "PCClipWavPlayer", "lockObject"), fn() {
            let l_position = jr.as_j(jr.call(jr.get_field(this, "clip"), "getMicrosecondPosition_0", []))
            let l_duration = jr.as_j(jr.call(jr.get_field(this, "clip"), "getMicrosecondLength_0", []))
            let l_offset = jr.as_j(case jr.truth(case jr.truth(jr.lt(jr.call_inherited(this, "PCClipWavPlayer", "getLoopCount_0", []), jr.JInt(0))) { True -> jr.gt(l_duration, jr.JLong(0)) False -> jr.JBool(False) }) { True -> jr.rem(l_position, l_duration) False -> l_position })
            jr.ret(jr.as_j(jr.call_static("Math", "round_1", [jr.div(jr.mul(jr.to_d(l_offset), jr.to_d(jr.get_field(this, "rate"))), jr.to_d(jr.get_static("PCClipWavPlayer", "NORMAL_RATE")))])))
            Nil
        })
        jr.JNull
    })
}

fn c1_m10__setmediatime(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_micros] = jargs
    let l_micros = jr.as_j(l_micros)
    jr.method(fn() {
            jr.monitor(jr.get_inherited(this, "PCClipWavPlayer", "lockObject"), fn() {
            let l_position = jr.as_j(jr.call_static("Math", "max_2", [jr.JLong(0), jr.call_static("Math", "min_2", [jr.call_static("Math", "round_1", [jr.div(jr.mul(jr.to_d(l_micros), jr.to_d(jr.get_static("PCClipWavPlayer", "NORMAL_RATE"))), jr.to_d(jr.get_field(this, "rate")))]), jr.call(jr.get_field(this, "clip"), "getMicrosecondLength_0", [])])]))
            jr.call(jr.get_field(this, "clip"), "setMicrosecondPosition_1", [l_position])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "clip"), "isRunning_0", []))) {
                True -> {
                jr.set_field(this, "nextStartMicros", jr.as_j(l_position))
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.as_j(jr.call(this, "getMediaTime_0", [])))
            Nil
        })
        jr.JNull
    })
}

fn c1_m12__open(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_new_rate] = jargs
    let l_new_rate = jr.as_i(l_new_rate)
    jr.method(fn() {
            let l_frequency = jr.as_f(jr.div(jr.mul(jr.call(jr.get_field(this, "sourceFormat"), "getSampleRate_0", []), l_new_rate), jr.get_static("PCClipWavPlayer", "NORMAL_RATE")))
            let l_playback = jr.new("AudioFormat", [jr.call(jr.get_field(this, "sourceFormat"), "getEncoding_0", []), l_frequency, jr.call(jr.get_field(this, "sourceFormat"), "getSampleSizeInBits_0", []), jr.call(jr.get_field(this, "sourceFormat"), "getChannels_0", []), jr.call(jr.get_field(this, "sourceFormat"), "getFrameSize_0", []), l_frequency, jr.call(jr.get_field(this, "sourceFormat"), "isBigEndian_0", [])])
            let l_raw = jr.new("AudioInputStream", [jr.new("ByteArrayInputStream", [jr.get_field(this, "samples")]), l_playback, jr.div(jr.alen(jr.get_field(this, "samples")), jr.call(l_playback, "getFrameSize_0", []))])
            let l_output = case jr.truth(case jr.truth(jr.eq(jr.call(jr.get_field(this, "sourceFormat"), "getChannels_0", []), jr.JInt(1))) { True -> jr.eq(jr.call(jr.get_field(this, "sourceFormat"), "getSampleSizeInBits_0", []), jr.JInt(16)) False -> jr.JBool(False) }) { True -> jr.new("AudioFormat", [jr.call(jr.get_field(this, "sourceFormat"), "getEncoding_0", []), jr.call(jr.get_field(this, "sourceFormat"), "getSampleRate_0", []), jr.JInt(16), jr.JInt(2), jr.JInt(4), jr.call(jr.get_field(this, "sourceFormat"), "getFrameRate_0", []), jr.call(jr.get_field(this, "sourceFormat"), "isBigEndian_0", [])]) False -> jr.get_field(this, "sourceFormat") }
            let l_opened = jr.call_static("AudioSystem", "getClip_0", [])
            jr.try_catch(fn() { let l_stream = case jr.truth(case jr.truth(jr.eq(l_new_rate, jr.get_static("PCClipWavPlayer", "NORMAL_RATE"))) { True -> jr.eq(l_output, jr.get_field(this, "sourceFormat")) False -> jr.JBool(False) }) { True -> l_raw False -> jr.call_static("AudioSystem", "getAudioInputStream_2", [l_output, l_raw]) }
        jr.try_catch(fn() {
            jr.call(l_opened, "open_1", [l_stream])
            case jr.truth(jr.call_static("Boolean", "getBoolean_1", [jr.JStr("allbinary.test.mute")])) {
                True -> {
                case jr.truth(jr.not(jr.call(l_opened, "isControlSupported_1", [jr.get_field(jr.get_static("BooleanControl", "Type"), "MUTE")]))) {
                    True -> {
                    jr.throw(jr.new("IllegalStateException", [jr.JStr("The test requires a mute-capable mixer")]))
                    Nil
                }
                    False -> Nil
                }
                jr.call(jr.call(l_opened, "getControl_1", [jr.get_field(jr.get_static("BooleanControl", "Type"), "MUTE")]), "setValue_1", [jr.JBool(True)])
                Nil
            }
                False -> Nil
            }
            jr.call(l_opened, "addLineListener_1", [this])
            jr.ret(l_opened)
            Nil
        }, [], fn() { case l_stream { jr.JNull -> Nil resource -> { jr.call(resource, "close_0", [])
        Nil } } }) }, [#(["Exception"], fn(l_failure) { {
            jr.call(l_opened, "close_0", [])
            jr.throw(l_failure)
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_m13__getrate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.monitor(jr.get_inherited(this, "PCClipWavPlayer", "lockObject"), fn() {
            jr.ret(jr.as_i(jr.get_field(this, "rate")))
            Nil
        })
        jr.JNull
    })
}

fn c1_m14__getminrate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.div(jr.get_static("PCClipWavPlayer", "NORMAL_RATE"), jr.JInt(2)))
}

fn c1_m15__getmaxrate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.mul(jr.get_static("PCClipWavPlayer", "NORMAL_RATE"), jr.JInt(4)))
}

fn c1_m16__setrate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_requested] = jargs
    let l_requested = jr.as_i(l_requested)
    jr.method(fn() {
            jr.monitor(jr.get_inherited(this, "PCClipWavPlayer", "lockObject"), fn() {
            let l_next = jr.as_i(jr.call_static("Math", "min_2", [jr.call(this, "getMaxRate_0", []), jr.call_static("Math", "max_2", [jr.call(this, "getMinRate_0", []), l_requested])]))
            case jr.truth(case jr.truth(jr.eq(l_next, jr.get_field(this, "rate"))) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.get_field(this, "clip"), "isOpen_0", [])) }) {
                True -> {
                jr.ret(jr.as_i(jr.get_field(this, "rate")))
                Nil
            }
                False -> Nil
            }
            jr.try_catch(fn() {
                let l_replacement = jr.call(this, "open_1", [l_next])
                let l_previous = jr.get_field(this, "clip")
                let l_volume = jr.as_f(jr.call(this, "getVolume_0", []))
                let l_active = jr.call(l_previous, "isRunning_0", [])
                let l_position = jr.as_j(jr.call(this, "getMediaTime_0", []))
                jr.call(l_previous, "removeLineListener_1", [this])
                jr.call(l_previous, "stop_0", [])
                jr.set_field(this, "clip", l_replacement)
                jr.set_field(this, "rate", jr.as_i(l_next))
                jr.call(l_previous, "close_0", [])
                jr.call(this, "setVolumeF_1", [jr.call_static("Math", "min_2", [jr.JFloat(1.0), l_volume])])
                jr.call(this, "setMediaTime_1", [l_position])
                case jr.truth(l_active) {
                    True -> {
                    jr.set_field(this, "nextStartMicros", jr.as_j(jr.JLong(0)))
                    jr.call(l_replacement, "loop_1", [jr.call(this, "clipRepeatCount_0", [])])
                    jr.call(l_replacement, "start_0", [])
                    Nil
                }
                    False -> Nil
                }
                Nil
            }, [#(["Exception"], fn(l_failure) { {
                jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "PCClipWavPlayer", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "PCClipWavPlayer", "commonStrings"), "PROCESS"), l_failure])
                Nil
            } })], fn() { Nil })
            jr.ret(jr.as_i(jr.get_field(this, "rate")))
            Nil
        })
        jr.JNull
    })
}

fn c1_m17__close(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.monitor(jr.get_inherited(this, "PCClipWavPlayer", "lockObject"), fn() {
            jr.incr(fn() { jr.get_field(this, "request") }, fn(jv) { jr.set_field(this, "request", jv) }, 1, True)
            jr.call(jr.get_field(this, "clip"), "removeLineListener_1", [this])
            jr.call(jr.get_field(this, "clip"), "stop_0", [])
            jr.call(jr.get_field(this, "clip"), "close_0", [])
            jr.set_field(this, "samples", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_BYTE_ARRAY"))
            jr.call_inherited(this, "PCClipWavPlayer", "setState_1", [jr.get_static("Player", "CLOSED")])
            Nil
        })
    jr.JNull
}

fn c1_m18__getcontenttype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")
}

fn c1_m19__start(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.monitor(jr.get_inherited(this, "PCClipWavPlayer", "lockObject"), fn() {
            jr.call_inherited(this, "PCClipWavPlayer", "setState_1", [jr.get_static("Player", "STARTED")])
            let l_token = jr.as_j(jr.incr(fn() { jr.get_field(this, "request") }, fn(jv) { jr.set_field(this, "request", jv) }, 1, False))
            jr.call(jr.call_static("MusicThreadPool", "getInstance_0", []), "runTask_1", [jr.new_with("PCClipWavPlayer$1", this, [#("jc_token", l_token)], [])])
            Nil
        })
    jr.JNull
}

fn c1_m20__cliprepeatcount(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_count = jr.as_i(jr.call_inherited(this, "PCClipWavPlayer", "getLoopCount_0", []))
    jr.as_i(case jr.truth(jr.lt(l_count, jr.JInt(0))) { True -> jr.get_static("Clip", "LOOP_CONTINUOUSLY") False -> jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(l_count, jr.JInt(1))]) })
}

fn c1_m21__start2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_token] = jargs
    let l_token = jr.as_j(l_token)
    jr.method(fn() {
            jr.monitor(jr.get_inherited(this, "PCClipWavPlayer", "lockObject"), fn() {
            case jr.truth(case jr.truth(jr.ne(l_token, jr.get_field(this, "request"))) { True -> jr.JBool(True) False -> jr.eq(jr.call_inherited(this, "PCClipWavPlayer", "getState_0", []), jr.get_static("Player", "CLOSED")) }) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            jr.call(jr.get_field(this, "clip"), "setMicrosecondPosition_1", [jr.get_field(this, "nextStartMicros")])
            jr.set_field(this, "nextStartMicros", jr.as_j(jr.JLong(0)))
            jr.call(jr.get_field(this, "clip"), "loop_1", [jr.call(this, "clipRepeatCount_0", [])])
            jr.call(jr.get_field(this, "clip"), "start_0", [])
            jr.call_super("BasicPlayer", this, "start_0", [])
            Nil
        })
        jr.JNull
    })
}

fn c1_m22__stop(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.monitor(jr.get_inherited(this, "PCClipWavPlayer", "lockObject"), fn() {
            jr.incr(fn() { jr.get_field(this, "request") }, fn(jv) { jr.set_field(this, "request", jv) }, 1, True)
            jr.call(jr.get_field(this, "clip"), "stop_0", [])
            jr.call_super("BasicPlayer", this, "stop_0", [])
            Nil
        })
    jr.JNull
}

fn c1_m23__getcontrol(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_control_type] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.call(jr.JStr("RateControl"), "equals_1", [l_control_type])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("javax.microedition.media.control.RateControl"), "equals_1", [l_control_type]) }) {
            True -> {
            jr.ret(this)
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.new("NullControl", []))
        jr.JNull
    })
}

fn c1_m24__getcontrols(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.array_of("L", [this])
}

fn c1_m25__setvolume(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_left_volume, l_right_volume] = jargs
    let l_left_volume = jr.as_i(l_left_volume)
    let l_right_volume = jr.as_i(l_right_volume)
        let l_louder = jr.as_i(jr.call_static("Math", "max_2", [l_left_volume, l_right_volume]))
        jr.call(this, "setVolumeF_1", [jr.div(jr.to_f(l_louder), jr.JFloat(100.0))])
        case jr.truth(jr.call(jr.get_field(this, "clip"), "isControlSupported_1", [jr.get_field(jr.get_static("FloatControl", "Type"), "BALANCE")])) {
            True -> {
            let l_balance = jr.call(jr.get_field(this, "clip"), "getControl_1", [jr.get_field(jr.get_static("FloatControl", "Type"), "BALANCE")])
            jr.call(l_balance, "setValue_1", [case jr.truth(jr.eq(l_louder, jr.JInt(0))) { True -> jr.JInt(0) False -> jr.div(jr.to_f(jr.sub(l_right_volume, l_left_volume)), jr.to_f(l_louder)) }])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m26__getvolume(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_master_gain_float_control = jr.call(jr.get_field(this, "clip"), "getControl_1", [jr.get_field(jr.get_static("FloatControl", "Type"), "MASTER_GAIN")])
    jr.as_f(jr.to_f(jr.call_static("Math", "pow_2", [jr.JFloat(10.0), jr.div(jr.call(l_master_gain_float_control, "getValue_0", []), jr.JFloat(20.0))])))
}

fn c1_m27__setvolumef(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
        let l_gain = jr.as_f(case jr.truth(jr.eq(l_volume, jr.JFloat(0.0))) { True -> jr.call(l_master_gain_float_control, "getMinimum_0", []) False -> jr.mul(jr.JFloat(20.0), jr.to_f(jr.call_static("Math", "log10_1", [l_volume]))) })
        jr.call(l_master_gain_float_control, "setValue_1", [jr.call_static("Math", "max_2", [jr.call(l_master_gain_float_control, "getMinimum_0", []), jr.call_static("Math", "min_2", [l_gain, jr.call(l_master_gain_float_control, "getMaximum_0", [])])])])
    jr.JNull
}

fn c1_m28__getduration(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_j(jr.div(jr.call(jr.get_field(this, "clip"), "getMicrosecondLength_0", []), jr.JLong(1000)))
}

fn c1_m29__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event] = jargs
    jr.method(fn() {
            jr.monitor(jr.get_inherited(this, "PCClipWavPlayer", "lockObject"), fn() {
            case jr.truth(case jr.truth(jr.ne(jr.call(l_event, "getLine_0", []), jr.get_field(this, "clip"))) { True -> jr.JBool(True) False -> jr.eq(jr.call_inherited(this, "PCClipWavPlayer", "getState_0", []), jr.get_static("Player", "CLOSED")) }) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.call(jr.call(l_event, "getType_0", []), "equals_1", [jr.get_field(jr.get_static("LineEvent", "Type"), "STOP")])) {
                True -> {
                case jr.truth(case jr.truth(jr.call(jr.get_field(this, "clip"), "isRunning_0", [])) { True -> jr.JBool(True) False -> jr.lt(jr.call(jr.get_field(this, "clip"), "getFramePosition_0", []), jr.call(jr.get_field(this, "clip"), "getFrameLength_0", [])) }) {
                    True -> {
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                jr.call_inherited(this, "PCClipWavPlayer", "setState_1", [jr.get_static("Player", "PREFETCHED")])
                let l_size = jr.as_i(jr.call(jr.get_inherited(this, "PCClipWavPlayer", "listenersList"), "size_0", []))
                {
                    let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                    let l_listener = jr.call(jr.get_inherited(this, "PCClipWavPlayer", "listenersList"), "get_1", [jr.get(l_index)])
                    jr.call(l_listener, "playerUpdate_3", [this, jr.get_static("PlayerListener", "END_OF_MEDIA"), jr.JNull])
                    Nil
                })
                    Nil
                }
                Nil
            }
                False -> Nil
            }
            Nil
        })
        jr.JNull
    })
}

fn c1_jinit11(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_input_stream] = jargs
    jr.super_init("BasicPlayer", this, [])
    c1_jfields(this)
        jr.try_catch(fn() { let l_audio = jr.call_static("AudioSystem", "getAudioInputStream_1", [l_input_stream])
        jr.try_catch(fn() {
            jr.set_field(this, "sourceFormat", jr.call(l_audio, "getFormat_0", []))
            let l_bytes = jr.new("ByteArrayOutputStream", [])
            let l_buffer = jr.new_array("B", 1, [jr.JInt(8192)])
            let l_count = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_simple(fn() { jr.ne(jr.set(l_count, jr.as_i(jr.call(l_audio, "read_1", [l_buffer]))), jr.JInt(-1)) }, fn() {
                jr.call(l_bytes, "write_3", [l_buffer, jr.JInt(0), jr.get(l_count)])
                Nil
            })
            jr.set_field(this, "samples", jr.call(l_bytes, "toByteArray_0", []))
            jr.set_field(this, "clip", jr.call(this, "open_1", [jr.get_static("PCClipWavPlayer", "NORMAL_RATE")]))
            Nil
        }, [], fn() { case l_audio { jr.JNull -> Nil resource -> { jr.call(resource, "close_0", [])
        Nil } } }) }, [#(["Exception"], fn(l_failure) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "PCClipWavPlayer", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "PCClipWavPlayer", "commonStrings"), "CONSTRUCTOR"), l_failure])
            Nil
        } })], fn() { Nil })
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PCClipWavPlayer",
        "org.allbinary.media.audio.PCClipWavPlayer",
        "BasicPlayer",
        ["LineListener", "RateControl"],
        False,
        [#("logUtil", jr.JNull), #("clip", jr.JNull), #("sourceFormat", jr.JNull), #("samples", jr.JNull), #("rate", jr.JInt(0)), #("nextStartMicros", jr.JLong(0)), #("request", jr.JLong(0))],
        [#("NORMAL_RATE", jr.as_i(jr.JInt(100000)))],
        [
            jr.Method("getMediaTime_0", [], False, c1_m9__getmediatime), 
            jr.Method("setMediaTime_1", ["long"], False, c1_m10__setmediatime), 
            jr.Method("open_1", ["int"], False, c1_m12__open), 
            jr.Method("getRate_0", [], False, c1_m13__getrate), 
            jr.Method("getMinRate_0", [], False, c1_m14__getminrate), 
            jr.Method("getMaxRate_0", [], False, c1_m15__getmaxrate), 
            jr.Method("setRate_1", ["int"], False, c1_m16__setrate), 
            jr.Method("close_0", [], False, c1_m17__close), 
            jr.Method("getContentType_0", [], False, c1_m18__getcontenttype), 
            jr.Method("start_0", [], False, c1_m19__start), 
            jr.Method("clipRepeatCount_0", [], False, c1_m20__cliprepeatcount), 
            jr.Method("start2_1", ["long"], False, c1_m21__start2), 
            jr.Method("stop_0", [], False, c1_m22__stop), 
            jr.Method("getControl_1", ["String"], False, c1_m23__getcontrol), 
            jr.Method("getControls_0", [], False, c1_m24__getcontrols), 
            jr.Method("setVolume_2", ["int", "int"], False, c1_m25__setvolume), 
            jr.Method("getVolume_0", [], False, c1_m26__getvolume), 
            jr.Method("setVolumeF_1", ["float"], False, c1_m27__setvolumef), 
            jr.Method("getDuration_0", [], False, c1_m28__getduration), 
            jr.Method("update_1", ["LineEvent"], False, c1_m29__update), 
            jr.Method("jinit_1", ["InputStream"], False, c1_jinit11)],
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
                        jr.call(jr.outer(this, 1), "start2_1", [jr.get_field(this, "jc_token")])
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
        [#("jouter", jr.JNull), #("jc_token", jr.JNull)],
        [],
        [
            jr.Method("run_0", [], False, c2_m1__run), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

