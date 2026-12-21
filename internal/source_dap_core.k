namespace source_dap_core;

import std;

// cmd: 1=pause, 2=step_over, 3=continue, 4=disconnect
inline fn valid_cmd(cmd: i64) -> bool {
    return cmd >= 1 && cmd <= 4;
}
