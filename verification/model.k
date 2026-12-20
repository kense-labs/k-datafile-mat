import std;
import datafile_mat from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let vhis: const u8[2] = [1, 2];
    let ends: const u8[2] = [73, 88];
    let rows: const u8[4] = [0, 1, 3, 5];
    for vi in 0..2 {
        for ei in 0..2 {
            for ri in 0..4 {
                let b: const u8[14] = [77, 65, 84, 76, 65, 66, 0, vhis[vi], ends[ei], 77, rows[ri], 0, 2, 0];
                let exp = vhis[vi] == 1 && ends[ei] == 73 && rows[ri] > 0;
                let r = datafile_mat::load_array(b[..]);
                let post = if exp { r.rc == 0 && r.elements == (rows[ri] as i64) * 2 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
