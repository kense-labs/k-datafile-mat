namespace datafile_mat_core;

import std;

inline fn u16_end(b: const u8[:], off: i64, le: bool) -> i64 {
    let i1 = off + 1;
    let a: i64 = if off >= 0 && off < b.len { b[off] } else { 0 };
    let c: i64 = if i1 >= 0 && i1 < b.len { b[i1] } else { 0 };
    return if le { a | (c << 8) } else { c | (a << 8) };
}

inline fn has_mat_prefix(b: const u8[:]) -> bool {
    let p: const u8[:] = "MATLAB";
    if b.len < 6 { return false; }
    let lim = if p.len < 6 { p.len } else { 6 };
    for i in 0..lim {
        if b[i] != p[i] { return false; }
    }
    return true;
}
