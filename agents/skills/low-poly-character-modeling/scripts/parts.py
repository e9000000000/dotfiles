"""Small, dependency-free mesh builders. Z is up and the front faces -Y.

shell() returns (vertices, edges, faces) for Blender Mesh.from_pydata.
cards() returns that triple and per-vertex UVs for a square atlas tile.
"""
from math import cos, isfinite, pi, sin, sqrt


def shell(rows, *, sides=3, bottom=False, top=False):
    """Loft horizontal sections ordered from low to high.

    Each row is (z, center_x, center_y, full_width, full_depth).
    A (0, 0) size on the first or last row makes a single tip.
    The first edge faces forward. Each additional full band costs 2*sides.
    """
    if type(sides) is not int or sides < 3:
        raise ValueError("Use at least three sides")
    rows = list(rows)
    if len(rows) < 2:
        raise ValueError("Use at least two sections")

    angles = [-pi / 2 + (2 * i - 1) * pi / sides for i in range(sides)]

    def normalized(fn):
        values = [fn(a) for a in angles]
        lo, hi = min(values), max(values)
        return [(v - lo) / (hi - lo) - 0.5 for v in values]

    profile = list(zip(normalized(cos), normalized(sin)))
    verts, rings, faces = [], [], []
    previous_z = -float("inf")
    for i, (z, x, y, w, d) in enumerate(rows):
        if not all(map(isfinite, (z, x, y, w, d))) or z <= previous_z:
            raise ValueError("Use finite coordinates and increasing heights")
        previous_z = z
        start = len(verts)
        if w == d == 0 and i in (0, len(rows) - 1):
            verts.append((x, y, z))
        elif w > 0 and d > 0:
            verts.extend((x + w * u, y + d * v, z) for u, v in profile)
        else:
            raise ValueError("Use positive dimensions or a single end tip")
        rings.append(list(range(start, len(verts))))

    for band, (lo, hi) in enumerate(zip(rings, rings[1:])):
        if len(lo) == len(hi) == 1:
            raise ValueError("Need a full section between tips")
        for i in range(sides):
            j = (i + 1) % sides
            if len(lo) == 1:
                faces.append((lo[0], hi[j], hi[i]))
            elif len(hi) == 1:
                faces.append((lo[i], lo[j], hi[0]))
            else:
                a, b, c, d = lo[i], lo[j], hi[j], hi[i]
                if (band + i) % 2:
                    faces.extend(((a, b, d), (b, c, d)))
                else:
                    faces.extend(((a, b, c), (a, c, d)))

    for ring, close in ((rings[0][::-1], bottom), (rings[-1], top)):
        if close:
            faces.extend((ring[0], ring[i], ring[i + 1]) for i in range(1, len(ring) - 1))
    return verts, [], faces


# Incenter of the isosceles triangle in the unit UV tile.
INRADIUS = (sqrt(5) - 1) / 4
CENTER = (0.5, INRADIUS)


def cards(radius, *, margin, crossed=False):
    """Fit a motif of given radius, with clear margin in the same model units.

    Center the motif at CENTER. Its UV radius is INRADIUS * radius / (radius + margin).
    The single card faces -Y. A second card, if requested, faces +X.
    No material or back faces are added.
    """
    if not all(isfinite(x) and x > 0 for x in (radius, margin)):
        raise ValueError("Use a positive radius and transparent margin")
    scale = (radius + margin) / INRADIUS
    uv = [(0.0, 0.0), (1.0, 0.0), (0.5, 1.0)]
    verts = [((u - CENTER[0]) * scale, 0.0, (v - CENTER[1]) * scale) for u, v in uv]
    faces = [(0, 1, 2)]
    if crossed:
        verts += [(0.0, x, z) for x, _, z in verts]
        faces.append((3, 4, 5))
        uv *= 2
    return (verts, [], faces), uv
