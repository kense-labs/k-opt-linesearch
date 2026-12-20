import std;
import opt_linesearch from "..";

fn main() {
    // f(x) = x^2 (curv=2) at x=2, g=4, p=-4
    let r = opt_linesearch::step_length(2.0, 2.0, -4.0, 2.0, 0.1, 0.5, 20);
    assert(r.ok && r.alpha > 0.0 && r.f_new < 4.0);

    let asc = opt_linesearch::step_length(2.0, 2.0, 1.0, 1.0, 0.1, 0.5, 10);
    assert(!asc.ok && asc.rc == 2);
    assert(opt_linesearch::linesearch_diagnostic(asc.rc) == "direction is not a descent direction");
    print("E2E OK");
}
