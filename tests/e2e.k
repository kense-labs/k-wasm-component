import std;
import wasm_component from "..";

fn main() {
    let ok = wasm_component::link_component(10, 1, 3, 10, 1, 2);
    assert(ok.ok && ok.iface_id == 10 && ok.resolved_minor == 3);

    let old = wasm_component::link_component(10, 1, 1, 10, 1, 2);
    assert(!old.ok && old.rc == 3);
    assert(wasm_component::component_diagnostic(old.rc) == "incompatible component interface SemVer version");

    let diff = wasm_component::link_component(10, 1, 2, 11, 1, 2);
    assert(!diff.ok && diff.rc == 2);
    let e1 = wasm_component::link_component(0, 1, 0, 10, 1, 0);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
