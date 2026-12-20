import std;
import collab_ot from "..";

fn main() {
    // Same position 5: site 1 wins left, site 2 shifts right by len(site1)=3
    let a_prime = collab_ot::transform_edit(5, 3, 1, 5, 4, 2);
    let b_prime = collab_ot::transform_edit(5, 4, 2, 5, 3, 1);
    assert(a_prime.ok && a_prime.new_pos == 5);
    assert(b_prime.ok && b_prime.new_pos == 8);

    let bad = collab_ot::transform_edit(5, 3, 1, 5, 4, 1);
    assert(!bad.ok && bad.rc == 2);
    assert(collab_ot::ot_diagnostic(bad.rc) == "duplicate_site_ids_in_ot");

    let b1 = collab_ot::transform_edit(-1, 3, 1, 5, 4, 2);
    assert(!b1.ok && b1.rc == 1);
    assert(collab_ot::ot_diagnostic(0) == "ok");
    assert(collab_ot::ot_diagnostic(1) == "invalid_edit_position_or_length");
    print("E2E OK");
}
