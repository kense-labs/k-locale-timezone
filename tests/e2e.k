import std;
import locale_timezone from "..";

fn main() {
    let r = locale_timezone::display_zone(-300, true);
    assert(r.ok && !r.east && r.hours == 4 && r.minutes == 0);

    let bad = locale_timezone::display_zone(900, false);
    assert(!bad.ok && bad.rc == 1);
    assert(locale_timezone::timezone_diagnostic(bad.rc) == "utc_offset_out_of_range");

    let ist = locale_timezone::display_zone(330, false);
    assert(ist.ok && ist.east && ist.hours == 5 && ist.minutes == 30);
    assert(locale_timezone::timezone_diagnostic(0) == "ok");
    assert(locale_timezone::timezone_diagnostic(1) == "utc_offset_out_of_range");
    assert(locale_timezone::timezone_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
