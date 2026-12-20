namespace datafile_rdf_core;

import std;

fn seen(arr: const i64[:], n: i64, v: i64) -> bool {
    for i in 0..n {
        if arr[i] == v { return true; }
    }
    return false;
}
