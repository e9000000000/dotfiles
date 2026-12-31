---
name: low-poly-character-modeling
description: Build, simplify or review low-poly 3D characters and avatars in Blender. Use for 256FES, tight triangle budgets, faceted chibi or game characters, low-poly hair and joints, painted UV atlases, and lightweight VRM avatars. Use for an existing character when the goal is a lower-detail variant or an export budget check.
---

# Low-poly character modeling

Spend geometry where it changes the outline, the pose or the expression. Put detail that stays on the same surface into paint. Work from the requested design and viewing distance. The chibi proportions in the example are optional.

## Establish the target

- For **256FES**, keep the entire delivered character at **256 triangles or fewer**, including mirrored parts, accessories and alternate eye meshes. For other briefs use the stated budget and counting convention. If only a look is specified, use the project's comparable assets and report the measured total. Clarify a consequential ambiguity such as quads vs triangles before promising compliance.
- Identify the normal camera, closest shot, poses, transparency support and output format. For a static model, skip avatar setup. For an existing model, save an editable copy and record its current count and silhouette before reducing it.
- For a model request, create the actual model. For a review, give specific edits in order of visible benefit and estimated savings. Keep the requested scope.

## Construction loop

1. Place an aligned rough drawing or the supplied design behind the working view. Exclude guides from output. Mark the top, chin, shoulder line, hip, knees, soles and extreme hair or costume points. Decide which parts must move independently.
2. Block the **whole figure** with simple solids. Match widths head-on and depths in profile. Orbit in flat light. Use Grab with topology changes off, merge vertices and cut only where a missing corner changes the contour or bend. Keep a small overlay-free preview at intended size.
3. Build the face plane, crown, shoulders and limb hinges before small details. Follow [geometry.md](references/geometry.md) for the hair, alternating limb triangles, hidden caps and crossed earrings. For a concrete starting point, inspect [the view sheet](references/blockout.png) and the [242-triangle UV-mapped blockout](assets/blockout.obj). Recount after each major pass. A smooth subdivided preview can hide the shape of the exported triangles.
4. Test motion early where needed. Remove geometry from buried, rigid areas first. If a silhouette collapses in profile or a knee caves in, redirect the diagonal or restore the corner and save elsewhere. For a less restrictive budget, spend the extra triangles where the intended view exposes a flat hand, a pinched bend or a thin hair mass.
5. For UVs, painting, expressions, skinning, VRM or platform variants, read the relevant section of [finish.md](references/finish.md). Check an unlit color preview as well as solid shading. Mark the largest visible errors on a still, fix them and compare at the same camera and scale.

## Prove the result

Check front, both three-quarters, profile, back and below. Verify outward normals, intended open borders, hidden intersections, alpha edges and the worst requested pose. Compare the evaluated working mesh to a fresh import of the actual export. Exclude duplicate backups, reference planes and alternate versions from that export.

Run [budget.py](scripts/budget.py) with Python 3 from this folder, replacing the example path with the delivered file. Omit the limit for an open budget.

```sh
python3 scripts/budget.py assets/blockout.obj --limit 256
```

For OBJ the script estimates simple polygon triangulation. For glTF 2, GLB and VRM it reads declared triangle counts without opening buffers or URLs. The default counts every placement in the selected scene. Use `--scene INDEX` for another scene, `--scope stored` to count each mesh definition once, and `--json` for automation. Exit codes are 0 within limit, 1 over and 2 unreadable or unsupported. This checks counts only. See [geometry.md](references/geometry.md) for discrepancies.

Report the file paths, measured count and scope, remaining budget if known, views or pose tests actually checked, and any unresolved issues. If the export exceeds a hard cap, revise and count again before calling it compliant.

## Source

Adapted from ますく (Kazuki Sakamoto), CGWORLD vol. 310, June 20, 2024, on building a 256FES avatar in Blender. The example meshes, checker, construction helpers and counter are independent implementations.

`https://cgworld.jp/article/310-lowpolychara1.html`
