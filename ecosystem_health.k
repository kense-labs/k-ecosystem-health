namespace ecosystem_health;

import std;
import .internal.ecosystem_health_core;

struct HealthReport {
    ok:           bool = false,
    rc:           i64  = 0,
    health_grade: i64  = 0, // 0=stale, 1=needs_attention, 2=healthy
}

inline fn health_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "negative_health_metric";
}

inline fn count_activity(commits_90d: i64, days_since_release: i64, crit_issues: i64) -> HealthReport {
    if !ecosystem_health_core::non_neg3(commits_90d, days_since_release, crit_issues) {
        return HealthReport { ok: false, rc: 1, .. };
    }
    var status: i64 = 0;
    if commits_90d >= 1 && days_since_release <= 180 { status = 1; }
    if days_since_release <= 90 && commits_90d >= 3 && crit_issues == 0 { status = 2; }
    return HealthReport { ok: true, rc: 0, health_grade: status };
}
