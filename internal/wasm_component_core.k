namespace wasm_component_core;

import std;

inline fn iface_valid(id: i64, major: i64, minor: i64) -> bool {
    return id > 0 && major >= 0 && minor >= 0;
}
