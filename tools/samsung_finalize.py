#!/usr/bin/env python3
"""Convert an AOSP-header (v0) recovery.img into the legacy Samsung layout used by the SM-A260F stock images.

Stock layout (verified on A260FXXSEAUJ1): header field at offset 40 is dt_size (not header_version),
the DTBH dt.img follows the ramdisk (page aligned), then the 'SEANDROIDENFORCE' marker.
usage: samsung_finalize.py IN.img DT.img OUT.img
"""
import struct, sys

def pad(n, ps):
    return (n + ps - 1) // ps * ps

src, dtp, dst = sys.argv[1:4]
d = bytearray(open(src, "rb").read())
dt = open(dtp, "rb").read()
assert d[:8] == b"ANDROID!", "not an Android boot image"
ks, ka, rs, ra, ss, sa, tags, ps, hv, osv = struct.unpack("<10I", d[8:48])
assert hv == 0, "expected a v0 header, got header_version=%d" % hv
body_end = ps + pad(ks, ps) + pad(rs, ps) + pad(ss, ps)
body = bytes(d[:body_end])
# trim anything after the ramdisk/second (AOSP v0 has nothing there)
body = bytearray(body)
struct.pack_into("<I", body, 40, len(dt))          # dt_size
out = bytes(body) + dt + b"\x00" * (pad(len(dt), ps) - len(dt)) + b"SEANDROIDENFORCE"
open(dst, "wb").write(out)
print("wrote", dst, len(out), "bytes; kernel", ks, "ramdisk", rs, "dt", len(dt), "page", ps)
