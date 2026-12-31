# Paint, deformation and delivery

## Make a small atlas readable

1. Lock the diagonals on a copy before unwrapping if the exporter can change them. On a triangle mesh, pick the seam path manually. Put it behind the neck, at the rear of a leg or on an inside fold. Keep the two eyes on one island when painted together. Check the center of the face for a skewed diagonal.
2. Apply [gravity-checker.png](../assets/gravity-checker.png) temporarily. On upright surfaces arrows should point down and the dot should be on the viewer's left of each arrow. Orient bent limbs root to tip and choose a consistent local direction for horizontal surfaces. Repeat the tile for a closer check, then restore the intended mapping. The [example sheet](blockout.png) shows two repeats across the UV tile on the face.
3. Compare square shape and size across seams and inspect UV Stretch in Area mode. Straighten distorted marks. Give the face and identity marks enough pixels to survive at the final distance. Deliberate extra face density is useful. Stack mirrored islands only for truly identical paint, accounting for lettering, asymmetrical trim and expression swaps.
4. Pack with a gutter appropriate to the final resolution and mip levels. Extend edge colors into the padding. Check for accidental overlaps, bleed and off-tile islands. The [example OBJ](../assets/blockout.obj) has independent left and right islands. Its face sits at the lower right of the UV tile.
5. In 3D paint, mark eye corners, mouth, fringe roots, cuff boundaries and the hem on the actual model. Save this underdrawing. Finish in layers for base colors, big shadow shapes, trim, hair clumps, highlights and face details. Use a single editable master. The article works from a layered PSD saved in an external editor and reloaded into Blender. A flattened working copy also works. Avoid overwriting a newer paint file with a stale viewport copy.
6. Replace the checker. Paint recesses, narrow hems and small fasteners where their outline stays inside the larger form. Keep shading consistent with the final lighting model. Check neutral light, intended light and an unlit thumbnail for double shadows or a noisy face. Inspect at a distance for disappearing brows, thin trims and alpha fringes.

## Fit a lightweight rig when needed

Fit the skeleton to actual bend rows and shoulder insertions. For a Humanoid target, a compatible existing skeleton or an available VRM add-on can provide the starting rig. Preserve the receiver's required mapping, including hand roots and feet. A mitten can omit individual finger chains and a simple boot can omit optional toes. Separate body, hair, skirt and accessory bones into collections for inspection.

**Build a short check motion before painting weights.** Start and end in rest pose. Include a head turn and tilt, arm lift, folded elbow, wrist twist, hip flexion, deep knee bend and planted foot. Include the maximum intended swing of a tail or skirt. Scrub that same motion after each change. For a static model, use only the requested pose checks.

- Give rigid head pieces coherent head weights. Keep the ponytail root attached when its tip swings. Anchor the inserted end of a sleeve to the shoulder region and the far end to the forearm. Watch the armpit from behind.
- Use weight contours to find isolated influences. Mirror by position where the geometry matches. Inspect the opposite side and asymmetric pieces separately. Remove weak unintended influences, enforce the destination limit, normalize and check for unweighted vertices. The article uses a maximum of four influences per vertex.
- When the limb collapses, inspect where the hinge crosses the joint, then its diagonal and the blend on the middle row. When a junction opens, compare weights on both sides and inspect the overlap before spending more faces. Check feet against the floor and skirt against thighs.

## Expressions

Choose a texture swap for a flat drawing if supported, shape keys for changing silhouettes, or separate eye and lash pieces for a graphic blink. For squeezed-shut eyes, move the open eye behind the face and bring the eyelid strokes forward. Check a three-quarter view and the midpoint of the switch for detached strokes or double pupils. For a discrete swap, use the receiver's binary setting, called **Is Binary** in the illustrated workflow. Keep smooth channels for graded motion. Count any extra geometry even while hidden.

For a VRM brief, match the requested version and receiver. The 1.0 examples shown in the article are a useful test set.

| Group | Illustrated presets |
| --- | --- |
| Emotion | happy, angry, sad, relaxed, surprised, neutral |
| Speech | aa, ih, ou, ee, oh |
| Blink | blink, blinkLeft, blinkRight |
| Gaze | lookUp, lookDown, lookLeft, lookRight |

Test neutral recovery, blink combined with emotion, and a vowel during gaze. Check that the actual viewer supports the chosen switch mechanism.

## Review and handoff

Step away from the working view. Mark problems on a clean still, looking first at the contour of the hair, shoulder gaps, uneven sleeve ends, waist separation, hem and shoe contact. Compare the revised still at the original scale. For a requested thumbnail, pose a copy and render with transparent film.

For a requested VRM export, check the mapper, rest pose and exporter validation. In the intended local viewer or project, check orientation, scale, retargeting, toon shading, backfaces, cutouts, expressions and textures. For secondary motion check spring roots and collider clearances at rest and in turns. The article uses Blender's VRM add-on, then UniVRM in Unity. Use the existing target workflow. Keep VRChat conversion, uploads and deployment separate from making a model.

For platform variants, preserve the same eye spacing, silhouette landmarks, pose and color divisions. Add geometry first at the bends or contours that fail at the closer camera. The article compares versions at 250, 6,500 and 200,000 triangles to illustrate different uses. Derive each budget from the actual product. For runtime LODs, also compare adjacent levels in the same pose at the switch distance.
