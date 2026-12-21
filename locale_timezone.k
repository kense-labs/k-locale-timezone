namespace locale_timezone;

import std;
import .internal.locale_timezone_core;

struct ZoneDisplay {
    ok:      bool = false,
    rc:      i64  = 0,
    east:    bool = true,
    hours:   i64  = 0,
    minutes: i64  = 0,
}

inline fn timezone_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "utc_offset_out_of_range"; }
    return "unknown_error";
}

inline fn display_zone(offset_min: i64, dst: bool) -> ZoneDisplay {
    if offset_min < -720 || offset_min > 840 {
        return ZoneDisplay { ok: false, rc: 1, .. };
    }
    let eff = offset_min + (if dst { 60 } else { 0 });
    let mag = locale_timezone_core::abs_i64(eff);
    return ZoneDisplay { ok: true, rc: 0, east: eff >= 0, hours: mag / 60, minutes: mag % 60 };
}
