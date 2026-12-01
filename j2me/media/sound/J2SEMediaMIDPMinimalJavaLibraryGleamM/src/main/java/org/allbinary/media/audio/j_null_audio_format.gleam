// Generated Code Do Not Modify
// package org.allbinary.media.audio
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class NullAudioFormat

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("NullAudioFormat", "NULL_AUDIO_FORMAT", jr.new("AudioFormat", [jr.get_field(jr.get_static("AudioFormat", "Encoding"), "PCM_UNSIGNED"), jr.JFloat(0.0), jr.JInt(0), jr.JInt(0), jr.JInt(0), jr.JFloat(0.0), jr.JBool(False)]))
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "NullAudioFormat",
        "org.allbinary.media.audio.NullAudioFormat",
        "Object",
        [],
        False,
        [],
        [#("NULL_AUDIO_FORMAT", jr.JNull)],
        [
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

