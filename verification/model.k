import std;
import source_dap from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for st in 0..3 {
        for cmd in 1..6 {
            var d = source_dap::DebugSession { state: st, pc_line: 5 };
            let exp = cmd <= 4 && st != 2 && !(cmd == 2 && st != 1);
            let r = source_dap::handle_debug(d, cmd);
            let want_pc = if exp && cmd == 2 { 6 } else { 5 };
            let post = if exp { r.rc == 0 && r.pc_after == want_pc } else { r.rc > 0 && d.state == st && d.pc_line == 5 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
