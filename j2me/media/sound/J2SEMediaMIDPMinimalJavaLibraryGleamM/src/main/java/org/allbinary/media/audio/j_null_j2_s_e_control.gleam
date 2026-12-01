// Generated Code Do Not Modify
// package org.allbinary.media.audio
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class NullJ2SEControl

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type] = jargs
        jr.super_init("SoundControl", this, [l_type])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "NullJ2SEControl",
        "org.allbinary.media.audio.NullJ2SEControl",
        "SoundControl",
        [],
        False,
        [],
        [],
        [
            jr.Method("jinit_1", ["Type"], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

