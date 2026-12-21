namespace opt_linesearch_core;

import std;

inline fn quad_f(a: f64, x: f64) -> f64 {
    return 0.5 * a * x * x;
}
