#!/usr/bin/env python3
"""Read triangle counts from OBJ, glTF 2, GLB or VRM. Does not load buffers or URLs."""
import argparse
from collections import Counter
import json
from pathlib import Path
import struct
import sys


def integer(n, label, minimum=0):
    if type(n) is not int or n < minimum:
        raise ValueError(f"Invalid {label}")
    return n


def entry(seq, index, label):
    index = integer(index, label)
    if index >= len(seq):
        raise ValueError(f"Missing {label} {index}")
    return seq[index]


def read_gltf(path):
    if path.suffix.lower() == ".gltf":
        return json.loads(path.read_text(encoding="utf-8-sig"))
    with path.open("rb") as stream:
        magic, version, size, length, kind = struct.unpack("<4sIII4s", stream.read(20))
        if (magic, version, kind) != (b"glTF", 2, b"JSON"):
            raise ValueError("Expected a GLB 2 container with a JSON first chunk")
        if size != path.stat().st_size or length % 4 or length + 20 > size:
            raise ValueError("Bad GLB length or alignment")
        return json.loads(stream.read(length))


def gltf_counts(doc, scene=None):
    """Report each mesh once in storage and once per reachable instance in the scene."""
    if doc.get("asset", {}).get("version") != "2.0":
        raise ValueError("Expected glTF 2.0")
    meshes, nodes = doc.get("meshes", []), doc.get("nodes", [])
    scenes = doc.get("scenes", [])
    if not meshes:
        raise ValueError("Expected at least one mesh")
    if scene is None:
        scene = doc.get("scene", 0 if scenes else None)
    roots = [] if scene is None else entry(scenes, scene, "scene").get("nodes", [])

    def count(idx, expected=None):
        a = entry(doc["accessors"], idx, "accessor")
        if expected and a["type"] != expected:
            raise ValueError(f"Expected {expected} for accessor {idx}")
        return integer(a["count"], "accessor count", 1)

    usage = Counter()
    seen = set()
    stack = list(roots)
    while stack:
        idx = stack.pop()
        node = entry(nodes, idx, "node")
        if idx in seen:
            raise ValueError("Cycle or multiply parented node in scene")
        seen.add(idx)
        stack.extend(node.get("children", []))
        if "mesh" not in node:
            continue
        mi = node["mesh"]
        entry(meshes, mi, "mesh")
        copies = 1
        inst = node.get("extensions", {}).get("EXT_mesh_gpu_instancing")
        if inst is not None:
            counts = {count(i) for i in inst["attributes"].values()}
            if len(counts) != 1:
                raise ValueError("Inconsistent instancing attributes")
            copies = counts.pop()
        usage[mi] += copies

    rows = []
    for mi, mesh in enumerate(meshes):
        tris = skipped = 0
        if not mesh.get("primitives"):
            raise ValueError(f"No primitives in mesh {mi}")
        for prim in mesh["primitives"]:
            mode = integer(prim.get("mode", 4), "primitive mode")
            if mode < 4:
                skipped += 1
                continue
            positions = count(prim["attributes"]["POSITION"], "VEC3")
            n = count(prim["indices"], "SCALAR") if "indices" in prim else positions
            if mode == 4 and n % 3 == 0:
                tris += n // 3
            elif mode in (5, 6) and n >= 3:
                tris += n - 2
            else:
                raise ValueError(f"Invalid triangle primitive in mesh {mi}")
        rows.append(dict(part=mesh.get("name") or f"mesh_{mi}", mesh=mi, triangles=tris,
                         instances=usage[mi], other_primitives=skipped))
    return summarize(rows, scene)


def obj_counts(path):
    """Estimate triangulation for simple polygons. Count each face exactly once."""
    parts = Counter()
    current = "default"
    vertices = 0
    pending = ""
    with path.open(encoding="utf-8-sig") as src:
        for line in src:
            line = pending + line.partition("#")[0].strip()
            if line.endswith("\\"):
                pending = line[:-1] + " "
                continue
            pending = ""
            fields = line.split()
            if not fields:
                continue
            op, *args = fields
            if op in ("o", "g"):
                current = " ".join(args) or "default"
            elif op == "v":
                vertices += 1
            elif op == "f":
                if len(args) < 3:
                    raise ValueError("Short OBJ face")
                for point in args:
                    i = int(point.split("/")[0])
                    if not i or abs(i) > vertices:
                        raise ValueError("Invalid OBJ vertex reference")
                parts[current] += len(args) - 2
    if pending:
        raise ValueError("Unfinished OBJ line")
    return summarize([dict(part=name, triangles=n, instances=1, other_primitives=0)
                      for name, n in parts.items()], None)


def summarize(rows, scene):
    stored = sum(row["triangles"] for row in rows)
    drawn = sum(row["triangles"] * row["instances"] for row in rows)
    if not stored:
        raise ValueError("No character triangles found")
    return dict(scene=scene, stored=stored, placed=drawn, parts=rows)


def audit(path, scene=None):
    path = Path(path)
    ext = path.suffix.lower()
    if ext == ".obj":
        if scene is not None:
            raise ValueError("OBJ has no glTF scenes")
        return obj_counts(path)
    if ext in (".gltf", ".glb", ".vrm"):
        return gltf_counts(read_gltf(path), scene)
    raise ValueError("Use a .gltf, .glb, .vrm or .obj export")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("path", type=Path)
    parser.add_argument("--limit", type=int, help="Maximum triangles, inclusive")
    parser.add_argument("--scene", type=int, help="Scene index (default scene, else first)")
    parser.add_argument("--scope", choices=("placed", "stored"), default="placed",
                        help="Scene instances or all mesh definitions once each")
    parser.add_argument("--json", action="store_true")
    args = parser.parse_args()
    try:
        if args.limit is not None:
            integer(args.limit, "triangle limit", 1)
        result = audit(args.path, args.scene)
        total = result[args.scope]
        if not total:
            raise ValueError("No placed triangles. Check --scene or use --scope stored")
    except (ValueError, KeyError, OSError, TypeError, AttributeError, struct.error) as exc:
        print(f"Cannot count triangles: {exc}", file=sys.stderr)
        return 2
    delta = None if args.limit is None else args.limit - total
    result.update(scope=args.scope, total=total, limit=args.limit, remaining=delta)
    if args.json:
        print(json.dumps(result, indent=2))
    else:
        for row in result["parts"]:
            copies, tris = row["instances"], row["triangles"]
            if args.scope == "stored":
                print(f"{tris:6}  {row['part']}")
            else:
                print(f"{copies * tris:6}  {copies} x {tris}  {row['part']}")
        if any(r["other_primitives"] for r in result["parts"]):
            print("Point and line primitives excluded.")
        if result["scene"] is not None:
            print(f"Scene {result['scene']} placed {result['placed']} | stored {result['stored']}")
        print(f"Triangles ({args.scope}) {total}")
        if delta is not None:
            print(f"Over by {-delta}" if delta < 0 else f"Remaining {delta}")
    return int(delta is not None and delta < 0)


if __name__ == "__main__":
    sys.exit(main())
