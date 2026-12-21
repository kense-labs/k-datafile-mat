namespace datafile_mat;

import std;
import .internal.datafile_mat_core;

struct MatArray {
    ok:            bool = false,
    rc:            i64  = 0,
    little_endian: bool = true,
    rows:          i64  = 0,
    cols:          i64  = 0,
    elements:      i64  = 0,
}

inline fn mat_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "truncated_mat_header"; }
    if rc == 2 { return "invalid_mat_prefix"; }
    if rc == 3 { return "invalid_mat_endian_or_version"; }
    return "invalid_matrix_dimensions";
}

inline fn load_array(buf: const u8[:]) -> MatArray {
    // Compact MAT v5 header: [0..6]="MATLAB", [6..8]=ver(0x0100), [8..10]="IM"(LE) or "MI"(BE), [10..12]=rows, [12..14]=cols
    if buf.len < 14 {
        return MatArray { ok: false, rc: 1, .. };
    }
    if !datafile_mat_core::has_mat_prefix(buf) {
        return MatArray { ok: false, rc: 2, .. };
    }
    var le = true;
    if buf[8] == 73 && buf[9] == 77 { le = true; }
    else if buf[8] == 77 && buf[9] == 73 { le = false; }
    else { return MatArray { ok: false, rc: 3, .. }; }
    let ver = datafile_mat_core::u16_end(buf, 6, le);
    if ver != 256 {
        return MatArray { ok: false, rc: 3, .. };
    }
    let rows = datafile_mat_core::u16_end(buf, 10, le);
    let cols = datafile_mat_core::u16_end(buf, 12, le);
    if rows <= 0 || cols <= 0 {
        return MatArray { ok: false, rc: 4, .. };
    }
    return MatArray { ok: true, rc: 0, little_endian: le, rows: rows, cols: cols, elements: rows * cols };
}
