namespace datafile_rdf_core;

import std;

inline fn seen(arr: const i64[:], n: i64, v: i64) -> bool {
    let lim = if n < arr.len { n } else { arr.len };
    for i in 0..lim {
        if arr[i] == v { return true; }
    }
    return false;
}
