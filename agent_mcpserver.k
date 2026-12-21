namespace agent_mcpserver;

import std;
import .internal.agent_mcpserver_core;

struct ServerState {
    initialized:   bool = false,
    calls_handled: i64  = 0,
}

struct RpcReply {
    ok:        bool = false,
    rc:        i64  = 0,
    rpc_error: i64  = 0,
    method_id: i64  = 0,
}

inline fn mcpserver_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "method not found (-32601)"; }
    return "server not initialized (-32002)";
}

inline fn handle_request(srv: ServerState&, method: const u8[:]) -> RpcReply {
    let mc = agent_mcpserver_core::method_code(method);
    if mc == 0 {
        return RpcReply { ok: false, rc: 1, rpc_error: -32601, method_id: 0 };
    }
    if !srv.initialized && method != "initialize" && method != "ping" {
        return RpcReply { ok: false, rc: 2, rpc_error: -32002, method_id: mc };
    }
    if mc == 1 { srv.initialized = true; }
    srv.calls_handled += 1;
    return RpcReply { ok: true, rc: 0, rpc_error: 0, method_id: mc };
}
