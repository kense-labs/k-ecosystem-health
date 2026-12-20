import std;
import ecosystem_health from "..";

fn main() {
    let h = ecosystem_health::count_activity(5, 30, 0);
    assert(h.ok && h.health_grade == 2);
    let w = ecosystem_health::count_activity(5, 30, 1);
    assert(w.ok && w.health_grade == 1);

    let bad = ecosystem_health::count_activity(-1, 10, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(ecosystem_health::health_diagnostic(bad.rc) == "negative_health_metric");
    print("E2E OK");
}
