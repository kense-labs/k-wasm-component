namespace wasm_component;

import std;
import .internal.wasm_component_core;

struct LinkResult {
    ok:             bool = false,
    rc:             i64  = 0,
    iface_id:       i64  = 0,
    resolved_minor: i64  = 0,
}

inline fn component_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid component interface identifier or version"; }
    if rc == 2 { return "interface id mismatch"; }
    return "incompatible component interface SemVer version";
}

inline fn link_component(exp_id: i64, exp_major: i64, exp_minor: i64, req_id: i64, req_major: i64, req_minor: i64) -> LinkResult {
    if !wasm_component_core::iface_valid(exp_id, exp_major, exp_minor) || !wasm_component_core::iface_valid(req_id, req_major, req_minor) {
        return LinkResult { ok: false, rc: 1, .. };
    }
    if exp_id != req_id {
        return LinkResult { ok: false, rc: 2, .. };
    }
    if exp_major != req_major || exp_minor < req_minor {
        return LinkResult { ok: false, rc: 3, .. };
    }
    return LinkResult { ok: true, rc: 0, iface_id: exp_id, resolved_minor: exp_minor };
}
