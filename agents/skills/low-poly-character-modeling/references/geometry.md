# Building at a triangle limit

## Inspect a working example

Open [the view sheet](blockout.png) and optionally import [blockout.obj](../assets/blockout.obj) into a working copy. This original A-pose study has 13 named pieces, one UV tile and no paint, materials, rig or animation. The OBJ is Y-up with the face toward +Z. In Blender's usual Z-up workspace, face it toward −Y. Scale it for the project and replace the proportions, clothing and hair to match the brief. The sheet uses diagnostic gray values to distinguish pieces.

| Pieces in the OBJ | Triangles | Useful edit |
| --- | ---: | --- |
| Face, Hair, Ponytail | 24 + 68 + 20 | Keep the eye area broad. Drop or reshape the tail independently. |
| Neck, Tunic | 6 + 32 | Widen the shoulders or hem before adding folds. |
| Two sleeves and mittens | 2 × (13 + 9) | Match the hinge to the elbow, then flare the cuff. |
| Two legs and boots | 2 × (12 + 12) | Keep the knee and the flat supporting sole. |
| **Total** | **242** | **14 left under 256.** |

The [optional earrings and bow](../assets/accessories.obj) add five triangles, for 247. Duplicating those five faces for reverse sides would give 252. Choose the most useful detail for the actual design.

## Build the outline before the surface

- **Head.** Start with a broad brow, beveled temples, a cheek break and a short taper to the chin. Preserve a connected panel across the eyes. Orbit to check that the forehead, nose area and jaw have distinct depths. Place a temporary eye mark to check the far eye at a quarter turn.
- **Hair.** Start from a coarse ball. Cut away the face opening and underside, shape the crown and pull the rim into a few unequal bangs and side points. Keep the rigid fringe and back connected. Merge pairs of corners on the back one at a time, checking the shadow and outline from above and behind. Spend corners where the face opens up. Paint strands, color bands and highlights across the large planes.
- **Moving lock.** Start another coarse solid at the tie. Pinch its root, push the widest section away from the head, then sweep to a tapered tip. The gap between the lock and skull matters as much as the lock's contour. Test head turns and the intended swing before trimming its root.
- **Torso and limbs.** Place shoulder and hip widths and aim simple bars through elbows, wrists, knees and ankles. Fuse a rigid garment and covered body into a common silhouette where appropriate. Make a separate shell for cloth that lifts or moves independently. Use a mitten or a wedge for small hands and feet. Keep a flat sole and a distinct toe in side view.

## Cut without losing motion

For a very tight budget, try triangular cross-sections at root, joint and end. Join the rows with alternating triangle diagonals. Keep outward winding consistent. Define the inner crease and the outer point of the bend. Test a half bend and the deepest required bend, then inspect the reverse side for a gap or an inverted triangle. Change the diagonal or move the hinge toward the pivot before adding another row. Use more sides where rotation visibly flattens the limb.

Each band between equal rings of `n` corners costs `2n` triangles. A point costs `n` to connect to one ring. A flat cap costs `n − 2`. A three-row, four-sided limb with both ends capped costs 20. With three sides and only the visible end capped, it costs 13. These are construction examples, distinct from the article's illustrated mesh.

Insert the sleeve into the torso, the leg into the hem and the neck into the head. Extend the overlap far enough that the entire border stays buried. Inspect from below, including in an arms-up pose, stride and head tilt. Use Face Orientation to find exposed backfaces. Check where surfaces coincide and flicker. Delete only caps that stay hidden. Restore a cap, deepen the insertion or join the surfaces if the border opens. For a required watertight mesh, weld and close the intended volume instead. The example uses open intersections and is checked in its rest pose.

## Reduce an existing design

Measure by part. On a working copy, remove covered body faces and redundant inner shells where the costume stays on. Compare the savings from merging a rigid hair section with thinning both legs. Preserve the points that carry the character's gesture, the spaces around the jaw and elbows, and the corners that define the expression. Check UV seams, weights and shape keys after any change in vertex order. If a different topology is needed, rebuild the affected patch and transfer or recreate its deformation data before discarding the original.

When the goal is a faceted look at a larger budget, simplify the major planes first. Inspect the result with flat and smooth normals. Keep sharp edges at intentional plane changes and smooth a broad face panel if a diagonal cuts through the eye shading. At the closest camera, upgrade a mitten to a thumb and finger mass, give a turning wrist more sides, or replace a visible edge-on card with volume. Choose the correction that changes the picture most.

## Make details with transparent triangles

Compare [the raw triangles, opacity mask result and side view](cutouts.png). The large light shapes in the first panel are the unmasked faces. The other views simulate two-sided cutout.

For a bow facing the camera, map its outline and transparent negative space onto one triangle. For a bead, cross two upright triangles at a right angle and map the same opaque disk to each. Place the motif fully inside each triangle with a clear border. Paint the edge color into transparent pixels to prevent a dark fringe. Check the target shader's cutout, two-sided display, mipmaps, shadows and edge-on views. Two crossed disks still flatten at some angles. Use solid facets for a prominent close-up bead or when alpha is unavailable.

To try this on the example, import both OBJs with the same axis, scale and origin settings. Keep [accessories.mtl](../assets/accessories.mtl) and [accessory-opacity.png](../assets/accessory-opacity.png) beside the accessory OBJ. If the importer ignores `map_d`, use the grayscale image as non-color data and feed its **color value** to opacity on the accessories only. White is opaque. Enable two-sided cutout. The four earring triangles share one disk island on purpose. The bow has its own island. Both occupy gaps in the base layout. Repack if you change that layout.

### Optional procedural parts

[parts.py](../scripts/parts.py) uses standard Python. Run the snippet from the skill folder or supply the absolute path to the helper. The rows use local Z, center X/Y, full width and full depth in the same units. The example uses a triangular knee and an exposed lower cap. The helper uses Blender axes. To write vertices alongside the supplied OBJ, convert `(x, y, z)` to `(x, z, -y)` once and preserve face winding.

```python
import runpy
parts = runpy.run_path("scripts/parts.py")
leg = parts["shell"]([
    (0.09, 0.171, 0.000, 0.193, 0.162),
    (0.32, 0.147, -0.008, 0.125, 0.110),
    (0.605, 0.136, 0.010, 0.155, 0.137),
], bottom=True)
assert len(leg[2]) == 13
bead, uv = parts["cards"](radius=1, margin=0.1, crossed=True)
assert len(bead[2]) == 2
```

Pass a returned triple to `mesh.from_pydata(*leg)` or `mesh.from_pydata(*bead)` on an empty Blender mesh. For a pointed lock, use zero width and depth at one end. The shell still needs seams and UVs. For the cards, assign `uv[loop.vertex_index]` to the UV layer at each loop. In the square tile use the helper's `CENTER` as the disk center and `INRADIUS * radius / (radius + margin)` as its UV radius. Rescale into an atlas region, compensating for non-square pixels or tiles. A disk at the center of the square would be clipped.

## Reconcile a count

Count triangles after modifiers, mirroring and triangulation with the intended export settings. A quad costs two. Splitting UVs can raise the vertex count without raising the triangle count. A shape key reuses topology. A separate hidden eye mesh still occupies geometry. A two-sided shader alone adds no faces to the file.

[budget.py](../scripts/budget.py) counts OBJ face records as `n − 2` and attributes each to the latest object or group. In glTF it counts triangle lists, strips and fans, including degenerate submissions. It ignores point and line primitives. The selected scene defaults to the declared scene or the first. Reused meshes and `EXT_mesh_gpu_instancing` placements multiply the placed total. Stored counts include unused mesh definitions. Check for duplicate exports and multiple LODs if totals differ. Isolate a single variant when that is the required scope. Re-import to verify actual geometry, textures and deformation. The helper does not validate buffers, visibility, rigs or platform acceptance.
