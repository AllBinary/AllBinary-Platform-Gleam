// Generated Code Do Not Modify
// package org.allbinary.image.opengles
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class OpenGLESGL10Image

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "textureVertexFloatBuffer", jr.call(jr.call(jr.call_static("ByteBuffer", "allocateDirect_1", [jr.mul(jr.mul(jr.JInt(4), jr.JInt(4)), jr.JInt(2))]), "order_1", [jr.call_static("ByteOrder", "nativeOrder_0", [])]), "asFloatBuffer_0", []))
    jr.set_field(this, "realOpenGLESImageDraw", jr.new_with("OpenGLESGL10Image$1", this, [], []))
    jr.set_field(this, "openGLESImageDraw", jr.call_static("OpenGLESImageDraw", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__initvertices(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "textureVertexFloatBuffer"), "put_1", [jr.JFloat(0.0)])
        jr.call(jr.get_field(this, "textureVertexFloatBuffer"), "put_1", [jr.JFloat(1.0)])
        jr.call(jr.get_field(this, "textureVertexFloatBuffer"), "put_1", [jr.JFloat(1.0)])
        jr.call(jr.get_field(this, "textureVertexFloatBuffer"), "put_1", [jr.JFloat(1.0)])
        jr.call(jr.get_field(this, "textureVertexFloatBuffer"), "put_1", [jr.JFloat(0.0)])
        jr.call(jr.get_field(this, "textureVertexFloatBuffer"), "put_1", [jr.JFloat(0.0)])
        jr.call(jr.get_field(this, "textureVertexFloatBuffer"), "put_1", [jr.JFloat(1.0)])
        jr.call(jr.get_field(this, "textureVertexFloatBuffer"), "put_1", [jr.JFloat(0.0)])
        jr.call(jr.get_field(this, "textureVertexFloatBuffer"), "rewind_0", [])
    jr.JNull
}

fn c1_m6__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl] = jargs
        let l_gl10 = l_gl
        case jr.truth(jr.call_super("OpenGLESImage", this, "initTexture_1", [l_gl10])) {
            True -> {
            jr.call(jr.get_inherited(this, "OpenGLESGL10Image", "textureFactory"), "load_6", [l_gl10, jr.get_static("GL10", "GL_TEXTURE_2D"), jr.JInt(0), this, jr.JInt(0), jr.JBool(True)])
            jr.call(l_gl10, "glDisable_1", [jr.get_static("GL10", "GL_TEXTURE_2D")])
            jr.set_field(this, "openGLESImageDraw", jr.get_field(this, "realOpenGLESImageDraw"))
            jr.call(jr.call_static("OpenGLLogUtil", "getInstance_0", []), "logError_2", [l_gl10, this])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m7__drawregion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_view_height, l_x__src, l_y__src, l_width, l_height, l_x, l_y, l_z] = jargs
    let l_view_height = jr.as_i(l_view_height)
    let l_x__src = jr.as_f(l_x__src)
    let l_y__src = jr.as_f(l_y__src)
    let l_width = jr.as_f(l_width)
    let l_height = jr.as_f(l_height)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_z = jr.as_i(l_z)
        jr.call(jr.get_field(this, "openGLESImageDraw"), "drawRegion_9", [l_gl, l_view_height, l_x__src, l_y__src, l_width, l_height, l_x, l_y, l_z])
    jr.JNull
}

fn c1_m8__draw(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_x, l_y, l_z] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_z = jr.as_i(l_z)
        jr.call(jr.get_field(this, "openGLESImageDraw"), "draw_4", [l_gl, l_x, l_y, l_z])
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image, l_bitmap_factory, l_texture_factory] = jargs
        jr.super_init("OpenGLESImage", this, [l_image, l_bitmap_factory, l_texture_factory])
        c1_jfields(this)
        jr.call(this, "initVertices_0", [])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "OpenGLESGL10Image",
        "org.allbinary.image.opengles.OpenGLESGL10Image",
        "OpenGLESImage",
        [],
        False,
        [#("textureVertexFloatBuffer", jr.JNull), #("realOpenGLESImageDraw", jr.JNull), #("openGLESImageDraw", jr.JNull)],
        [],
        [
            jr.Method("initVertices_0", [], False, c1_m5__initvertices), 
            jr.Method("set_1", ["GL"], False, c1_m6__set), 
            jr.Method("drawRegion_9", ["GL10", "int", "float", "float", "float", "float", "int", "int", "int"], False, c1_m7__drawregion), 
            jr.Method("draw_4", ["GL10", "int", "int", "int"], False, c1_m8__draw), 
            jr.Method("jinit_3", ["MidpImage", "PlatformBitmapBaseFactory", "PlatformTextureBaseFactory"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

// class OpenGLESGL10Image$1

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "glUtil", jr.call_static("GLUtil", "getInstance_0", []))
    jr.set_field(this, "displayInfoSingleton", jr.call_static("DisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "textureVertexFloatBuffer", jr.get_field(jr.outer(this, 1), "textureVertexFloatBuffer"))
    jr.set_field(this, "regionTextureRectangleFloatArray", jr.new_array("F", 1, [jr.JInt(8)]))
    jr.set_field(this, "regionTextureVertexFloatBuffer", jr.call(jr.call(jr.call_static("ByteBuffer", "allocateDirect_1", [jr.mul(jr.mul(jr.JInt(4), jr.JInt(4)), jr.JInt(2))]), "order_1", [jr.call_static("ByteOrder", "nativeOrder_0", [])]), "asFloatBuffer_0", []))
    jr.set_field(this, "regionRectangleFloatArray", jr.array_of("F", [jr.JFloat(0.0), jr.JFloat(0.0), jr.JFloat(0.0), jr.JFloat(0.0), jr.JFloat(0.0), jr.JFloat(0.0), jr.JFloat(0.0), jr.JFloat(0.0), jr.JFloat(0.0), jr.JFloat(0.0), jr.JFloat(0.0), jr.JFloat(0.0)]))
    jr.set_field(this, "regionRectangleVertexFloatBuffer", jr.call(jr.call(jr.call_static("ByteBuffer", "allocateDirect_1", [jr.mul(jr.mul(jr.JInt(4), jr.JInt(4)), jr.JInt(3))]), "order_1", [jr.call_static("ByteOrder", "nativeOrder_0", [])]), "asFloatBuffer_0", []))
    jr.set_field(this, "openGLESImageProperties", jr.get_field(jr.outer(this, 1), "openGLESImageProperties"))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m9__drawregion(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_view_height, l_x__src, l_y__src, l_width, l_height, l_x, l_y, l_z] = jargs
    let l_view_height = jr.as_i(l_view_height)
    let l_x__src = jr.as_f(l_x__src)
    let l_y__src = jr.as_f(l_y__src)
    let l_width = jr.as_f(l_width)
    let l_height = jr.as_f(l_height)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_z = jr.as_i(l_z)
            let l_image_width = jr.as_i(jr.call(jr.outer(this, 1), "getWidth_0", []))
            let l_image_height = jr.as_i(jr.call(jr.outer(this, 1), "getHeight_0", []))
            jr.aset(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(7), jr.to_f(l_view_height))
            jr.aset(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(1), jr.sub(jr.aget(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(7)), l_height))
            jr.aset(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(3), l_width)
            jr.aset(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(4), jr.aget(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(1)))
            jr.aset(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(9), jr.aget(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(3)))
            jr.aset(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(10), jr.aget(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(7)))
            jr.aset(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(0), jr.div(l_x__src, l_image_width))
            jr.aset(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(1), jr.div(jr.add(l_y__src, l_height), l_image_height))
            jr.aset(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(2), jr.div(jr.add(l_x__src, l_width), l_image_width))
            jr.aset(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(3), jr.aget(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(1)))
            jr.aset(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(4), jr.aget(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(0)))
            jr.aset(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(5), jr.div(l_y__src, l_image_height))
            jr.aset(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(6), jr.aget(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(2)))
            jr.aset(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(7), jr.aget(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(5)))
            let l_u__center = jr.as_f(jr.div(jr.add(jr.aget(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(0)), jr.aget(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(2))), jr.JFloat(2.0)))
            let l_v__center = jr.as_f(jr.div(jr.add(jr.aget(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(5)), jr.aget(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(1))), jr.JFloat(2.0)))
            jr.call(jr.get_field(this, "glUtil"), "rotateUVs_4", [jr.get_field(this, "regionTextureRectangleFloatArray"), jr.to_f(jr.neg(jr.get_field(jr.get_field(this, "openGLESImageProperties"), "angle"))), l_u__center, l_v__center])
            jr.call(l_gl, "glPushMatrix_0", [])
            let l_image_processor = jr.get_field(jr.outer(this, 1), "imageProcessor")
            jr.call(jr.get_field(jr.outer(this, 1), "openGLESImageTranslate"), "translate_4", [l_gl, jr.outer(this, 1), jr.to_f(l_x), jr.to_f(jr.neg(l_y))])
            jr.call(l_image_processor, "scale_3", [l_gl, jr.get_field(jr.get_field(this, "openGLESImageProperties"), "scaleX"), jr.get_field(jr.get_field(this, "openGLESImageProperties"), "scaleY")])
            jr.call(l_image_processor, "colorMask_5", [l_gl, jr.get_field(jr.get_field(this, "openGLESImageProperties"), "redf"), jr.get_field(jr.get_field(this, "openGLESImageProperties"), "greenf"), jr.get_field(jr.get_field(this, "openGLESImageProperties"), "bluef"), jr.get_field(jr.get_field(this, "openGLESImageProperties"), "alphaf")])
            jr.call(jr.get_field(jr.outer(this, 1), "openGLESImageTranslate"), "translate2_2", [l_gl, jr.outer(this, 1)])
            jr.call(jr.get_field(this, "regionRectangleVertexFloatBuffer"), "put_1", [jr.get_field(this, "regionRectangleFloatArray")])
            jr.call(jr.get_field(this, "glUtil"), "position_2", [jr.get_field(this, "regionRectangleVertexFloatBuffer"), jr.JInt(0)])
            jr.call(l_gl, "glVertexPointer_4", [jr.JInt(3), jr.get_static("GL10", "GL_FLOAT"), jr.JInt(0), jr.get_field(this, "regionRectangleVertexFloatBuffer")])
            jr.call(l_gl, "glEnableClientState_1", [jr.get_static("GL10", "GL_VERTEX_ARRAY")])
            jr.call(l_gl, "glEnable_1", [jr.get_static("GL10", "GL_TEXTURE_2D")])
            jr.call(l_gl, "glBindTexture_2", [jr.get_static("GL10", "GL_TEXTURE_2D"), jr.get_field(jr.get_field(this, "openGLESImageProperties"), "textureID")])
            jr.call(l_gl, "glEnableClientState_1", [jr.get_static("GL10", "GL_TEXTURE_COORD_ARRAY")])
            jr.call(jr.get_field(this, "regionTextureVertexFloatBuffer"), "put_1", [jr.get_field(this, "regionTextureRectangleFloatArray")])
            jr.call(jr.get_field(this, "glUtil"), "position_2", [jr.get_field(this, "regionTextureVertexFloatBuffer"), jr.JInt(0)])
            jr.call(l_gl, "glTexCoordPointer_4", [jr.JInt(2), jr.get_static("GL10", "GL_FLOAT"), jr.JInt(0), jr.get_field(this, "regionTextureVertexFloatBuffer")])
            jr.call(l_gl, "glDrawArrays_3", [jr.get_static("GL10", "GL_TRIANGLE_STRIP"), jr.JInt(0), jr.JInt(4)])
            jr.call(l_gl, "glDisableClientState_1", [jr.get_static("GL10", "GL_VERTEX_ARRAY")])
            jr.call(l_gl, "glDisableClientState_1", [jr.get_static("GL10", "GL_TEXTURE_COORD_ARRAY")])
            jr.call(l_gl, "glDisable_1", [jr.get_static("GL10", "GL_TEXTURE_2D")])
            jr.call(l_gl, "glPopMatrix_0", [])
    jr.JNull
}

fn c2_m10__draw(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl, l_x, l_y, l_z] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_z = jr.as_i(l_z)
            let l_width = jr.as_i(jr.call(jr.outer(this, 1), "getWidth_0", []))
            let l_height = jr.as_i(jr.call(jr.outer(this, 1), "getHeight_0", []))
            jr.aset(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(7), jr.to_f(jr.call(jr.get_field(this, "displayInfoSingleton"), "getLastHeight_0", [])))
            jr.aset(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(1), jr.sub(jr.aget(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(7)), l_height))
            jr.aset(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(3), jr.to_f(l_width))
            jr.aset(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(4), jr.aget(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(1)))
            jr.aset(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(9), jr.aget(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(3)))
            jr.aset(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(10), jr.aget(jr.get_field(this, "regionRectangleFloatArray"), jr.JInt(7)))
            jr.aset(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(0), jr.JFloat(0.0))
            jr.aset(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(1), jr.JFloat(1.0))
            jr.aset(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(2), jr.JFloat(1.0))
            jr.aset(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(3), jr.JFloat(1.0))
            jr.aset(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(4), jr.JFloat(0.0))
            jr.aset(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(5), jr.JFloat(0.0))
            jr.aset(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(6), jr.JFloat(1.0))
            jr.aset(jr.get_field(this, "regionTextureRectangleFloatArray"), jr.JInt(7), jr.JFloat(0.0))
            jr.call(l_gl, "glPushMatrix_0", [])
            jr.call(jr.get_field(jr.outer(this, 1), "openGLESImageTranslate"), "translate_4", [l_gl, jr.outer(this, 1), jr.to_f(l_x), jr.to_f(jr.neg(l_y))])
            let l_image_processor = jr.get_field(jr.outer(this, 1), "imageProcessor")
            jr.call(l_image_processor, "scale_3", [l_gl, jr.get_field(jr.get_field(this, "openGLESImageProperties"), "scaleX"), jr.get_field(jr.get_field(this, "openGLESImageProperties"), "scaleY")])
            jr.call(l_image_processor, "colorMask_5", [l_gl, jr.get_field(jr.get_field(this, "openGLESImageProperties"), "redf"), jr.get_field(jr.get_field(this, "openGLESImageProperties"), "greenf"), jr.get_field(jr.get_field(this, "openGLESImageProperties"), "bluef"), jr.get_field(jr.get_field(this, "openGLESImageProperties"), "alphaf")])
            jr.call(jr.get_field(jr.outer(this, 1), "openGLESImageTranslate"), "translate2_2", [l_gl, jr.outer(this, 1)])
            jr.call(jr.get_field(this, "regionRectangleVertexFloatBuffer"), "put_1", [jr.get_field(this, "regionRectangleFloatArray")])
            jr.call(jr.get_field(this, "glUtil"), "position_2", [jr.get_field(this, "regionRectangleVertexFloatBuffer"), jr.JInt(0)])
            jr.call(l_gl, "glVertexPointer_4", [jr.JInt(3), jr.get_static("GL10", "GL_FLOAT"), jr.JInt(0), jr.get_field(this, "regionRectangleVertexFloatBuffer")])
            jr.call(l_gl, "glEnableClientState_1", [jr.get_static("GL10", "GL_VERTEX_ARRAY")])
            jr.call(l_gl, "glEnable_1", [jr.get_static("GL10", "GL_TEXTURE_2D")])
            jr.call(l_gl, "glBindTexture_2", [jr.get_static("GL10", "GL_TEXTURE_2D"), jr.get_field(jr.get_field(this, "openGLESImageProperties"), "textureID")])
            jr.call(l_gl, "glEnableClientState_1", [jr.get_static("GL10", "GL_TEXTURE_COORD_ARRAY")])
            jr.call(jr.get_field(this, "glUtil"), "rotateUVs_4", [jr.get_field(this, "regionTextureRectangleFloatArray"), jr.to_f(jr.neg(jr.get_field(jr.get_field(this, "openGLESImageProperties"), "angle"))), jr.JFloat(0.5), jr.JFloat(0.5)])
            jr.call(jr.get_field(this, "glUtil"), "position_2", [jr.get_field(this, "textureVertexFloatBuffer"), jr.JInt(0)])
            jr.call(jr.get_field(this, "textureVertexFloatBuffer"), "put_1", [jr.get_field(this, "regionTextureRectangleFloatArray")])
            jr.call(jr.get_field(this, "glUtil"), "position_2", [jr.get_field(this, "textureVertexFloatBuffer"), jr.JInt(0)])
            jr.call(l_gl, "glTexCoordPointer_4", [jr.JInt(2), jr.get_static("GL10", "GL_FLOAT"), jr.JInt(0), jr.get_field(this, "textureVertexFloatBuffer")])
            jr.call(l_gl, "glDrawArrays_3", [jr.get_static("GL10", "GL_TRIANGLE_STRIP"), jr.JInt(0), jr.JInt(4)])
            jr.call(l_gl, "glDisableClientState_1", [jr.get_static("GL10", "GL_VERTEX_ARRAY")])
            jr.call(l_gl, "glDisableClientState_1", [jr.get_static("GL10", "GL_TEXTURE_COORD_ARRAY")])
            jr.call(l_gl, "glDisable_1", [jr.get_static("GL10", "GL_TEXTURE_2D")])
            jr.call(l_gl, "glPopMatrix_0", [])
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("OpenGLESImageDraw", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "OpenGLESGL10Image$1",
        "org.allbinary.image.opengles.OpenGLESGL10Image$1",
        "OpenGLESImageDraw",
        [],
        False,
        [#("jouter", jr.JNull), #("glUtil", jr.JNull), #("displayInfoSingleton", jr.JNull), #("textureVertexFloatBuffer", jr.JNull), #("regionTextureRectangleFloatArray", jr.JNull), #("regionTextureVertexFloatBuffer", jr.JNull), #("regionRectangleFloatArray", jr.JNull), #("regionRectangleVertexFloatBuffer", jr.JNull), #("openGLESImageProperties", jr.JNull)],
        [],
        [
            jr.Method("drawRegion_9", ["GL10", "int", "float", "float", "float", "float", "int", "int", "int"], False, c2_m9__drawregion), 
            jr.Method("draw_4", ["GL10", "int", "int", "int"], False, c2_m10__draw), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

