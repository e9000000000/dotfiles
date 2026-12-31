# Shape, pose and mesh density

Choose the relevant section. The timecodes here are minutes and seconds from the beginning of each named file. The examples demonstrate alternatives. Use the brief and intended viewing distance to choose between them.

## Match the character in context

Open [comparison.jpg](comparison.jpg) from guide4.mp4. The speaker and guest discuss several workflows. The silhouette exercise supplements the crossed front and side profiles in guide1.

- **16:40–19:00** Check flat material colors against neighboring colors. The inset squares change in prominence with their surroundings. When an eye, lip or cuff disappears, compare it in wireframe, flat color and the final thumbnail. If only the colored version loses the shape, first check local value contrast, border thickness and overlap. Adjust the projected area if the design needs it.
- **20:00–23:00** Compare a simplified flat silhouette beside the key image. Keep the hair or costume around one copy so you can see how much of the shape actually shows. Use as few points as the brow, cheek and jaw turns require. Add a point when you can identify a missing turn. A correct chin and eye line can still leave the wrong cheek curve between them.
- **31:00–38:00** Cut openings on a mirrored plane. The Knife tool can place new segments through existing faces. Use midpoint snapping for an even cut where needed. Keep temporary cuts editable and move the corners until the opening reads. For a rough pose, allow provisional n-gons to show the silhouette. Resolve unnecessary connections, slivers, shading artifacts and unsupported holes before the final bind. Early loops can force unrelated surfaces to move together.
- **38:30–46:10** Use the design sheet to check proportions and hidden details. Keep an expressive key image beside the camera for the actual expression. Distinguish foreshortening from genuine asymmetry. When two drawings disagree, compare the modeled head at the corresponding angles. Preserve the defining gesture and silhouette unless the brief requires a strict turnaround match.
- **50:30–54:30 and 59:10–64:00** Switch between neutral and posed views early. Draw the desired contour over a clean preview on a temporary layer. Mark the widest cheek point, jaw break, eyelid angle or missing limb gap. Fix the biggest difference in the cage. A correction that ruins the opposite side may need a pose change or an expression shape key. Recheck without the drawing.

## Start a body without a library mesh

Open [planes.jpg](planes.jpg) from “I Studied Japan's 3D Modeling Philosophy for 30 Days”. The tutorial compares approaches. Treat the examples as techniques you can test on the current design.

1. **2:35–4:00 and 19:25–20:50** Use a copy of the bare head height as a ruler beside the figure. Derive the number of heads from the design, excluding heels, hair and ornaments where appropriate. Mark the rib cage, pelvis, elbows, knees and soles. Set the torso and pelvis as separate simple masses with clear front, side and underside planes. Place limb sections before fingers and surface detail. Inspect the pose and large costume or hair extensions at the same scale.
2. **8:40–11:15** A twisted quad has two possible diagonals. Compare their effect on the plane change, shadow and bent silhouette. Choose the diagonal deliberately where it affects the drawing. Keep continuous quad strips where they simplify editing, subdivision or deformation. A triangle can end a local cut on a stable plane. Test any pole near a bending joint under motion. Inspect the final triangulation when preparing real-time assets.
3. **13:15–15:30** When existing edges restrict a new contour, dissolve the interior edges of the patch while preserving its perimeter. On the temporary n-gon, cut the actual shoulder seam or crease with the Knife tool, slide the points to refine it, then divide the patch into faces that follow the turn. Inspect any nonplanar remainder in flat shading. Check the shoulder from beneath as well as straight on. Place the crease at the boundary between the arm and chest masses. Use a sparse turn around the armpit and test the arm lifted and lowered. Inspect long side contours as connected curves. Move a section together before editing individual points. A separate leg or arm can remain detached for fitting, then join where a continuous surface is needed.
4. **15:45–17:30** Fill the spans between front and profile with broad temporary faces. Cut in the cheek plane and the brow or eye outline as drawn shapes. On a simplified head, control cheek depth by placing an intermediate longitudinal edge between the face center and the side silhouette. Inspect a quarter turn before adding more rings. Keep small facial and hair accents independent until their projection works.
5. **20:20–21:00** Pose the crude body with the important hair and costume silhouettes included. A long hair mass can be a single rough panel here. Compare apparent neck length and leg length and volume in the intended pose. Adjust now, then resolve n-gons, rebuild bending regions and refine the outer hair panels. Deformation tests made on the blockout only establish the gesture.

## Decide whether to subdivide

Open [cage.jpg](cage.jpg) from “How 3D Anime Pros and Beginners Use Subdivision Differently”.

| What changes in the comparison | What to edit |
|---|---|
| A nose, knee, belt indentation or pointed lock rounds off when subdivision turns on | Check the unsmoothed control points first. If the delivered surface is subdivided, restore selected edges with a local crease or a nearby support loop. Check the width again at the actual render level. |
| A smooth-shaded surface has the right outline but patchy illumination | Check face orientation, sharp edges and shading normals. Use [shading.md](shading.md) if a cel boundary breaks up. |
| A curve shows visible corners on the outer edge even with smooth shading | Add segments along that arc. Keep straight spans sparse. At 15:46 a single local Knife cut rounds the nose. A normal edit cannot move the silhouette. |
| A mouth corner needs detail but the cheek is already smooth | Terminate or redirect extra edges locally, away from moving folds. Check for pinching in a smile and a closed mouth. The dense radial fan at 7:12 allows exaggerated mouth movement but can pinch under subdivision. Test it directly with both the pose and final surface settings. |
| The target is a real-time asset | Compare at play distance using the actual evaluated mesh and shading. Check the exported edge count, triangulation, deformation and normals if export is requested. |

Adding even one edge to a subdivision cage changes the averaging neighborhood and may move a previously correct contour. Recheck adjacent shapes after each support cut.

At **3:20–5:45** two similar outlines use different amounts of geometry. Smoothing also weakens narrow trim.

At **11:36–14:24** use the simplest leg cross sections that carry the taper and knee break. A fitted band can start from a copy of a selected strip. Offset along normals for clearance and flare selected rows outward. The demonstrated linked-copy and cage tools are optional. A separated duplicate needs its own fitting pass after body edits.

At **15:00–16:30** toggle the intended final subdivision to inspect the profile and return to the cage for corrections.
