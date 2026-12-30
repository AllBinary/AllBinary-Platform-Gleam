// Generated Code Do Not Modify
// package org.allbinary.media.audio.music
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class MusicManager

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "commonSeps", jr.call_static("CommonSeps", "getInstance_0", []))
    jr.set_field(this, "basicArrayListUtil", jr.call_static("BasicArrayListUtil", "getInstance_0", []))
    jr.set_field(this, "gameTickTimeDelayHelper", jr.call_static("GameTickTimeDelayHelperFactory", "getInstance_0", []))
    jr.set_field(this, "playerStateUtil", jr.call_static("PlayerStateUtil", "getInstance_0", []))
    jr.set_field(this, "timeDelayHelper", jr.new("TimeDelayHelper", [jr.JInt(0)]))
    jr.set_field(this, "playerListener", jr.new_with("MusicManager$MusicManagerPlayerListener", this, [], [this]))
    jr.set_field(this, "PLAY", jr.JStr("Play "))
    jr.set_field(this, "SONG", jr.JStr(" for: "))
    jr.set_field(this, "NEXT_SONG", jr.concat(jr.get_field(jr.call_static("CommonLabels", "getInstance_0", []), "NEXT"), jr.JStr(" Song: ")))
    jr.set_field(this, "STOPPING", jr.JStr("Stopping Current Song: "))
    jr.set_field(this, "ENDING", jr.JStr("Ending Current Song: "))
    jr.set_field(this, "WAITING_FOR_MEDIA_TO_END", jr.JStr("Waiting for media to end"))
    jr.set_field(this, "ALREADY_PLAYING", jr.JStr("Already Playing: "))
    jr.set_field(this, "ALREADY_ENDED", jr.JStr("Last Song already ended: "))
    jr.set_field(this, "currentSongSound", jr.call_static("NoSound", "getInstance_0", []))
    jr.set_field(this, "nextSongSound", jr.call_static("NoSound", "getInstance_0", []))
    jr.set_field(this, "stopped", jr.JBool(True))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m24__startnewsong(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_field(this, "nextSongSound"), jr.call_static("NoSound", "getInstance_0", []))) {
            True -> {
            let l_random_song_sound = jr.call(jr.get_field(this, "basicArrayListUtil"), "getRandom_1", [jr.get_field(this, "songList")])
            jr.call(this, "nextSong_3", [l_random_song_sound, jr.JInt(0), jr.JInt(0)])
            Nil
        }
            False -> Nil
        }
        jr.call(this, "process_0", [])
    jr.JNull
}

fn c1_m25__nextsong(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_next_song_sound, l_left_volume, l_right_volume] = jargs
    let l_left_volume = jr.as_i(l_left_volume)
    let l_right_volume = jr.as_i(l_right_volume)
        jr.call_static("PreLogUtil", "put_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.get_field(this, "NEXT_SONG")]), "append_1", [jr.call(l_next_song_sound, "getResource_0", [])]), "toString_0", []), this, jr.get_field(jr.get_field(this, "commonStrings"), "PROCESS")])
        jr.set_field(this, "nextSongSound", l_next_song_sound)
        jr.call(this, "reset_0", [])
        jr.set_field(this, "stopped", jr.JBool(False))
    jr.JNull
}

fn c1_m26__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "reset", jr.JBool(True))
    jr.JNull
}

fn c1_m27__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.try_catch(fn() {
            case jr.truth(jr.get_field(this, "stopped")) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.eq(jr.call(jr.get_field(this, "songList"), "size_0", []), jr.JInt(0))) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(case jr.truth(jr.call(jr.get_field(this, "timeDelayHelper"), "isTime_1", [jr.get_field(jr.get_field(this, "gameTickTimeDelayHelper"), "startTime")])) { True -> jr.not(jr.get_field(this, "noDuration")) False -> jr.JBool(False) }) { True -> jr.JBool(True) False -> jr.get_field(this, "reset") }) {
                True -> {
                jr.set_field(this, "reset", jr.JBool(False))
                jr.set_field(this, "noDuration", jr.JBool(False))
                let l_ending_current_song_sound = jr.get_field(this, "currentSongSound")
                let l_next_song_sound = jr.get_field(this, "nextSongSound")
                jr.set_field(this, "nextSongSound", jr.call_static("NoSound", "getInstance_0", []))
                case jr.truth(jr.eq(l_next_song_sound, jr.call_static("NoSound", "getInstance_0", []))) {
                    True -> {
                    jr.set_field(this, "currentSongSound", jr.call(jr.call_static("BasicArrayListUtil", "getInstance_0", []), "getRandom_1", [jr.get_field(this, "songList")]))
                    Nil
                }
                    False -> {
                    jr.set_field(this, "currentSongSound", l_next_song_sound)
                    Nil
                }
                }
                let l_starting_current_song_sound = jr.get_field(this, "currentSongSound")
                let l_duration = jr.as_j(jr.call(jr.get_field(this, "currentSongSound"), "getDuration_0", []))
                jr.set_field(jr.get_field(this, "timeDelayHelper"), "delay", jr.to_i(l_duration))
                case jr.truth(jr.le(l_duration, jr.JLong(0))) {
                    True -> {
                    let l__n_o___d_u_r_a_t_i_o_n___f_o_r = jr.JStr("No Duration for: ")
                    jr.call_static("PreLogUtil", "put_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [l__n_o___d_u_r_a_t_i_o_n___f_o_r]), "append_1", [jr.call(jr.get_field(this, "currentSongSound"), "getResource_0", [])]), "toString_0", []), this, jr.get_field(jr.get_field(this, "commonStrings"), "PROCESS")])
                    jr.call(jr.call(jr.get_field(this, "currentSongSound"), "getPlayerP_0", []), "addPlayerListener_1", [jr.get_field(this, "playerListener")])
                    jr.set_field(this, "noDuration", jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.ne(l_ending_current_song_sound, jr.call_static("NoSound", "getInstance_0", []))) {
                    True -> {
                    case jr.truth(case jr.truth(jr.eq(l_ending_current_song_sound, l_starting_current_song_sound)) { True -> jr.eq(jr.call(jr.call(l_ending_current_song_sound, "getPlayerP_0", []), "getState_0", []), jr.get_static("Player", "STARTED")) False -> jr.JBool(False) }) {
                        True -> {
                        jr.call_static("PreLogUtil", "put_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.get_field(this, "ALREADY_PLAYING")]), "append_1", [jr.call(l_ending_current_song_sound, "getResource_0", [])]), "toString_0", []), this, jr.get_field(jr.get_field(this, "commonStrings"), "PROCESS")])
                        jr.call_static("PreLogUtil", "put_3", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.get_field(this, "STOPPING")]), "append_1", [jr.call(l_ending_current_song_sound, "getResource_0", [])]), "append_1", [jr.get_field(this, "SONG")]), "appendlong_1", [l_duration]), "toString_0", []), this, jr.get_field(jr.get_field(this, "commonStrings"), "PROCESS")])
                        jr.call(jr.call(l_ending_current_song_sound, "getPlayerP_0", []), "stop_0", [])
                        jr.call(this, "waitForStateChange_2", [l_ending_current_song_sound, l_starting_current_song_sound])
                        Nil
                    }
                        False -> {
                        case jr.truth(jr.eq(jr.call(jr.call(l_ending_current_song_sound, "getPlayerP_0", []), "getState_0", []), jr.get_static("Player", "STARTED"))) {
                            True -> {
                            jr.call_static("PreLogUtil", "put_3", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.get_field(this, "STOPPING")]), "append_1", [jr.call(l_ending_current_song_sound, "getResource_0", [])]), "append_1", [jr.get_field(this, "SONG")]), "appendlong_1", [l_duration]), "toString_0", []), this, jr.get_field(jr.get_field(this, "commonStrings"), "PROCESS")])
                            jr.call(jr.call(l_ending_current_song_sound, "getPlayerP_0", []), "stop_0", [])
                            jr.call(this, "waitForStateChange_2", [l_ending_current_song_sound, l_starting_current_song_sound])
                            Nil
                        }
                            False -> {
                            jr.call_static("PreLogUtil", "put_3", [jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.get_field(this, "ALREADY_ENDED")]), "append_1", [jr.get_field(this, "PLAY")]), "append_1", [jr.call(l_starting_current_song_sound, "getResource_0", [])]), "toString_0", []), this, jr.get_field(jr.get_field(this, "commonStrings"), "PROCESS")])
                            case jr.truth(jr.call_static("AvianUtil", "isAvian_0", [])) {
                                True -> {
                                jr.call(jr.call(l_ending_current_song_sound, "getPlayerP_0", []), "stop_0", [])
                                jr.call(jr.call(l_starting_current_song_sound, "getPlayerP_0", []), "stop_0", [])
                                Nil
                            }
                                False -> Nil
                            }
                            jr.call(jr.call(l_starting_current_song_sound, "getPlayerP_0", []), "start_0", [])
                            Nil
                        }
                        }
                        Nil
                    }
                    }
                    Nil
                }
                    False -> {
                    jr.call_static("PreLogUtil", "put_3", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.get_field(this, "PLAY")]), "append_1", [jr.call(jr.get_field(this, "currentSongSound"), "getResource_0", [])]), "append_1", [jr.get_field(this, "SONG")]), "appendlong_1", [l_duration]), "toString_0", []), this, jr.get_field(jr.get_field(this, "commonStrings"), "PROCESS")])
                    jr.call(jr.call(jr.get_field(this, "currentSongSound"), "getPlayerP_0", []), "start_0", [])
                    Nil
                }
                }
                Nil
            }
                False -> Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_resource = jr.cell(jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
            case jr.truth(jr.ne(jr.get_field(this, "currentSongSound"), jr.call_static("NoSound", "getInstance_0", []))) {
                True -> {
                jr.set(l_resource, jr.call(jr.get_field(this, "currentSongSound"), "getResource_0", []))
                Nil
            }
                False -> Nil
            }
            jr.call_static("PreLogUtil", "putOE_4", [jr.concat(jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION_LABEL"), jr.get(l_resource)), this, jr.get_field(jr.get_field(this, "commonStrings"), "PROCESS"), l_e])
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_m28__waitforstatechange(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_ending_current_song_sound, l_starting_current_song_sound] = jargs
        jr.while_simple(fn() { jr.eq(jr.call(jr.call(l_ending_current_song_sound, "getPlayerP_0", []), "getState_0", []), jr.get_static("Player", "STARTED")) }, fn() {
            jr.call_static("PreLogUtil", "put_3", [jr.get_field(this, "WAITING_FOR_MEDIA_TO_END"), this, jr.get_field(jr.get_field(this, "commonStrings"), "PROCESS")])
            jr.call_static("Thread", "sleep_1", [jr.JInt(100)])
            Nil
        })
        jr.call_static("PreLogUtil", "put_3", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(jr.get_field(this, "playerStateUtil"), "convert_1", [jr.call(jr.call(l_ending_current_song_sound, "getPlayerP_0", []), "getState_0", [])])]), "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")]), "append_1", [jr.get_field(this, "PLAY")]), "append_1", [jr.call(l_starting_current_song_sound, "getResource_0", [])]), "toString_0", []), this, jr.get_field(jr.get_field(this, "commonStrings"), "PROCESS")])
        jr.call(jr.call(l_starting_current_song_sound, "getPlayerP_0", []), "start_0", [])
    jr.JNull
}

fn c1_m29__stop(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.try_catch(fn() {
            let l_current_song_sound = jr.get_field(this, "currentSongSound")
            case jr.truth(jr.ne(l_current_song_sound, jr.call_static("NoSound", "getInstance_0", []))) {
                True -> {
                jr.set_field(this, "stopped", jr.JBool(True))
                jr.call_static("PreLogUtil", "put_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.get_field(this, "ENDING")]), "append_1", [jr.call(l_current_song_sound, "getResource_0", [])]), "toString_0", []), this, jr.get_field(jr.get_field(this, "commonStrings"), "PROCESS")])
                jr.call(jr.call(l_current_song_sound, "getPlayerP_0", []), "stop_0", [])
                Nil
            }
                False -> Nil
            }
            jr.call(jr.get_field(this, "timeDelayHelper"), "setStartTime_1", [jr.JInt(0)])
            jr.call_static("PreLogUtil", "put_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.get_field(jr.get_field(this, "commonStrings"), "END")]), "append_1", [jr.call(jr.call_static("StringUtil", "getInstance_0", []), "toString_1", [l_current_song_sound])]), "toString_0", []), this, jr.get_field(jr.get_field(this, "commonStrings"), "END")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            let l_resource = jr.cell(jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
            case jr.truth(jr.ne(jr.get_field(this, "currentSongSound"), jr.call_static("NoSound", "getInstance_0", []))) {
                True -> {
                jr.set(l_resource, jr.call(jr.get_field(this, "currentSongSound"), "getResource_0", []))
                Nil
            }
                False -> Nil
            }
            jr.call_static("PreLogUtil", "putOE_4", [jr.concat(jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION_LABEL"), jr.get(l_resource)), this, jr.get_field(jr.get_field(this, "commonStrings"), "END"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_music_service_class, l_song_list] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "songList", l_song_list)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "MusicManager",
        "org.allbinary.media.audio.music.MusicManager",
        "Object",
        [],
        False,
        [#("commonStrings", jr.JNull), #("commonSeps", jr.JNull), #("basicArrayListUtil", jr.JNull), #("gameTickTimeDelayHelper", jr.JNull), #("playerStateUtil", jr.JNull), #("timeDelayHelper", jr.JNull), #("playerListener", jr.JNull), #("PLAY", jr.JNull), #("SONG", jr.JNull), #("NEXT_SONG", jr.JNull), #("STOPPING", jr.JNull), #("ENDING", jr.JNull), #("WAITING_FOR_MEDIA_TO_END", jr.JNull), #("ALREADY_PLAYING", jr.JNull), #("ALREADY_ENDED", jr.JNull), #("songList", jr.JNull), #("currentSongSound", jr.JNull), #("nextSongSound", jr.JNull), #("reset", jr.JBool(False)), #("noDuration", jr.JBool(False)), #("stopped", jr.JBool(False))],
        [],
        [
            jr.Method("startNewSong_0", [], False, c1_m24__startnewsong), 
            jr.Method("nextSong_3", ["Sound", "int", "int"], False, c1_m25__nextsong), 
            jr.Method("reset_0", [], False, c1_m26__reset), 
            jr.Method("process_0", [], False, c1_m27__process), 
            jr.Method("waitForStateChange_2", ["Sound", "Sound"], False, c1_m28__waitforstatechange), 
            jr.Method("stop_0", [], False, c1_m29__stop), 
            jr.Method("jinit_2", ["Class", "BasicArrayList"], False, c1_jinit23)],
        c1_jfields,
        c1_jclinit,
    )
}

// class MusicManager$MusicManagerPlayerListener

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m3__playerupdate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_player, l_event, l_event_data] = jargs
            jr.call_static("PreLogUtil", "put_3", [l_event, this, jr.get_field(jr.get_field(jr.get_field(this, "musicManager"), "commonStrings"), "PROCESS")])
            case jr.truth(case jr.truth(case jr.truth(jr.eq(l_event, jr.get_static("PlayerListener", "END_OF_MEDIA"))) { True -> jr.JBool(True) False -> jr.eq(l_event, jr.get_static("PlayerListener", "STOPPED")) }) { True -> jr.JBool(True) False -> jr.eq(l_event, jr.get_static("PlayerListener", "CLOSED")) }) {
                True -> {
                jr.call(jr.get_field(this, "musicManager"), "reset_0", [])
                Nil
            }
                False -> Nil
            }
    jr.JNull
}

fn c2_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_music_manager] = jargs
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "musicManager", l_music_manager)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "MusicManager$MusicManagerPlayerListener",
        "org.allbinary.media.audio.music.MusicManager$MusicManagerPlayerListener",
        "Object",
        ["PlayerListener"],
        False,
        [#("jouter", jr.JNull), #("musicManager", jr.JNull)],
        [],
        [
            jr.Method("playerUpdate_3", ["Player", "String", "Object"], False, c2_m3__playerupdate), 
            jr.Method("jinit_1", ["MusicManager"], False, c2_jinit2)],
        c2_jfields,
        c2_jclinit,
    )
}

