namespace error_symbol;
import std;
import .internal.error_symbol_core;

struct ResolvedSym {
    sym_id: i64 = -1,
    offset: u64 = 0,
}

struct SymTable {
    count: i64     = 0,
    bases: u64[32] = [0; 32],
    sizes: u64[32] = [0; 32],
    ids:   i64[32] = [0; 32],
}

inline fn symbol_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid or overlapping symbol range"; }
    return "address not mapped to any symbol";
}

inline fn register_symbol(tbl: SymTable&, base: u64, size: u64, sym_id: i64) -> i64 {
    if size == 0 || sym_id < 0 || tbl.count >= 32 { return 1; }
    for i in tbl.count {
        if error_symbol_core::ranges_overlap(base, size, tbl.bases[(i) & 31], tbl.sizes[(i) & 31]) {
            return 1;
        }
    }
    tbl.bases[(tbl.count) & 31] = base;
    tbl.sizes[(tbl.count) & 31] = size;
    tbl.ids[(tbl.count) & 31] = sym_id;
    tbl.count += 1;
    return 0;
}

inline fn resolve_symbol(tbl: SymTable&, pc: u64, out: ResolvedSym&) -> i64 {
    out = ResolvedSym { .. };
    for i in tbl.count {
        let base = tbl.bases[(i) & 31];
        let sz = tbl.sizes[(i) & 31];
        if pc >= base && pc < base + sz {
            out = ResolvedSym { sym_id: tbl.ids[(i) & 31], offset: pc - base };
            return 0;
        }
    }
    return 2;
}
