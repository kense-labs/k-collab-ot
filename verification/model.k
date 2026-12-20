import std;
import collab_ot from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let pa: const i64[4] = [-1, 0, 5, 10];
    let sb: const i64[4] = [1, 2, 3, 4];
    for i in 0..4 {
        for j in 0..4 {
            let exp = pa[i] >= 0 && sb[j] != 2;
            let r = collab_ot::transform_edit(pa[i], 3, 2, 5, 4, sb[j]);
            let shifts = pa[i] > 5 || (pa[i] == 5 && 2 > sb[j]);
            let wn = if shifts { pa[i] + 4 } else { pa[i] };
            let post = if exp { r.rc == 0 && r.new_pos == wn } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
