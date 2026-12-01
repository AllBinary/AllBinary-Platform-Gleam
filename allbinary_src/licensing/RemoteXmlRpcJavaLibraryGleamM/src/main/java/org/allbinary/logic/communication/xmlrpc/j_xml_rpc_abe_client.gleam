// Generated Code Do Not Modify
// package org.allbinary.logic.communication.xmlrpc
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class XmlRpcAbeClient

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "client", jr.get_static("NullXmlRpcHandler", "NULL_XML_RPC_HANDLER"))
    jr.set_field(this, "START_SERVER", jr.JStr("Start With Server #"))
    jr.set_field(this, "TRYING", jr.JStr("Trying Server #"))
    jr.set_field(this, "SEP", jr.get_field(jr.call_static("CommonLabels", "getInstance_0", []), "COLON_SEP"))
    jr.set_field(this, "CLIENT_INFO", jr.JStr("Client Info: \n"))
    jr.set_field(this, "RESULT", jr.add(jr.get_field(jr.call_static("CommonLabels", "getInstance_0", []), "RESULT_"), jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "NEW_LINE")))
    jr.set_field(this, "INVALID", jr.JStr("License data is Invalid Trying Other Servers"))
    jr.set_field(this, "EXCEPTION_IN_CLIENT", jr.JStr("Exception in client"))
    jr.set_field(this, "SERVER_REPORTED_ERROR", jr.JStr("Server reported error"))
    jr.set_field(this, "UNKNOWN_ERROR", jr.JStr("Unknown License Retrieval Failure"))
    jr.set_field(this, "TRYING_OTHER_SERVERS", jr.JStr("IOException Trying Other Servers"))
    jr.set_field(this, "HOST_NOT_RESOLVED_MSG", jr.JStr("Not Trying Again Since Host Unresolved"))
    jr.set_field(this, "HOST_NOT_RESOLVED", jr.JStr("Host is unresolved"))
    jr.set_field(this, "myRandomFactory", jr.call_static("MyRandomFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m25__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type] = jargs
        jr.call_static("ForcedLogUtil", "log_2", [jr.get_field(jr.get_field(this, "commonStrings"), "NOT_IMPLEMENTED"), this])
    jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT")
}

fn c1_m26__tryanother(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type] = jargs
    jr.method(fn() {
            case jr.truth(jr.lt(jr.call(this, "getServer_0", []), jr.call(this, "getMaxServers_0", []))) {
            True -> {
            jr.call(this, "setServer_1", [jr.add(jr.call(this, "getServer_0", []), jr.JInt(1))])
            Nil
        }
            False -> {
            jr.call(this, "setServer_1", [jr.JInt(0)])
            Nil
        }
        }
            case jr.truth(case jr.truth(jr.ne(jr.call(this, "getServer_0", []), jr.call(this, "getStart_0", []))) { True -> jr.not(jr.call(this, "isIsDone_0", [])) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.call(this, "get_1", [l_any_type]))
            Nil
        }
            False -> {
            jr.call(this, "setIsDone_1", [jr.JBool(True)])
            Nil
        }
        }
            jr.throw(jr.new("Exception", [jr.JStr("Tried All Servers But Still Failed")]))
        jr.JNull
    })
}

fn c1_m27__getclientinfo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "clientInfo")
}

fn c1_m28__getclient(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "client")
}

fn c1_m29__setclient(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_client] = jargs
        jr.set_field(this, "client", l_client)
    jr.JNull
}

fn c1_m30__getserver(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "server"))
}

fn c1_m31__setserver(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_server] = jargs
    let l_server = jr.as_i(l_server)
        jr.set_field(this, "server", jr.as_i(l_server))
    jr.JNull
}

fn c1_m32__getstart(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "start"))
}

fn c1_m33__setstart(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start] = jargs
    let l_start = jr.as_i(l_start)
        jr.set_field(this, "start", jr.as_i(l_start))
    jr.JNull
}

fn c1_m34__getmaxservers(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "maxServers"))
}

fn c1_m35__setmaxservers(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_max_servers] = jargs
    let l_max_servers = jr.as_i(l_max_servers)
        jr.set_field(this, "maxServers", jr.as_i(l_max_servers))
    jr.JNull
}

fn c1_m36__isisdone(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "isDone")
}

fn c1_m37__setisdone(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_is_done] = jargs
        jr.set_field(this, "isDone", l_is_done)
    jr.JNull
}

fn c1_m38__getremotemethod(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "remoteMethod")
}

fn c1_jinit24(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_client_info, l_remote_method] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "remoteMethod", l_remote_method)
        jr.set_field(this, "clientInfo", l_client_info)
        case jr.truth(jr.gt(jr.call(l_client_info, "getNumberOfLicenseServers_0", []), jr.JInt(1))) {
            True -> {
            jr.set_field(this, "maxServers", jr.as_i(jr.sub(jr.call(l_client_info, "getNumberOfLicenseServers_0", []), jr.JInt(2))))
            jr.set_field(this, "start", jr.as_i(jr.add(jr.call(jr.get_field(this, "myRandomFactory"), "getAbsoluteNextInt_1", [jr.get_field(this, "maxServers")]), jr.JInt(1))))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(l_client_info, "getNumberOfLicenseServers_0", []), jr.JInt(1))) {
            True -> {
            jr.set_field(this, "maxServers", jr.as_i(jr.JInt(0)))
            jr.set_field(this, "start", jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
        }
        jr.set_field(this, "isDone", jr.JBool(False))
        jr.set_field(this, "server", jr.as_i(jr.get_field(this, "start")))
        let l_string_buffer = jr.new("StringMaker", [])
        jr.call(l_string_buffer, "append_1", [jr.get_field(this, "START_SERVER")])
        jr.call(l_string_buffer, "appendint_1", [jr.call(this, "getServer_0", [])])
        jr.call(l_string_buffer, "append_1", [jr.get_field(this, "SEP")])
        jr.call(l_string_buffer, "append_1", [jr.call(l_client_info, "getLicenseServer_1", [jr.call(this, "getServer_0", [])])])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.call(l_string_buffer, "toString_0", []), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR")])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "XmlRpcAbeClient",
        "org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("remoteMethod", jr.JNull), #("clientInfo", jr.JNull), #("client", jr.JNull), #("server", jr.JInt(0)), #("start", jr.JInt(0)), #("maxServers", jr.JInt(0)), #("isDone", jr.JBool(False)), #("START_SERVER", jr.JNull), #("TRYING", jr.JNull), #("SEP", jr.JNull), #("CLIENT_INFO", jr.JNull), #("RESULT", jr.JNull), #("INVALID", jr.JNull), #("EXCEPTION_IN_CLIENT", jr.JNull), #("SERVER_REPORTED_ERROR", jr.JNull), #("UNKNOWN_ERROR", jr.JNull), #("TRYING_OTHER_SERVERS", jr.JNull), #("HOST_NOT_RESOLVED_MSG", jr.JNull), #("HOST_NOT_RESOLVED", jr.JNull), #("myRandomFactory", jr.JNull)],
        [#("isOnline", jr.JBool(True))],
        [
            jr.Method("get_1", ["Object"], False, c1_m25__get), 
            jr.Method("tryAnother_1", ["Object"], False, c1_m26__tryanother), 
            jr.Method("getClientInfo_0", [], False, c1_m27__getclientinfo), 
            jr.Method("getClient_0", [], False, c1_m28__getclient), 
            jr.Method("setClient_1", ["XmlRpcClient"], False, c1_m29__setclient), 
            jr.Method("getServer_0", [], False, c1_m30__getserver), 
            jr.Method("setServer_1", ["int"], False, c1_m31__setserver), 
            jr.Method("getStart_0", [], False, c1_m32__getstart), 
            jr.Method("setStart_1", ["int"], False, c1_m33__setstart), 
            jr.Method("getMaxServers_0", [], False, c1_m34__getmaxservers), 
            jr.Method("setMaxServers_1", ["int"], False, c1_m35__setmaxservers), 
            jr.Method("isIsDone_0", [], False, c1_m36__isisdone), 
            jr.Method("setIsDone_1", ["boolean"], False, c1_m37__setisdone), 
            jr.Method("getRemoteMethod_0", [], False, c1_m38__getremotemethod), 
            jr.Method("jinit_2", ["AbeClientInformationInterface", "String"], False, c1_jinit24)],
        c1_jfields,
        c1_jclinit,
    )
}

