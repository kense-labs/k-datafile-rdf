import std;
import datafile_rdf from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var g = datafile_rdf::RdfGraph { .. };
    datafile_rdf::add_triple(g, 1, 10, 2);
    datafile_rdf::add_triple(g, 2, 10, 1);
    datafile_rdf::add_triple(g, 2, 20, 3);
    var idx: i64 = 0;
    let starts: const i64[4] = [0, 1, 2, 3];
    let preds:  const i64[4] = [-1, 0, 10, 20];
    for si in 0..4 {
        for pi in 0..4 {
            let exp = starts[si] > 0 && preds[pi] >= 0;
            let r = datafile_rdf::traverse_graph(g, starts[si], preds[pi]);
            var wr: i64 = 1;
            if starts[si] == 1 && preds[pi] == 0 { wr = 3; }
            else if starts[si] == 1 && preds[pi] == 10 { wr = 2; }
            else if starts[si] == 2 && preds[pi] == 0 { wr = 3; }
            else if starts[si] == 2 && preds[pi] == 10 { wr = 2; }
            else if starts[si] == 2 && preds[pi] == 20 { wr = 2; }
            let post = if exp { r.rc == 0 && r.reachable_nodes == wr } else { r.rc == 1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
