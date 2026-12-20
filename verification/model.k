import std;
import transfer_ipfs from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let cids = [
        "bafybeigdyrzt5sfp7udm7",
        "QmYwAPJzv5CZsnA625s3Xf2nemtYgPpHdWEz79ojWnPbdG",
        "QmShort",
        "badcid",
    ];
    let payloads = ["", "data", "toolongdata"];
    for ci in 4 {
        for pi in 3 {
            for corrupt in 2 {
                let h = transfer_ipfs::digest_of(payloads[pi]) ^ (corrupt as u64);
                let r = transfer_ipfs::fetch_content(cids[ci], payloads[pi], h, 8);
                let exp = ci < 2 && payloads[pi].len <= 8 && corrupt == 0;
                let post = if exp {
                    r.rc == 0 && r.integrity_ok && r.verified_bytes == payloads[pi].len
                } else {
                    r.rc != 0 && !r.integrity_ok && r.verified_bytes == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
