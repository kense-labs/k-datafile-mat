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
    print("E2E OK");
}
