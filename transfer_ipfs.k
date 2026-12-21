namespace transfer_ipfs;
import std;
import .internal.transfer_ipfs_core;

struct FetchResult {
    ok:             bool = false,
    rc:             i64  = 0,
    cid_version:    i64  = -1,
    verified_bytes: i64  = 0,
    integrity_ok:   bool = false,
}

inline fn ipfs_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_ipfs_cid"; }
    if rc == 2 { return "payload_exceeds_block_limit"; }
    if rc == 3 { return "content_digest_mismatch"; }
    return "unknown_ipfs_error";
}

inline fn digest_of(payload: const u8[:]) -> u64 {
    return transfer_ipfs_core::content_hash(payload);
}

inline fn fetch_content(
    cid:           const u8[:],
    payload:       const u8[:],
    expected_hash: u64,
    max_bytes:     i64,
) -> FetchResult {
    let ver = transfer_ipfs_core::detect_cid_version(cid);
    if ver < 0 {
        return FetchResult { ok: false, rc: 1, cid_version: -1, .. };
    }
    if max_bytes < 0 || payload.len > max_bytes {
        return FetchResult { ok: false, rc: 2, cid_version: ver, .. };
    }
    let actual_hash = transfer_ipfs_core::content_hash(payload);
    if actual_hash != expected_hash {
        return FetchResult { ok: false, rc: 3, cid_version: ver, verified_bytes: 0, integrity_ok: false };
    }
    return FetchResult { ok: true, rc: 0, cid_version: ver, verified_bytes: payload.len, integrity_ok: true };
}
