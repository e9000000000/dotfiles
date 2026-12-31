"""Small editable construction aids for Blender's Mesh.from_pydata, no dependencies.

All outputs are (vertices, edges, faces). Front looks along +Y, Z is up.
Guides are normalized projections, not measured 3D positions. The panel builder
is an implementation aid inferred from the visible edge flow.
"""
from math import isfinite


def portrait(height=1.0):
    """Return named wire guides. Keep separate and exclude from render and Line Art."""
    if not isfinite(height) or height <= 0:
        raise ValueError("Use a positive head height")
    result = {}

    def add(name, points, *, side=False, mirror=False, close=False):
        if mirror:
            points = points + [(-x, z) for x, z in reversed(points) if x != 0]
        verts = [(0.0, x * height, z * height) if side else
                 (x * height, 0.0, z * height) for x, z in points]
        edges = [(i, i + 1) for i in range(len(verts) - 1)]
        if close:
            edges.append((len(verts) - 1, 0))
        result[name] = verts, edges, []

    # guide1 00:23:30 and 00:26:30. Preserve the initial jaw and cranium cuts.
    front = [(313,76),(329,76),(370,87),(400,117),(414,165),(415,199),
             (384,295),(373,308),(321,339),(313,339)]
    add("Block_front", [((x-313)/263, (339-y)/263) for x,y in front],
        mirror=True, close=True)
    profile = [(347,85),(309,89),(294,97),(277,117),(270,135),(268,152),
               (272,159),(278,164),(279,173),(273,177),(258,180),(260,187),
               (266,197),(267,206),(264,212),(269,217),(266,228),(271,232),
               (276,240),(278,248),(281,252),(300,248),(318,242),(332,234),
               (341,220),(349,195),(368,204),(390,204),(419,193),(432,165),
               (434,135),(426,112),(403,98),(376,88)]
    add("Block_side", [((x-347)/167, (252-y)/167) for x,y in profile],
        side=True, close=True)

    # guide1 04:32:00. Average the two sides of the slightly turned face.
    # Pixel offsets from the midline, vertical pixels measured down from crown.
    strokes = {
        "Jaw": [(0,0),(13,1),(25,5),(37,13),(46,23),(53,34),(57,46),
                (59,61),(58,81),(54,95),(49,111),(40,129),(34,137),
                (25,143),(12,149),(0,154)],
        "Brow": [(11,70),(15,65),(20,63),(30,62),(40,64),(31,64),(22,65),(16,67)],
        "Upper_lid": [(13,93),(16,87),(22,82),(30,80),(38,81),(46,84),
                      (56,86),(49,89),(44,94),(45,89),(38,86),(31,84),
                      (24,85),(18,88)],
        "Lower_lid": [(13,97),(15,101),(20,103),(29,103),(37,102),(44,100)],
        "Iris": [(17,91),(19,86),(24,84),(30,85),(33,90),(33,95),
                 (30,99),(25,100),(20,99),(17,95)],
        "Ear": [(53,99),(58,96),(63,97),(66,101),(65,109),(61,115),
                (49,126),(45,130),(41,129)],
        "Ear_fold": [(54,104),(58,101),(62,103),(62,107),(57,111),
                     (55,118),(51,122),(47,122),(48,118),(51,116)],
        "Mouth": [(0,129),(3,131),(6,133)],
    }
    for name, points in strokes.items():
        path = [(x/154, 1-y/154) for x,y in points]
        if name in ("Jaw", "Mouth"):
            # Join the mouth at its peak. Join the jaw at crown and chin.
            if name == "Mouth":
                path = [(-x,z) for x,z in reversed(path[1:])] + path
            add(name, path, mirror=name == "Jaw", close=name == "Jaw")
        else:
            for tag, sign in (("plus",1),("minus",-1)):
                add(name+"_"+tag, [(sign*x,z) for x,z in path],
                    close=name in ("Brow","Upper_lid","Iris"))

    add("Nose_mark", [(0,1-107/154),(0,1-110/154)])
    # guide1 03:26:00. Intermediate profile for comparison only.
    side = [(104,47),(77,51),(64,58),(53,72),(47,94),(47,104),(52,117),
            (52,124),(49,127),(42,129),(43,134),(46,139),(47,143),
            (49,145),(48,147),(52,153),(53,161),(74,158),(92,152),
            (98,143),(104,132),(113,136),(130,136),(149,124),(155,105),
            (153,83),(146,65),(131,55),(118,49)]
    add("Refined_side", [((x-104)/114,(161-y)/114) for x,y in side],
        side=True, close=True)
    return result


def split_panel(rows, branches, *, flip=False):
    """Build an open hair panel with shared roots, separate tapered tips.

    rows: sequence of equally sized cross sections, root to last shared row.
    branches: (end_column, further_rows, tip_point) in increasing column order.
    A branch starts at the preceding end column (first starts at zero).
    Follow the same order across every row. Each tip is one vertex.
    """
    vertices, faces = [], []

    def vertex(point):
        point = tuple(point)
        if len(point) != 3 or not all(isfinite(x) for x in point):
            raise ValueError("Expected finite XYZ coordinates")
        vertices.append(point)
        return len(vertices)-1

    def extend(base, sections):
        for row in sections:
            if len(row) != len(base):
                raise ValueError("Maintain the column count within each strip")
            nxt = [vertex(p) for p in row]
            for a,b,c,d in zip(base,base[1:],nxt[1:],nxt):
                faces.append((a,b,c,d))
            base = nxt
        return base

    if len(rows) < 2 or len(rows[0]) < 2:
        raise ValueError("Use at least two rows and two columns")
    root = extend([vertex(p) for p in rows[0]], rows[1:])
    start = 0
    for end, sections, point in branches:
        if not isinstance(end, int) or not start < end < len(root):
            raise ValueError("Each branch must span at least one unused edge")
        base = extend(root[start:end+1], sections)
        tip = vertex(point)
        faces.extend((a,b,tip) for a,b in zip(base,base[1:]))
        start = end
    if start != len(root)-1:
        raise ValueError("Branches must cover the last shared row")
    if flip:
        faces = [f[::-1] for f in faces]
    return vertices, [], faces
