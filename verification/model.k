import std;
import locale_timezone from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for o_i in 0..8 {
        for dst in 0..2 {
            let off = if o_i == 0 { -800 } else if o_i == 1 { -480 } else if o_i == 2 { -300 } else if o_i == 3 { 0 } else if o_i == 4 { 330 } else if o_i == 5 { 480 } else if o_i == 6 { 840 } else { 900 };
            let exp = off >= -720 && off <= 840;
            let r = locale_timezone::display_zone(off, dst == 1);
            let eff = off + (if dst == 1 { 60 } else { 0 });
            let mag = if eff < 0 { -eff } else { eff };
            let post = if exp {
                r.rc == 0 && r.east == (eff >= 0) && r.hours == mag / 60 && r.minutes == mag % 60
            } else {
                r.rc == 1 && r.hours == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
