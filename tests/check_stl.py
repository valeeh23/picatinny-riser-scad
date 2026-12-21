#!/usr/bin/env python3
"""Geometry checks for riser STL files, using only the standard library.

Usage: check_stl.py FILE.stl SLOTS LIFT [CLEARANCE]

Verifies that the exported mesh matches the nominal dimensions implied by the
parameters (bounding box, positive volume, plausible volume range).
"""
import re
import struct
import sys

PITCH, RAIL_W_TOP, WALL, RAIL_H = 10.01, 21.2, 2.4, 3.865


def read_triangles(path):
    data = open(path, "rb").read()
    if data[:5].lower() == b"solid" and b"facet" in data[:400]:
        nums = re.findall(rb"vertex\s+(\S+)\s+(\S+)\s+(\S+)", data)
        pts = [tuple(float(v) for v in n) for n in nums]
        return [pts[i:i + 3] for i in range(0, len(pts), 3)]
    count = struct.unpack("<I", data[80:84])[0]
    tris = []
    for i in range(count):
        off = 84 + i * 50 + 12
        v = struct.unpack("<9f", data[off:off + 36])
        tris.append([v[0:3], v[3:6], v[6:9]])
    return tris


def signed_volume(tris):
    vol = 0.0
    for a, b, c in tris:
        vol += (a[0] * (b[1] * c[2] - b[2] * c[1])
                - a[1] * (b[0] * c[2] - b[2] * c[0])
                + a[2] * (b[0] * c[1] - b[1] * c[0])) / 6.0
    return vol


def main():
    path, slots, lift = sys.argv[1], int(sys.argv[2]), float(sys.argv[3])
    tris = read_triangles(path)
    assert tris, "no triangles in STL"
    xs = [p[0] for t in tris for p in t]
    ys = [p[1] for t in tris for p in t]
    zs = [p[2] for t in tris for p in t]
    dims = (max(xs) - min(xs), max(ys) - min(ys), max(zs) - min(zs))
    expected = (RAIL_W_TOP + 2 * WALL, slots * PITCH, lift + RAIL_H)
    for axis, got, want in zip("XYZ", dims, expected):
        assert abs(got - want) < 0.05, f"{axis} extent {got:.3f} != expected {want:.3f}"
    assert abs(min(zs)) < 0.01, "bottom face is not at z = 0"
    vol = signed_volume(tris)
    assert vol > 0, "mesh has inverted normals / negative volume"
    box = expected[0] * expected[1] * expected[2]
    assert 0.35 * box < vol < 0.95 * box, f"volume {vol:.0f} outside plausible range"
    print(f"OK {path}: {dims[0]:.2f} x {dims[1]:.2f} x {dims[2]:.2f} mm, "
          f"{len(tris)} triangles, {vol / 1000:.2f} cm^3")


if __name__ == "__main__":
    main()
