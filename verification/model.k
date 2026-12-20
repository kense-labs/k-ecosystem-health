import std;
import ecosystem_health from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let cmts:  const i64[2] = [-1, 5];
    let days:  const i64[2] = [30, 200];
    let crits: const i64[4] = [-1, 0, 1, 2];
    for ci in 0..2 {
        for di in 0..2 {
            for bi in 0..4 {
                let exp = cmts[ci] >= 0 && crits[bi] >= 0;
                let r = ecosystem_health::count_activity(cmts[ci], days[di], crits[bi]);
                var wg: i64 = 0;
                if days[di] <= 90 && crits[bi] == 0 { wg = 2; }
                else if days[di] <= 180 { wg = 1; }
                let post = if exp { r.rc == 0 && r.health_grade == wg } else { r.rc == 1 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
