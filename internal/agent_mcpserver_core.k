namespace agent_mcpserver_core;

import std;

inline fn method_code(m: const u8[:]) -> i64 {
    if m == "initialize" { return 1; }
    if m == "ping" { return 2; }
    if m == "tools/list" { return 3; }
    if m == "tools/call" { return 4; }
    return 0;
}
