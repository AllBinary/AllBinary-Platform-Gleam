// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class NullShaderComposite

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("NullShaderComposite", "instance", jr.new_with("NullShaderComposite$1", jr.JNull, [], [jr.get_field(jr.call_static("OpenGLCapabilities", "getInstance_0", []), "VERSION_2_0"), jr.array_of("L", [jr.new("Shader", []), jr.new("Shader", [])]), jr.call_static("CompositeShaderUpdater", "getInstance_0", []), jr.call_static("ShaderInitializer", "getInstance_0", []), jr.call_static("ModelViewProjection", "getInstance_0", []), jr.call_static("NullOpenGLProcessorFactory", "getInstance_0", []), jr.call_static("NullOpenGLProcessorFactory", "getInstance_0", []), jr.call_static("NullOpenGLProcessorFactory", "getInstance_0", [])]))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("NullShaderComposite", "instance")
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_requires_open_g_l_version, l_shader_array, l_composite_shader_updater, l_shader_initializer, l_model_view_projection, l_color_open_g_l_processor, l_vertex_open_g_l_processor, l_disable_program_shader_open_g_l_processor] = jargs
        jr.super_init("ShaderComposite", this, [l_requires_open_g_l_version, l_shader_array, l_composite_shader_updater, l_shader_initializer, l_model_view_projection, l_color_open_g_l_processor, l_vertex_open_g_l_processor, l_disable_program_shader_open_g_l_processor])
        c1_jfields(this)
        jr.set_inherited(this, "NullShaderComposite", "useProgramShaderOpenGLProcessor", jr.call_static("NullOpenGLProcessorFactory", "getInstance_0", []))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "NullShaderComposite",
        "org.allbinary.graphics.opengles.shader.NullShaderComposite",
        "ShaderComposite",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_8", ["String", "ShaderArr", "CompositeShaderUpdater", "ShaderInitializer", "ModelViewProjection", "OpenGLProcessor", "OpenGLProcessor", "OpenGLProcessor"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

// class NullShaderComposite$1

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m1__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gl] = jargs
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("NullShaderComposite", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "NullShaderComposite$1",
        "org.allbinary.graphics.opengles.shader.NullShaderComposite$1",
        "NullShaderComposite",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("init_1", ["GL10"], False, c2_m1__init), 
            jr.Method("jinit_8", ["Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object"], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

