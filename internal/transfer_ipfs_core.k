namespace transfer_ipfs_core;
import std;

inline fn is_b58(c: u8) -> bool {
    if c >= 49 && c <= 57 { return true; } // 1-9
    if c >= 65 && c <= 90 && c != 73 && c != 79 { return true; } // A-Z except I,O
    if c >= 97 && c <= 122 && c != 108 { return true; } // a-z except l
    return false;
}

inline fn is_b32(c: u8) -> bool {
    return (c >= 97 && c <= 122) || (c >= 50 && c <= 55); // a-z, 2-7
}

// Returns CID version: 0 for CIDv0 ("Qm" + 44 b58), 1 for CIDv1 ("bafy" + >=12 b32), -1 invalid
inline fn detect_cid_version(cid: const u8[:]) -> i64 {
    if cid.len == 46 && cid[0] == 81 && cid[1] == 109 {
        for i in cid.len { if !is_b58(cid[i]) { return -1; } }
        return 0;
    }
    if cid.len >= 16 && cid.len <= 64 && cid[..4] == "bafy" {
        for i in cid.len { if !is_b32(cid[i]) { return -1; } }
        return 1;
    }
    return -1;
}

inline fn content_hash(data: const u8[:]) -> u64 {
    var h: u64 = 1469598103934665603;
    for i in data.len { h = (h ^ (data[i] as u64)) * 1099511628211; }
    return h;
}
