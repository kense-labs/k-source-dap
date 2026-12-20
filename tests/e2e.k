import std;
import source_dap from "..";

fn main() {
    var d = source_dap::DebugSession { state: 0, pc_line: 10 };
    let e = source_dap::handle_debug(d, 2); // step while running => error
    assert(!e.ok && e.rc == 3);
    assert(source_dap::dap_diagnostic(e.rc) == "command_requires_paused_state");

    assert(source_dap::handle_debug(d, 1).ok && d.state == 1);
    let st = source_dap::handle_debug(d, 2);
    assert(st.ok && st.pc_after == 11);
    assert(source_dap::handle_debug(d, 4).ok && d.state == 2);
    assert(source_dap::dap_diagnostic(99) == "unknown_error");
    let e1 = source_dap::handle_debug(d, 99);
    assert(!e1.ok && e1.rc == 1);
    let e2 = source_dap::handle_debug(d, 1);
    assert(!e2.ok && e2.rc == 2);
    var d2 = source_dap::DebugSession { state: 1, pc_line: 1 };
    let r3 = source_dap::handle_debug(d2, 3);
    assert(r3.ok && r3.state_after == 0);
    print("E2E OK");
}
