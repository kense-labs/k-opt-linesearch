namespace opt_linesearch;

import std;
import .internal.opt_linesearch_core;

struct LineStep {
    ok:         bool = false,
    rc:         i64  = 0,
    alpha:      f64  = 0.0,
    backtracks: i64  = 0,
    f_new:      f64  = 0.0,
}

inline fn linesearch_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid line-search parameters"; }
    if rc == 2 { return "direction is not a descent direction"; }
    return "armijo condition not satisfied within max backtracks";
}

// Backtracking Armijo on f(x) = 0.5 * curv * x^2
inline fn step_length(curv: f64, x: f64, p: f64, alpha0: f64, c1: f64, rho: f64, max_bt: i64) -> LineStep {
    if curv <= 0.0 || alpha0 <= 0.0 || c1 <= 0.0 || c1 >= 1.0 || rho <= 0.0 || rho >= 1.0 || max_bt < 1 {
        return LineStep { ok: false, rc: 1, .. };
    }
    let f0 = opt_linesearch_core::quad_f(curv, x);
    let g = curv * x;
    if g * p >= 0.0 {
        return LineStep { ok: false, rc: 2, .. };
    }
    var a = alpha0;
    for bt in 0..max_bt {
        let fn_v = opt_linesearch_core::quad_f(curv, x + a * p);
        if fn_v <= f0 + c1 * a * g * p {
            return LineStep { ok: true, rc: 0, alpha: a, backtracks: bt, f_new: fn_v };
        }
        a *= rho;
    }
    return LineStep { ok: false, rc: 3, alpha: a, backtracks: max_bt, .. };
}
