namespace datafile_rdf;

import std;
import .internal.datafile_rdf_core;

struct RdfGraph {
    count: i64     = 0,
    subj:  i64[16] = [0; 16],
    pred:  i64[16] = [0; 16],
    obj:   i64[16] = [0; 16],
}

struct TraverseResult {
    ok:              bool = false,
    rc:              i64  = 0,
    reachable_nodes: i64  = 0,
}

inline fn rdf_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid_rdf_start_or_predicate";
}

inline fn add_triple(g: RdfGraph&, s: i64, p: i64, o: i64) -> bool {
    if s <= 0 || p <= 0 || o <= 0 || g.count >= 16 { return false; }
    let i = g.count;
    let ii = i & 15;
    g.subj[ii] = s; g.pred[ii] = p; g.obj[ii] = o;
    g.count = i + 1;
    return true;
}

inline fn traverse_graph(g: RdfGraph&, start_node: i64, pred_filter: i64) -> TraverseResult {
    if start_node <= 0 || pred_filter < 0 {
        return TraverseResult { ok: false, rc: 1, .. };
    }
    var vis:  i64[16] = [0; 16];
    var vcnt: i64     = 1;
    vis[0] = start_node;
    var head: i64 = 0;
    while head < vcnt && vcnt < 16 {
        let cur = vis[head];
        head += 1;
        for i in 0..16 {
            if i >= g.count { break; }
            if g.subj[i] == cur && (pred_filter == 0 || g.pred[i] == pred_filter) {
                let nxt = g.obj[i];
                if !datafile_rdf_core::seen(vis[..], vcnt, nxt) {
                    if vcnt < 16 {
                        vis[vcnt] = nxt;
                        vcnt += 1;
                    }
                }
            }
        }
    }
    return TraverseResult { ok: true, rc: 0, reachable_nodes: vcnt };
}
