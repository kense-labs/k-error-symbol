import std;
import error_symbol from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var tbl = error_symbol::SymTable { .. };
    let _ = error_symbol::register_symbol(tbl, 100, 10, 1);
    let _ = error_symbol::register_symbol(tbl, 120, 4, 2);
    var k: i64 = 0;
    for pc_i in 98..126 {
        let pc = pc_i as u64;
        let in1 = pc_i >= 100 && pc_i < 110;
        let in2 = pc_i >= 120 && pc_i < 124;
        let want = in1 || in2;
        var res = error_symbol::ResolvedSym { .. };
        let rc = error_symbol::resolve_symbol(tbl, pc, res);
        var ok = true;
        if in1 {
            if rc != 0 || res.sym_id != 1 || res.offset != (pc_i - 100) as u64 { ok = false; }
        } else if in2 {
            if rc != 0 || res.sym_id != 2 || res.offset != (pc_i - 120) as u64 { ok = false; }
        } else {
            if rc == 0 || res.sym_id != -1 { ok = false; }
        }
        law(k, want, rc == 0, ok);
        k += 1;
    }
    let pcs: u64[3] = [105, 115, 122];
    var batch = [error_symbol::ResolvedSym { .. }; 3];
    let hits = error_symbol::resolve_batch(tbl, pcs[..], batch[..]);
    let base_ok = error_symbol::find_symbol_base(tbl, 2) == 120 && error_symbol::contains_address(tbl, 105) && !error_symbol::contains_address(tbl, 115);
    error_symbol::clear_symbols(tbl);
    law(k, true, hits == 2, base_ok && batch[0].sym_id == 1 && batch[1].sym_id == -1 && batch[2].sym_id == 2 && tbl.count == 0);
}
