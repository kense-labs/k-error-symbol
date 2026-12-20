import std;
import error_symbol from "..";

fn main() {
    var tbl = error_symbol::SymTable { .. };
    assert(error_symbol::register_symbol(tbl, 0x1000, 16, 7) == 0);
    assert(error_symbol::register_symbol(tbl, 0x1020, 8, 9) == 0);
    var res = error_symbol::ResolvedSym { .. };
    // 01: resolve inside range
    assert(error_symbol::resolve_symbol(tbl, 0x1005, res) == 0 && res.sym_id == 7 && res.offset == 5);

    // 02: half-open exclusive end rejected
    let rc_end = error_symbol::resolve_symbol(tbl, 0x1010, res);
    assert(rc_end == 2 && res.sym_id == -1 && error_symbol::symbol_diagnostic(rc_end) == "address not mapped to any symbol");

    // 03: overlapping registration rejected
    assert(error_symbol::register_symbol(tbl, 0x1008, 4, 11) == 1 && tbl.count == 2);
    print("E2E OK");
}
