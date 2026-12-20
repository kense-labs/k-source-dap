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
    print("E2E OK");
}
