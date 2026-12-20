import std;
import agent_mcpserver from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for init_i in 0..2 {
        for mi in 0..5 {
            let m = if mi == 0 { "initialize" } else if mi == 1 { "ping" } else if mi == 2 { "tools/list" } else if mi == 3 { "tools/call" } else { "bogus" };
            var srv = agent_mcpserver::ServerState { initialized: init_i == 1, calls_handled: 0 };
            let res = agent_mcpserver::handle_request(srv, m);
            let expected = mi < 4 && (init_i == 1 || mi == 0 || mi == 1);
            let post = if expected {
                res.rc == 0 && res.rpc_error == 0 && srv.calls_handled == 1
            } else {
                res.rc > 0 && res.rpc_error < 0 && srv.calls_handled == 0
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
