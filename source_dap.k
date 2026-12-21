namespace source_dap;

import std;
import .internal.source_dap_core;

// state: 0=running, 1=paused, 2=terminated
struct DebugSession {
    state:   i64 = 0,
    pc_line: i64 = 1,
}

struct DebugReply {
    ok:          bool = false,
    rc:          i64  = 0,
    state_after: i64  = 0,
    pc_after:    i64  = 0,
}

inline fn dap_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unknown_debug_command"; }
    if rc == 2 { return "session_terminated"; }
    if rc == 3 { return "command_requires_paused_state"; }
    return "unknown_error";
}

inline fn handle_debug(dbg: DebugSession&, cmd: i64) -> DebugReply {
    if !source_dap_core::valid_cmd(cmd) {
        return DebugReply { ok: false, rc: 1, state_after: dbg.state, pc_after: dbg.pc_line };
    }
    if dbg.state == 2 {
        return DebugReply { ok: false, rc: 2, state_after: 2, pc_after: dbg.pc_line };
    }
    if cmd == 2 && dbg.state != 1 {
        return DebugReply { ok: false, rc: 3, state_after: dbg.state, pc_after: dbg.pc_line };
    }
    if cmd == 1 { dbg.state = 1; }
    else if cmd == 2 { dbg.pc_line += 1; }
    else if cmd == 3 { dbg.state = 0; }
    else { dbg.state = 2; }
    return DebugReply { ok: true, rc: 0, state_after: dbg.state, pc_after: dbg.pc_line };
}
