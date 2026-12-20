import std;
import agent_mcpserver from "..";

fn main() {
    var srv = agent_mcpserver::ServerState { .. };
    let p = agent_mcpserver::handle_request(srv, "ping");
    assert(p.ok && p.method_id == 2 && !srv.initialized);
    let deny = agent_mcpserver::handle_request(srv, "tools/call");
    assert(!deny.ok && deny.rc == 2 && deny.rpc_error == -32002);
    assert(agent_mcpserver::mcpserver_diagnostic(deny.rc) == "server not initialized (-32002)");

    let init = agent_mcpserver::handle_request(srv, "initialize");
    let call = agent_mcpserver::handle_request(srv, "tools/call");
    assert(init.ok && srv.initialized && call.ok && srv.calls_handled == 3);

    let unk = agent_mcpserver::handle_request(srv, "unknown/method");
    assert(!unk.ok && unk.rc == 1 && unk.rpc_error == -32601);
    assert(agent_mcpserver::mcpserver_diagnostic(0) == "ok");
    assert(agent_mcpserver::mcpserver_diagnostic(1) == "method not found (-32601)");
    print("E2E OK");
}
