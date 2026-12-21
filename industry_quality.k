namespace industry_quality;

import std;
import .internal.industry_quality_core;

struct QualityTag {
    ok:           bool = false,
    rc:           i64  = 0,
    quality_code: i64  = 0, // 0=GOOD, 1=SENSOR_FAULT, 2=OUT_OF_RANGE
    usable:       bool = false,
}

inline fn quality_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_engineering_range"; }
    return "measurement_not_good_quality";
}

inline fn mark_quality(value: i64, min_eng: i64, max_eng: i64, sensor_ok: bool) -> QualityTag {
    if min_eng >= max_eng {
        return QualityTag { ok: false, rc: 1, quality_code: 2, usable: false };
    }
    if !sensor_ok {
        return QualityTag { ok: false, rc: 2, quality_code: 1, usable: false };
    }
    if value < min_eng || value > max_eng {
        return QualityTag { ok: false, rc: 2, quality_code: 2, usable: false };
    }
    let q: i64 = 0;
    return QualityTag { ok: true, rc: 0, quality_code: q, usable: industry_quality_core::quality_usable(q) };
}
