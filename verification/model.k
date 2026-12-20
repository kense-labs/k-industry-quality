import std;
import industry_quality from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let vals: const i64[4]  = [-5, 0, 50, 105];
    let soks: const bool[2] = [false, true];
    let maxs: const i64[2]  = [0, 100];
    for vi in 0..4 {
        for si in 0..2 {
            for mi in 0..2 {
                let exp = maxs[mi] > 0 && soks[si] && vals[vi] >= 0 && vals[vi] <= maxs[mi];
                let r = industry_quality::mark_quality(vals[vi], 0, maxs[mi], soks[si]);
                let post = if exp { r.rc == 0 && r.usable && r.quality_code == 0 } else { r.rc > 0 && !r.usable };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
