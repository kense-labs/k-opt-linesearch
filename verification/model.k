import std;
import opt_linesearch from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ps = [-2.0, 0.0, 1.0];
    let a0s = [0.5, 4.0];
    for pi in 0..3 {
        let p = ps[pi];
        for ai in 0..2 {
            let a0 = a0s[ai];
            let res = opt_linesearch::step_length(2.0, 2.0, p, a0, 0.1, 0.5, 16);
            let expected = p < 0.0;
            let post = if expected {
                res.rc == 0 && res.alpha > 0.0 && res.f_new <= 4.0 + 0.1 * res.alpha * 4.0 * p + 1.0e-12
            } else {
                res.rc == 2
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
