import std;
import industry_quality from "..";

fn main() {
    let g = industry_quality::mark_quality(50, 0, 100, true);
    assert(g.ok && g.quality_code == 0 && g.usable);

    let hi = industry_quality::mark_quality(105, 0, 100, true);
    assert(!hi.ok && hi.rc == 2 && hi.quality_code == 2 && !hi.usable);
    assert(industry_quality::quality_diagnostic(hi.rc) == "measurement_not_good_quality");

    let b1 = industry_quality::mark_quality(50, 100, 100, true);
    assert(!b1.ok && b1.rc == 1);
    let b2_sf = industry_quality::mark_quality(50, 0, 100, false);
    assert(!b2_sf.ok && b2_sf.rc == 2 && b2_sf.quality_code == 1);
    assert(industry_quality::quality_diagnostic(0) == "ok");
    assert(industry_quality::quality_diagnostic(1) == "invalid_engineering_range");
    print("E2E OK");
}
