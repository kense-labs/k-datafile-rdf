import std;
import datafile_rdf from "..";

fn main() {
    var g = datafile_rdf::RdfGraph { .. };
    assert(datafile_rdf::add_triple(g, 1, 10, 2));
    assert(datafile_rdf::add_triple(g, 2, 10, 1)); // cycle!
    assert(datafile_rdf::add_triple(g, 2, 20, 3));
    let r = datafile_rdf::traverse_graph(g, 1, 10);
    assert(r.ok && r.reachable_nodes == 2);

    let bad = datafile_rdf::traverse_graph(g, 0, 10);
    assert(!bad.ok && bad.rc == 1);
    assert(datafile_rdf::rdf_diagnostic(bad.rc) == "invalid_rdf_start_or_predicate");
    print("E2E OK");
}
