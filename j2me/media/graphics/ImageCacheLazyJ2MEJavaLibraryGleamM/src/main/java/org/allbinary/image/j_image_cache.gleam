// Generated Code Do Not Modify
// package org.allbinary.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class(), c5_class()]
}

// class ImageCache

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "tsUtil", jr.call_static("TsUtil", "getInstance_0", []))
    jr.set_field(this, "concurrentImageLoadingProcessor", jr.new("ConcurrentImageLoadingProcessor", [this]))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "commonSeps", jr.call_static("CommonSeps", "getInstance_0", []))
    jr.set_field(this, "resourceUtil", jr.call_static("ResourceUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobalsFactory", jr.call_static("GameGlobalsFactory", "getInstance_0", []))
    jr.set_field(this, "gdResources", jr.call_static("GDResources", "getInstance_0", []))
    jr.set_field(this, "loadNowList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "loadSoonList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "loadList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "loadAfterList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "lock", jr.new("SynchObject", []))
    jr.set_field(this, "firstTime", jr.JBool(True))
    jr.set_field(this, "totalLoaded", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "progressEnded", jr.JBool(False))
    jr.set_field(this, "hasAnyLazyAnimationFactories", jr.JBool(False))
    jr.set_field(this, "processor", jr.new_with("ImageCache$FirstProcessor", this, [], []))
    jr.set_field(this, "endProcessor", jr.call_static("Processor", "getInstance_0", []))
    jr.set_field(this, "LOAD_IMAGE_FOR_ANIMATION", jr.JStr("Load Image Animation"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ImageCache", "NULL_IMAGE_CACHE", jr.new("ImageCache", []))
    jr.JNull
}

fn c1_m25__firstprocess(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_log_util = jr.call_static("LogUtil", "getInstance_0", [])
        let l_is_h_t_m_l = jr.call_static("J2MEUtil", "isHTML_0", [])
        case jr.truth(l_is_h_t_m_l) {
            True -> {
            jr.set_field(this, "processor", jr.call_static("Processor", "getInstance_0", []))
            jr.set_field(this, "endProcessor", jr.new_with("ImageCache$HTMLEndProcessor", this, [], []))
            Nil
        }
            False -> {
            jr.set_field(this, "processor", jr.new_with("ImageCache$NotHTMLProcessor", this, [], []))
            jr.set_field(this, "endProcessor", jr.new_with("ImageCache$NotHTMLEndProcessor", this, [], []))
            jr.try_catch(fn() {
                jr.call(this, "runTask_0", [])
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(l_log_util, "putF_3", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "END_METHOD_NAME")])
                Nil
            } })], fn() { Nil })
            Nil
        }
        }
    jr.JNull
}

fn c1_m26__addlistener(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_renderer] = jargs
    jr.JNull
}

fn c1_m27__waitforloadnow(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.get_field(this, "firstTime")) {
            True -> {
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_ab_canvas = jr.get_field(l_ab_to_g_b_util, "abCanvas")
            jr.while_simple(fn() { case jr.truth(case jr.truth(jr.call(jr.get_field(this, "loadNowList"), "isEmpty_0", [])) { True -> case jr.truth(jr.not(jr.call(l_ab_canvas, "isInitialized_0", []))) { True -> jr.JBool(True) False -> case jr.truth(jr.call(l_ab_canvas, "isInitialized_0", [])) { True -> jr.get_field(this, "hasAnyLazyAnimationFactories") False -> jr.JBool(False) } } False -> jr.JBool(False) }) { True -> jr.not(jr.get_field(this, "progressEnded")) False -> jr.JBool(False) } }, fn() {
                jr.call_static("Thread", "sleep_1", [jr.JInt(120)])
                Nil
            })
            jr.set_field(this, "firstTime", jr.JBool(False))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m29__loadimageforanimation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_lazy_image_rotation_animation = jr.cell(jr.JNull)
            {
            case jr.truth(jr.call(jr.get_field(this, "loadNowList"), "isEmpty_0", [])) {
                True -> {
                jr.call(jr.get_field(this, "endProcessor"), "process_0", [])
                case jr.truth(jr.call(jr.get_field(this, "loadSoonList"), "isEmpty_0", [])) {
                    True -> {
                    case jr.truth(jr.call(jr.get_field(this, "loadAfterList"), "isEmpty_0", [])) {
                        True -> {
                        case jr.truth(jr.get_field(this, "firstTime")) {
                            True -> {
                            Nil
                        }
                            False -> case jr.truth(jr.get_field(jr.get_field(this, "gameGlobalsFactory"), "newCanvas")) {
                            True -> {
                            Nil
                        }
                            False -> {
                            jr.call(this, "loadNextImage_0", [])
                            Nil
                        }
                        }
                        }
                        jr.ret(jr.JNull)
                        Nil
                    }
                        False -> {
                        jr.set(l_lazy_image_rotation_animation, jr.call(jr.get_field(this, "loadAfterList"), "get_1", [jr.JInt(0)]))
                        case jr.truth(jr.call(this, "loadImageForLazyAnimation_1", [jr.get(l_lazy_image_rotation_animation)])) {
                            True -> {
                            jr.call(jr.get_field(this, "loadAfterList"), "remove_1", [jr.get(l_lazy_image_rotation_animation)])
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    }
                    }
                    Nil
                }
                    False -> {
                    jr.set(l_lazy_image_rotation_animation, jr.call(jr.get_field(this, "loadSoonList"), "get_1", [jr.JInt(0)]))
                    case jr.truth(jr.call(this, "loadImageForLazyAnimation_1", [jr.get(l_lazy_image_rotation_animation)])) {
                        True -> {
                        jr.call(jr.get_field(this, "loadSoonList"), "remove_1", [jr.get(l_lazy_image_rotation_animation)])
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                }
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            jr.set(l_lazy_image_rotation_animation, jr.call(jr.get_field(this, "loadNowList"), "get_1", [jr.JInt(0)]))
            Nil
        }
            case jr.truth(jr.call(this, "loadImageForLazyAnimation_1", [jr.get(l_lazy_image_rotation_animation)])) {
            True -> {
            {
                jr.call(jr.get_field(this, "loadNowList"), "remove_1", [jr.get(l_lazy_image_rotation_animation)])
                Nil
            }
            case jr.truth(jr.ne(jr.get_field(jr.get(l_lazy_image_rotation_animation), "layoutIndex"), jr.JInt(0))) {
                True -> {
                let l_list = jr.call(this, "getAssociated_1", [jr.get(l_lazy_image_rotation_animation)])
                {
                    let l_size = jr.as_i(jr.call(l_list, "size_0", []))
                    case jr.truth(jr.gt(l_size, jr.JInt(0))) {
                        True -> {
                        jr.call(jr.get_field(this, "loadSoonList"), "addAllList_1", [l_list])
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                Nil
            }
                False -> Nil
            }
            let l_progress_canvas = jr.call_static("ProgressCanvasFactory", "getInstance_0", [])
            let l_is_h_t_m_l = jr.call_static("J2MEUtil", "isHTML_0", [])
            case jr.truth(case jr.truth(jr.call(jr.get_field(this, "loadNowList"), "isEmpty_0", [])) { True -> case jr.truth(jr.not(l_is_h_t_m_l)) { True -> jr.JBool(True) False -> jr.get_field(this, "firstTime") } False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_progress_canvas, "endFromInitialLazyLoadingComplete_0", [])
                Nil
            }
                False -> {
                case jr.truth(jr.eq(jr.rem(jr.get_field(this, "totalLoaded"), jr.JInt(10)), jr.JInt(0))) {
                    True -> {
                    jr.call(l_progress_canvas, "addNormalPortion_2", [jr.JInt(1), jr.get_field(this, "LOAD_IMAGE_FOR_ANIMATION")])
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
            }
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m30__loadimages(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.while_simple(fn() { case jr.truth(jr.not(jr.call(jr.get_field(this, "loadList"), "isEmpty_0", []))) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.get_field(this, "loadNowList"), "isEmpty_0", [])) } }, fn() {
            jr.call(this, "loadImageForAnimations_0", [])
            jr.call(this, "loadNextImage_0", [])
            Nil
        })
    jr.JNull
}

fn c1_m31__loadimageforanimations(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.while_simple(fn() { jr.not(jr.call(jr.get_field(this, "loadNowList"), "isEmpty_0", [])) }, fn() {
            jr.call(this, "loadImageForAnimation_0", [])
            Nil
        })
    jr.JNull
}

fn c1_m32__loadremaininganimations(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.while_simple(fn() { case jr.truth(jr.not(jr.call(jr.get_field(this, "loadAfterList"), "isEmpty_0", []))) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.get_field(this, "loadNowList"), "isEmpty_0", [])) } }, fn() {
            jr.while_simple(fn() { jr.not(jr.call(jr.get_field(this, "loadNowList"), "isEmpty_0", [])) }, fn() {
                jr.call(this, "loadImageForAnimation_0", [])
                Nil
            })
            let l_lazy_image_rotation_animation = jr.cell(jr.JNull)
            {
                case jr.truth(jr.not(jr.call(jr.get_field(this, "loadAfterList"), "isEmpty_0", []))) {
                    True -> {
                    jr.set(l_lazy_image_rotation_animation, jr.call(jr.get_field(this, "loadAfterList"), "removeAt_1", [jr.JInt(0)]))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
            case jr.truth(jr.ne(jr.get(l_lazy_image_rotation_animation), jr.JNull)) {
                True -> {
                jr.call(this, "loadImageForLazyAnimation_1", [jr.get(l_lazy_image_rotation_animation)])
                Nil
            }
                False -> Nil
            }
            Nil
        })
    jr.JNull
}

fn c1_m33__loadimageforlazyanimation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_lazy_image_rotation_animation] = jargs
    jr.method(fn() {
            let l_image = jr.call(jr.get_field(l_lazy_image_rotation_animation, "animationInterfaceFactoryInterface"), "getImage_0", [])
            case jr.truth(jr.call(this, "loadImage_1", [l_image])) {
            True -> {
            jr.call(l_lazy_image_rotation_animation, "setRealAnimation_0", [])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m34__loadnextimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_image = jr.cell(jr.JNull)
            {
            case jr.truth(jr.eq(jr.call(jr.get_field(this, "loadList"), "size_0", []), jr.JInt(0))) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            jr.set(l_image, jr.call(jr.get_field(this, "loadList"), "removeAt_1", [jr.JInt(0)]))
            Nil
        }
            jr.call(this, "loadImage_1", [jr.get(l_image)])
        jr.JNull
    })
}

fn c1_m35__loadimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(l_image, "isReady_0", [])) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            case jr.truth(jr.ne(jr.call(l_image, "getImage_0", []), jr.JNull)) {
                True -> {
                case jr.truth(jr.call(l_image, "setReady_0", [])) {
                    True -> {
                    case jr.truth(jr.call(l_image, "isReady_0", [])) {
                        True -> {
                        jr.incr(fn() { jr.get_field(this, "totalLoaded") }, fn(jv) { jr.set_field(this, "totalLoaded", jv) }, 1, True)
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> {
                let l_key = jr.call(l_image, "getName_0", [])
                let l_image2 = jr.call(this, "creatImage_1", [l_key])
                case jr.truth(jr.call(l_image2, "isReady_0", [])) {
                    True -> {
                    jr.call(this, "init_2", [l_image, l_image2])
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> {
                    jr.call(l_image, "setImage_1", [jr.call(l_image2, "getImage_0", [])])
                    Nil
                }
                }
                Nil
            }
            }
            Nil
        }
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m36__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image, l_image2] = jargs
        jr.call(l_image, "init_1", [jr.call(l_image2, "getImage_0", [])])
    jr.JNull
}

fn c1_m37__creatimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key] = jargs
        let l_input_stream = jr.call(jr.get_field(this, "resourceUtil"), "getResourceAsStream_1", [l_key])
        let l_image = jr.call(jr.call_static("ImageFactory", "getInstance_0", []), "createImageFromInputStream_1", [l_input_stream])
        jr.call(l_image, "setName_1", [l_key])
    l_image
}

fn c1_m38__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_caller, l_width, l_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        let l_found_index = jr.cell(jr.as_i(jr.call_inherited(this, "ImageCache", "getIndexWH_2", [l_width, l_height])))
        let l_image = jr.cell(jr.call_inherited(this, "ImageCache", "getFromAvailable_3", [jr.get(l_found_index), l_width, l_height]))
        case jr.truth(jr.eq(jr.get(l_image), jr.get_static("NullImage", "NULL_IMAGE"))) {
            True -> {
            jr.compound(fn() { jr.get_inherited(this, "ImageCache", "volume") }, fn(jv) { jr.add(jv, jr.mul(l_width, l_height)) }, fn(jv) { jr.set_inherited(this, "ImageCache", "volume", jv) })
            case jr.truth(jr.gt(jr.get_inherited(this, "ImageCache", "volume"), jr.JInt(32000))) {
                True -> {
                jr.call(jr.get_field(this, "tsUtil"), "gc_0", [])
                jr.set_inherited(this, "ImageCache", "volume", jr.JInt(0))
                Nil
            }
                False -> Nil
            }
            jr.set(l_image, jr.call_inherited(this, "ImageCache", "createImage_3", [l_caller, l_width, l_height]))
            case jr.truth(jr.gt(jr.get_inherited(this, "ImageCache", "nextIndex"), jr.sub(jr.alen(jr.get_inherited(this, "ImageCache", "widths")), jr.JInt(1)))) {
                True -> {
                case jr.truth(jr.eq(jr.get(l_found_index), jr.JInt(-1))) {
                    True -> {
                    jr.set(l_found_index, jr.as_i(jr.get_inherited(this, "ImageCache", "nextIndex")))
                    jr.aset(jr.get_inherited(this, "ImageCache", "widths"), jr.get_inherited(this, "ImageCache", "nextIndex"), l_width)
                    jr.aset(jr.get_inherited(this, "ImageCache", "heights"), jr.get_inherited(this, "ImageCache", "nextIndex"), l_height)
                    jr.incr(fn() { jr.get_inherited(this, "ImageCache", "nextIndex") }, fn(jv) { jr.set_inherited(this, "ImageCache", "nextIndex", jv) }, 1, True)
                    Nil
                }
                    False -> Nil
                }
                jr.call(jr.aget(jr.get_inherited(this, "ImageCache", "listOfList"), jr.get(l_found_index)), "add_1", [jr.get(l_image)])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
    jr.get(l_image)
}

fn c1_m39__getwithkey(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key] = jargs
        let l_image = jr.cell(jr.call_inherited(this, "ImageCache", "getImage_1", [l_key]))
        case jr.truth(jr.eq(jr.get(l_image), jr.get_static("NullImage", "NULL_IMAGE"))) {
            True -> {
            let l_input_stream = jr.JNull
            jr.try_catch(fn() {
                jr.set(l_image, jr.call(this, "createImageFromInputStream_2", [l_key, l_input_stream]))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                jr.call(jr.get_inherited(this, "ImageCache", "logUtil"), "put_4", [jr.JStr("Exception: Trying Again After GC"), this, jr.get_field(jr.get_field(this, "commonStrings"), "GET"), l_e])
                jr.call(jr.get_inherited(this, "ImageCache", "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("InputStream: ")]), "append_1", [jr.call(jr.call_static("StringUtil", "getInstance_0", []), "toString_1", [l_input_stream])]), "toString_0", []), this, jr.get_field(jr.get_field(this, "commonStrings"), "GET")])
                jr.call(jr.get_field(this, "tsUtil"), "gc_0", [])
                jr.call(jr.get_field(this, "tsUtil"), "gc_0", [])
                jr.call(jr.get_inherited(this, "ImageCache", "logUtil"), "putF_3", [jr.call_static("Memory", "getInfo_0", []), this, jr.get_field(jr.get_field(this, "commonStrings"), "GET")])
                jr.call_static("Thread", "sleep_1", [jr.JInt(100)])
                jr.set(l_image, jr.call(this, "createImageFromInputStream_2", [l_key, l_input_stream]))
                Nil
            } })], fn() { Nil })
            jr.call(jr.get_inherited(this, "ImageCache", "hashtable"), "put_2", [l_key, jr.get(l_image)])
            Nil
        }
            False -> Nil
        }
    jr.get(l_image)
}

fn c1_m40__getindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key] = jargs
    jr.method(fn() {
            let l_gd_resources = jr.call_static("GDResources", "getInstance_0", [])
            let l_resource_string_array = jr.get_field(l_gd_resources, "resourceStringArray")
            let l_size = jr.as_i(jr.alen(l_resource_string_array))
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            case jr.truth(jr.eq(jr.aget(l_resource_string_array, jr.get(l_index)), l_key)) {
                True -> {
                jr.ret(jr.as_i(jr.get(l_index)))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.call(jr.get_inherited(this, "ImageCache", "logUtil"), "putF_3", [jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.JStr("unable to find key: ")]), "append_1", [jr.call(jr.call_static("StringUtil", "getInstance_0", []), "toString_1", [l_key])]), "toString_0", []), this, jr.get_field(jr.get_field(this, "commonStrings"), "RUN")])
            jr.throw(jr.new("RuntimeException", []))
        jr.JNull
    })
}

fn c1_m41__createimagefrominputstream(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key, l_input_stream] = jargs
    jr.method(fn() {
            let l_gd_lazy_resources = jr.call_static("GDLazyResources", "getInstance_0", [])
            let l_resource_string_array = jr.get_field(l_gd_lazy_resources, "requiredResourcesBeforeLoadingArray")
            let l_size = jr.as_i(jr.alen(l_resource_string_array))
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            case jr.truth(jr.eq(l_key, jr.aget(l_resource_string_array, jr.get(l_index)))) {
                True -> {
                jr.ret(jr.call(this, "creatImage_1", [l_key]))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.call(this, "runTask_0", [])
            let l_index = jr.cell(jr.as_i(jr.call(this, "getIndex_1", [l_key])))
            let l_width = jr.as_i(jr.aget(jr.get_field(l_gd_lazy_resources, "imageResourceWidthArray"), jr.get(l_index)))
            let l_height = jr.as_i(jr.aget(jr.get_field(l_gd_lazy_resources, "imageResourceHeightArray"), jr.get(l_index)))
            let l_image = jr.call(this, "createImageLater_3", [l_key, l_width, l_height])
            {
            jr.call(jr.get_field(this, "loadList"), "add_1", [l_image])
            Nil
        }
            jr.ret(l_image)
        jr.JNull
    })
}

fn c1_m42__createimagelater(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key, l_width, l_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.call_static("MidpImage", "createImageLater_3", [l_key, l_width, l_height])
}

fn c1_m43__getassociated(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_lazy_image_rotation_animation] = jargs
        let l_list = jr.new("BasicArrayListD", [])
        {
            let l_lazy_image_rotation_animation2 = jr.cell(jr.JNull)
            let l_size = jr.as_i(jr.call(jr.get_field(this, "loadAfterList"), "size_0", []))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l_lazy_image_rotation_animation2, jr.call(jr.get_field(this, "loadAfterList"), "get_1", [jr.get(l_index)]))
                case jr.truth(jr.eq(jr.get_field(jr.get(l_lazy_image_rotation_animation2), "instanceId"), jr.get_field(l_lazy_image_rotation_animation, "instanceId"))) {
                    True -> {
                    jr.call(l_list, "add_1", [jr.get(l_lazy_image_rotation_animation2)])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            let l_size2 = jr.as_i(jr.call(l_list, "size_0", []))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.call(jr.get_field(this, "loadAfterList"), "remove_1", [jr.call(l_list, "get_1", [jr.get(l_index)])])
                Nil
            })
                Nil
            }
            Nil
        }
    l_list
}

fn c1_m44__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_lazy_image_rotation_animation] = jargs
        {
            jr.call(jr.get_field(this, "loadAfterList"), "add_1", [l_lazy_image_rotation_animation])
            Nil
        }
    jr.JNull
}

fn c1_m45__insertfirst(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_lazy_image_rotation_animation] = jargs
        case jr.truth(jr.call(jr.get_field(this, "loadNowList"), "contains_1", [l_lazy_image_rotation_animation])) {
            True -> {
            Nil
        }
            False -> {
            {
                jr.call(jr.get_field(this, "loadNowList"), "add_1", [l_lazy_image_rotation_animation])
                jr.call(jr.get_field(this, "loadAfterList"), "remove_1", [l_lazy_image_rotation_animation])
                Nil
            }
            Nil
        }
        }
        jr.call(this, "runTask_0", [])
    jr.JNull
}

fn c1_m46__progressended(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "progressEnded", jr.JBool(True))
    jr.JNull
}

fn c1_m47__runtask(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "processor"), "process_0", [])
    jr.JNull
}

fn c1_m48__initprogress(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.get_field(this, "firstTime")) {
            True -> {
            jr.set_field(this, "firstTime", jr.JBool(False))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m49__islazy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(True)
}

fn c1_jinit24(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("ImageCacheBase", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ImageCache",
        "org.allbinary.image.ImageCache",
        "ImageCacheBase",
        [],
        False,
        [#("tsUtil", jr.JNull), #("concurrentImageLoadingProcessor", jr.JNull), #("commonStrings", jr.JNull), #("commonSeps", jr.JNull), #("resourceUtil", jr.JNull), #("gameGlobalsFactory", jr.JNull), #("gdResources", jr.JNull), #("loadNowList", jr.JNull), #("loadSoonList", jr.JNull), #("loadList", jr.JNull), #("loadAfterList", jr.JNull), #("lock", jr.JNull), #("firstTime", jr.JBool(False)), #("totalLoaded", jr.JInt(0)), #("progressEnded", jr.JBool(False)), #("hasAnyLazyAnimationFactories", jr.JBool(False)), #("processor", jr.JNull), #("endProcessor", jr.JNull), #("LOAD_IMAGE_FOR_ANIMATION", jr.JNull)],
        [#("NULL_IMAGE_CACHE", jr.JNull)],
        [
            jr.Method("firstProcess_0", [], False, c1_m25__firstprocess), 
            jr.Method("addListener_1", ["Object"], False, c1_m26__addlistener), 
            jr.Method("waitForLoadNow_0", [], False, c1_m27__waitforloadnow), 
            jr.Method("loadImageForAnimation_0", [], False, c1_m29__loadimageforanimation), 
            jr.Method("loadImages_0", [], False, c1_m30__loadimages), 
            jr.Method("loadImageForAnimations_0", [], False, c1_m31__loadimageforanimations), 
            jr.Method("loadRemainingAnimations_0", [], False, c1_m32__loadremaininganimations), 
            jr.Method("loadImageForLazyAnimation_1", ["LazyImageRotationAnimation"], False, c1_m33__loadimageforlazyanimation), 
            jr.Method("loadNextImage_0", [], False, c1_m34__loadnextimage), 
            jr.Method("loadImage_1", ["MidpImage"], False, c1_m35__loadimage), 
            jr.Method("init_2", ["MidpImage", "MidpImage"], False, c1_m36__init), 
            jr.Method("creatImage_1", ["String"], False, c1_m37__creatimage), 
            jr.Method("get_3", ["String", "int", "int"], False, c1_m38__get), 
            jr.Method("getWithKey_1", ["Object"], False, c1_m39__getwithkey), 
            jr.Method("getIndex_1", ["Object"], False, c1_m40__getindex), 
            jr.Method("createImageFromInputStream_2", ["Object", "InputStream"], False, c1_m41__createimagefrominputstream), 
            jr.Method("createImageLater_3", ["String", "int", "int"], False, c1_m42__createimagelater), 
            jr.Method("getAssociated_1", ["LazyImageRotationAnimation"], False, c1_m43__getassociated), 
            jr.Method("add_1", ["LazyImageRotationAnimation"], False, c1_m44__add), 
            jr.Method("insertFirst_1", ["LazyImageRotationAnimation"], False, c1_m45__insertfirst), 
            jr.Method("progressEnded_0", [], False, c1_m46__progressended), 
            jr.Method("runTask_0", [], False, c1_m47__runtask), 
            jr.Method("initProgress_0", [], False, c1_m48__initprogress), 
            jr.Method("isLazy_0", [], False, c1_m49__islazy), 
            jr.Method("jinit_0", [], False, c1_jinit24)],
        c1_jfields,
        c1_jclinit,
    )
}

// class ImageCache$NotHTMLProcessor

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m1__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call(jr.get_field(jr.outer(this, 1), "concurrentImageLoadingProcessor"), "runTask_0", [])
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Processor", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "ImageCache$NotHTMLProcessor",
        "org.allbinary.image.ImageCache$NotHTMLProcessor",
        "Processor",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c2_m1__process), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

// class ImageCache$NotHTMLEndProcessor

fn c3_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m1__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_progress_canvas = jr.call_static("ProgressCanvasFactory", "getInstance_0", [])
            jr.call(l_progress_canvas, "endIfPaintedSinceStart_0", [])
    jr.JNull
}

fn c3_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Processor", this, [])
    c3_jfields(this)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "ImageCache$NotHTMLEndProcessor",
        "org.allbinary.image.ImageCache$NotHTMLEndProcessor",
        "Processor",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c3_m1__process), 
            jr.Method("jinit_0", [], False, c3_jinit)],
        c3_jfields,
        c3_jclinit,
    )
}

// class ImageCache$HTMLEndProcessor

fn c4_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_m1__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_size = jr.as_i(jr.get_field(jr.get_field(jr.outer(this, 1), "gdResources"), "currentLayoutRequiredTotal"))
            case jr.truth(jr.eq(l_size, jr.JInt(0))) {
                True -> {
                let l_progress_canvas = jr.call_static("ProgressCanvasFactory", "getInstance_0", [])
                jr.call(l_progress_canvas, "endIfPaintedSinceStart_0", [])
                Nil
            }
                False -> case jr.truth(jr.gt(jr.get_field(jr.outer(this, 1), "totalLoaded"), jr.div(l_size, jr.JInt(12)))) {
                True -> {
                let l_progress_canvas = jr.call_static("ProgressCanvasFactory", "getInstance_0", [])
                jr.call(l_progress_canvas, "endIfPaintedSinceStart_0", [])
                jr.set_field(jr.outer(this, 1), "endProcessor", jr.new_with("ImageCache$NotHTMLEndProcessor", this, [], []))
                Nil
            }
                False -> Nil
            }
            }
    jr.JNull
}

fn c4_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Processor", this, [])
    c4_jfields(this)
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "ImageCache$HTMLEndProcessor",
        "org.allbinary.image.ImageCache$HTMLEndProcessor",
        "Processor",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c4_m1__process), 
            jr.Method("jinit_0", [], False, c4_jinit)],
        c4_jfields,
        c4_jclinit,
    )
}

// class ImageCache$FirstProcessor

fn c5_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c5_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c5_m1__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call(jr.outer(this, 1), "firstProcess_0", [])
    jr.JNull
}

fn c5_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Processor", this, [])
    c5_jfields(this)
    this
}

fn c5_class() -> jr.Class {
    jr.Class(
        "ImageCache$FirstProcessor",
        "org.allbinary.image.ImageCache$FirstProcessor",
        "Processor",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c5_m1__process), 
            jr.Method("jinit_0", [], False, c5_jinit)],
        c5_jfields,
        c5_jclinit,
    )
}

