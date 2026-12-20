import std;
import transfer_ipfs from "..";

fn main() {
    // 01: valid CIDv1 & CIDv0 verified content fetch
    let h = transfer_ipfs::digest_of("hello ipfs");
    let r1 = transfer_ipfs::fetch_content("bafybeigdyrzt5sfp7udm7hu76uh7y26nf3efuylqabf3oclgtqy55fbzdi", "hello ipfs", h, 1024);
    assert(r1.ok && r1.cid_version == 1 && r1.verified_bytes == 10 && r1.integrity_ok);
    let r0 = transfer_ipfs::fetch_content("QmYwAPJzv5CZsnA625s3Xf2nemtYgPpHdWEz79ojWnPbdG", "hello ipfs", h, 1024);
    assert(r0.ok && r0.cid_version == 0 && r0.integrity_ok);

    // 02: diagnostics for corrupt digest, bad CID, oversized payload
    let e1 = transfer_ipfs::fetch_content("bafybeigdyrzt5sfp7udm7hu76uh7y26nf3efuylqabf3oclgtqy55fbzdi", "tampered", h, 1024);
    assert(!e1.ok && !e1.integrity_ok && e1.rc == 3 && transfer_ipfs::ipfs_diagnostic(e1.rc) == "content_digest_mismatch");
    let e2 = transfer_ipfs::fetch_content("not-a-cid", "hello ipfs", h, 1024);
    assert(!e2.ok && e2.rc == 1 && transfer_ipfs::ipfs_diagnostic(e2.rc) == "invalid_ipfs_cid");
    let e3 = transfer_ipfs::fetch_content("bafybeigdyrzt5sfp7udm7hu76uh7y26nf3efuylqabf3oclgtqy55fbzdi", "hello ipfs", h, 5);
    assert(!e3.ok && e3.rc == 2 && transfer_ipfs::ipfs_diagnostic(e3.rc) == "payload_exceeds_block_limit");

    // 03: zero-byte verified content
    let h0 = transfer_ipfs::digest_of("");
    let rz = transfer_ipfs::fetch_content("bafybeigdyrzt5sfp7udm7hu76uh7y26nf3efuylqabf3oclgtqy55fbzdi", "", h0, 0);
    assert(rz.ok && rz.verified_bytes == 0 && rz.integrity_ok);
    // diagnostic coverage
    assert(transfer_ipfs::ipfs_diagnostic(0) == "ok");
    assert(transfer_ipfs::ipfs_diagnostic(1) == "invalid_ipfs_cid");
    assert(transfer_ipfs::ipfs_diagnostic(2) == "payload_exceeds_block_limit");
    assert(transfer_ipfs::ipfs_diagnostic(3) == "content_digest_mismatch");
    assert(transfer_ipfs::ipfs_diagnostic(99) == "unknown_ipfs_error");
    assert(transfer_ipfs::ipfs_diagnostic(-1) == "unknown_ipfs_error");
    // edge coverage
    let e4 = transfer_ipfs::fetch_content("QmYwAPJzv5CZsnA625s3Xf2nemtYgPpHdWEz79ojWnPbd0", "hello ipfs", h, 1024);
    assert(!e4.ok && e4.rc == 1);
    print("E2E OK");
}
