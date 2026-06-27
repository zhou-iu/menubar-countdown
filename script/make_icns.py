#!/usr/bin/env python3
import struct
import sys
from pathlib import Path


def block(kind: str, path: Path) -> bytes:
    payload = path.read_bytes()
    return kind.encode("ascii") + struct.pack(">I", len(payload) + 8) + payload


iconset = Path(sys.argv[1])
output = Path(sys.argv[2])
entries = [
    ("icp4", "icon_16x16.png"),
    ("icp5", "icon_32x32.png"),
    ("icp6", "icon_32x32@2x.png"),
    ("ic07", "icon_128x128.png"),
    ("ic08", "icon_256x256.png"),
    ("ic09", "icon_512x512.png"),
    ("ic10", "icon_512x512@2x.png"),
]
body = b"".join(block(kind, iconset / filename) for kind, filename in entries)
output.write_bytes(b"icns" + struct.pack(">I", len(body) + 8) + body)
