namespace datafile_mat_core;

import std;

fn u16_end(b: const u8[:], off: i64, le: bool) -> i64 {
    let a = b[off] as i64;
    let c = b[off + 1] as i64;
    return if le { a + c * 256 } else { c + a * 256 };
}

fn has_mat_prefix(b: const u8[:]) -> bool {
    let p: const u8[:] = "MATLAB";
    if b.len < 6 { return false; }
    for i in 0..6 {
        if b[i] != p[i] { return false; }
    }
    return true;
}
