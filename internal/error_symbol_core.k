namespace error_symbol_core;
import std;

inline fn ranges_overlap(a0: u64, a_len: u64, b0: u64, b_len: u64) -> bool {
    return a0 < b0 + b_len && b0 < a0 + a_len;
}
