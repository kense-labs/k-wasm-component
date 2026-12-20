import std;
import wasm_component from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for same_id in 0..2 {
        for emaj in 1..3 {
            for emin in 0..3 {
                for rmin in 0..3 {
                    let rid = if same_id == 1 { 5 } else { 6 };
                    let exp = same_id == 1 && emaj == 1 && emin >= rmin;
                    let r = wasm_component::link_component(5, emaj, emin, rid, 1, rmin);
                    let post = if exp { r.rc == 0 && r.resolved_minor == emin } else { r.rc > 0 };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
