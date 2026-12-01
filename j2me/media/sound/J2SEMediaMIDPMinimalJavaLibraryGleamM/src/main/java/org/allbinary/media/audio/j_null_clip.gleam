// Generated Code Do Not Modify
// package org.allbinary.media.audio
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class NullClip

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("NullClip", "NULL_CONTROL", jr.new("NullJ2SEControl", [jr.get_field(jr.get_static("BooleanControl", "Type"), "MUTE")]))
    jr.JNull
}

fn c1_m2__open(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_format, l_data, l_offset, l_buffer_size] = jargs
    let l_offset = jr.as_i(l_offset)
    let l_buffer_size = jr.as_i(l_buffer_size)
    jr.JNull
}

fn c1_m3__open(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_stream] = jargs
    jr.JNull
}

fn c1_m4__getframelength(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_m5__getmicrosecondlength(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_j(jr.JLong(0))
}

fn c1_m6__setframeposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frames] = jargs
    let l_frames = jr.as_i(l_frames)
    jr.JNull
}

fn c1_m7__setmicrosecondposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_microseconds] = jargs
    let l_microseconds = jr.as_j(l_microseconds)
    jr.JNull
}

fn c1_m8__setlooppoints(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start, l_end] = jargs
    let l_start = jr.as_i(l_start)
    let l_end = jr.as_i(l_end)
    jr.JNull
}

fn c1_m9__loop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_count] = jargs
    let l_count = jr.as_i(l_count)
    jr.JNull
}

fn c1_m10__drain(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m11__flush(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m12__start(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m13__stop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m14__isrunning(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(False)
}

fn c1_m15__isactive(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(False)
}

fn c1_m16__getformat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("NullAudioFormat", "NULL_AUDIO_FORMAT")
}

fn c1_m17__getbuffersize(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_m18__available(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_m19__getframeposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_m20__getlongframeposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_j(jr.JLong(0))
}

fn c1_m21__getmicrosecondposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_j(jr.JLong(0))
}

fn c1_m22__getlevel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_f(jr.JFloat(0.0))
}

fn c1_m23__getlineinfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.new("DataLine$Info", [jr.call_inherited(this, "NullClip", "getClass_0", []), jr.get_static("NullAudioFormat", "NULL_AUDIO_FORMAT")])
}

fn c1_m24__open(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m25__close(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m26__isopen(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(False)
}

fn c1_m27__getcontrols(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.new_array("L", 1, [jr.JInt(0)])
}

fn c1_m28__iscontrolsupported(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_control] = jargs
    jr.JBool(False)
}

fn c1_m29__getcontrol(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_control] = jargs
    jr.get_static("NullClip", "NULL_CONTROL")
}

fn c1_m30__addlinelistener(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_listener] = jargs
    jr.JNull
}

fn c1_m31__removelinelistener(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_listener] = jargs
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "NullClip",
        "org.allbinary.media.audio.NullClip",
        "Object",
        ["Clip"],
        False,
        [],
        [#("NULL_CONTROL", jr.JNull)],
        [
            jr.Method("open_4", ["AudioFormat", "byteArr", "int", "int"], False, c1_m2__open), 
            jr.Method("open_1", ["AudioInputStream"], False, c1_m3__open), 
            jr.Method("getFrameLength_0", [], False, c1_m4__getframelength), 
            jr.Method("getMicrosecondLength_0", [], False, c1_m5__getmicrosecondlength), 
            jr.Method("setFramePosition_1", ["int"], False, c1_m6__setframeposition), 
            jr.Method("setMicrosecondPosition_1", ["long"], False, c1_m7__setmicrosecondposition), 
            jr.Method("setLoopPoints_2", ["int", "int"], False, c1_m8__setlooppoints), 
            jr.Method("loop_1", ["int"], False, c1_m9__loop), 
            jr.Method("drain_0", [], False, c1_m10__drain), 
            jr.Method("flush_0", [], False, c1_m11__flush), 
            jr.Method("start_0", [], False, c1_m12__start), 
            jr.Method("stop_0", [], False, c1_m13__stop), 
            jr.Method("isRunning_0", [], False, c1_m14__isrunning), 
            jr.Method("isActive_0", [], False, c1_m15__isactive), 
            jr.Method("getFormat_0", [], False, c1_m16__getformat), 
            jr.Method("getBufferSize_0", [], False, c1_m17__getbuffersize), 
            jr.Method("available_0", [], False, c1_m18__available), 
            jr.Method("getFramePosition_0", [], False, c1_m19__getframeposition), 
            jr.Method("getLongFramePosition_0", [], False, c1_m20__getlongframeposition), 
            jr.Method("getMicrosecondPosition_0", [], False, c1_m21__getmicrosecondposition), 
            jr.Method("getLevel_0", [], False, c1_m22__getlevel), 
            jr.Method("getLineInfo_0", [], False, c1_m23__getlineinfo), 
            jr.Method("open_0", [], False, c1_m24__open), 
            jr.Method("close_0", [], False, c1_m25__close), 
            jr.Method("isOpen_0", [], False, c1_m26__isopen), 
            jr.Method("getControls_0", [], False, c1_m27__getcontrols), 
            jr.Method("isControlSupported_1", ["Control$Type"], False, c1_m28__iscontrolsupported), 
            jr.Method("getControl_1", ["Control$Type"], False, c1_m29__getcontrol), 
            jr.Method("addLineListener_1", ["LineListener"], False, c1_m30__addlinelistener), 
            jr.Method("removeLineListener_1", ["LineListener"], False, c1_m31__removelinelistener), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

