namespace collab_ot;

import std;
import .internal.collab_ot_core;

struct OtTransformed {
    ok:      bool = false,
    rc:      i64  = 0,
    new_pos: i64  = 0,
    length:  i64  = 0,
}

inline fn ot_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_edit_position_or_length"; }
    return "duplicate_site_ids_in_ot";
}

inline fn transform_edit(op_pos: i64, op_len: i64, site_a: i64, other_pos: i64, other_len: i64, site_b: i64) -> OtTransformed {
    if !collab_ot_core::valid_op(op_pos, op_len) || !collab_ot_core::valid_op(other_pos, other_len) {
        return OtTransformed { ok: false, rc: 1, .. };
    }
    if site_a <= 0 || site_b <= 0 || site_a == site_b {
        return OtTransformed { ok: false, rc: 2, .. };
    }
    var npos = op_pos;
    if op_pos > other_pos || (op_pos == other_pos && site_a > site_b) {
        npos = op_pos + other_len;
    }
    return OtTransformed { ok: true, rc: 0, new_pos: npos, length: op_len };
}
