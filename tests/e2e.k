import std;
import industry_quality from "..";

fn main() {
    let g = industry_quality::mark_quality(50, 0, 100, true);
    assert(g.ok && g.quality_code == 0 && g.usable);

    let hi = industry_quality::mark_quality(105, 0, 100, true);
    assert(!hi.ok && hi.rc == 2 && hi.quality_code == 2 && !hi.usable);
    assert(industry_quality::quality_diagnostic(hi.rc) == "measurement_not_good_quality");
    print("E2E OK");
}
