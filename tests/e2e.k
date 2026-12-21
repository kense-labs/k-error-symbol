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
    // 04: find_symbol_base, contains_address, resolve_batch, clear_symbols
    assert(error_symbol::find_symbol_base(tbl, 7) == 0x1000 && error_symbol::find_symbol_base(tbl, 99) == 0);
    assert(error_symbol::contains_address(tbl, 0x1023) && !error_symbol::contains_address(tbl, 0x1028));
    let pcs: u64[3] = [0x1002, 0x1015, 0x1027];
    var batch = [error_symbol::ResolvedSym { .. }; 3];
    assert(error_symbol::resolve_batch(tbl, pcs[..], batch[..]) == 2 && batch[0].sym_id == 7 && batch[1].sym_id == -1 && batch[2].sym_id == 9 && batch[2].offset == 7);
    error_symbol::clear_symbols(tbl);
    assert(tbl.count == 0 && !error_symbol::contains_address(tbl, 0x1002));
    print("E2E OK");
}
