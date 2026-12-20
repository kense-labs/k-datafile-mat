import std;
import datafile_mat from "..";

fn main() {
    // "MATLAB" + ver 0x0100 LE [0,1] + "IM" [73,77] + rows=3 + cols=4
    let b: const u8[14] = [77, 65, 84, 76, 65, 66, 0, 1, 73, 77, 3, 0, 4, 0];
    let r = datafile_mat::load_array(b[..]);
    assert(r.ok && r.little_endian && r.rows == 3 && r.cols == 4 && r.elements == 12);

    let bad: const u8[14] = [77, 65, 84, 76, 65, 66, 0, 2, 73, 77, 3, 0, 4, 0];
    let rb = datafile_mat::load_array(bad[..]);
    assert(!rb.ok && rb.rc == 3);
    assert(datafile_mat::mat_diagnostic(rb.rc) == "invalid_mat_endian_or_version");

    let short_m: const u8[4] = [77, 65, 84, 76];
    let b1 = datafile_mat::load_array(short_m[..]);
    assert(!b1.ok && b1.rc == 1);
    let bad_p: const u8[14] = [88, 65, 84, 76, 65, 66, 0, 1, 73, 77, 3, 0, 4, 0];
    let b2 = datafile_mat::load_array(bad_p[..]);
    assert(!b2.ok && b2.rc == 2);
    let be_ok: const u8[14] = [77, 65, 84, 76, 65, 66, 1, 0, 77, 73, 0, 3, 0, 4];
    let rbe = datafile_mat::load_array(be_ok[..]);
    assert(rbe.ok && !rbe.little_endian && rbe.elements == 12);
    let bad_e: const u8[14] = [77, 65, 84, 76, 65, 66, 0, 1, 88, 88, 3, 0, 4, 0];
    let b3e = datafile_mat::load_array(bad_e[..]);
    assert(!b3e.ok && b3e.rc == 3);
    let bad_d: const u8[14] = [77, 65, 84, 76, 65, 66, 0, 1, 73, 77, 0, 0, 4, 0];
    let b4 = datafile_mat::load_array(bad_d[..]);
    assert(!b4.ok && b4.rc == 4);
    assert(datafile_mat::mat_diagnostic(0) == "ok");
    assert(datafile_mat::mat_diagnostic(1) == "truncated_mat_header");
    assert(datafile_mat::mat_diagnostic(2) == "invalid_mat_prefix");
    assert(datafile_mat::mat_diagnostic(4) == "invalid_matrix_dimensions");
    print("E2E OK");
}
