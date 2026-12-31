---
name: anime-character-modeling
description: Model or refine 3D anime characters in Blender in the user's recorded modeling style. Use for anime heads, graphic eyes, polygon hair, posed figures, fitted costumes, anime topology, face shading, Rigify posing and matching the user's cel-shaded modeling streams. Also use to critique a model against that look.
---

# Anime character modeling

Build the character as an editable mesh and judge it as a drawing. The strongest recurring habit is to keep a small, clean camera preview visible while making large changes in another view. Change a plane, check the resulting line, orbit to see what the change cost, then return to the same camera.

## Choose a starting point

Use the new design for identity, age, silhouette, expression, pose and colors. Use the recordings for construction and visual decisions. The pink portrait and the green ponytail figure are different designs. Do not copy their costume, palette, pointed ears, pupil motif or parting by default.

Read only the relevant notes and **open their image sheets** with the image viewer. Captions are elapsed times in the source MP4, read across each row. The five newer sheets use minutes and seconds. The sheets contain Blender crops from the supplied recordings and work without the videos. The notes pair demonstrated techniques with suggested checks for applying them to a new character.

- For a new character, silhouette correction, topology or subdivision decision, use [form.md](references/form.md). It covers guide4 and the two modeling tutorials. Open the sheet for the specific issue.
- For a head from scratch or a face correction, use [portrait.md](references/portrait.md) with [head.jpg](references/head.jpg) and [features.jpg](references/features.jpg) from guide1.
- For a full figure, pose or clothing, use [figure.md](references/figure.md) with [pose.jpg](references/pose.jpg) and [costume.jpg](references/costume.jpg) from guide2. This session starts with a base mesh.
- For hair, use [hair.md](references/hair.md) with [masses.jpg](references/masses.jpg) and [locks.jpg](references/locks.jpg) from guide3. Compare against [turn.jpg](references/turn.jpg) for the final look in motion.
- For noisy shadows, stylized face lighting, normal transfer or a shot correction, use [shading.md](references/shading.md) and [shadows.jpg](references/shadows.jpg).
- For a deforming character, Rigify controls or weight problems, use [rigging.md](references/rigging.md) and [deform.jpg](references/deform.jpg).
- For scripted work, [construction.py](scripts/construction.py) provides optional measured wire guides and a split hair panel builder. The functions return plain mesh data. Their implementation is an adaptation of visible shapes, not recovered scene data.

## Working loop

1. Set a stable portrait or full-body camera and put the design beside its preview. Use an orbiting solid or wire view for depth, orthographic views for cuts. In background work, save equivalent paired views at each major change. Check the camera with the intended flat colors early. Judge feature size in context. A low-contrast detail can disappear even when its wire outline matches. Colored edit-mode regions, blue annotations and red reverse faces in the sheets are construction aids.
2. Block the biggest visible shape with a few decisive corners. Use tracing for specific measurements. Check the expression and perspective against the intended shot. Check width from the front and projection from the side. Give it depth at quarter turns. Mirror paired structures while editable, then break symmetry where the design or gesture asks for it. Keep the head, eye pieces, hair groups and garment shells independently adjustable. Inspect the base cage with subdivision off. Compare the evaluated result if the final medium uses subdivision.
3. Judge a thumbnail with overlays off. Prioritize the outer contour, the openings around face and limbs, then the dark upper eyelids, hair overlaps and garment seams. If a form needs a constant explanation in wireframe to read, change the shape. Add cuts only to carry a bend, separation, expression or clean shadow boundary.
4. Keep an editable rest version. Try a rough pose while proportions are still cheap to change. Draw the desired contour over the camera preview, then make the correction in 3D and recheck other views. Save before densifying, binding or applying modifiers. If animation matters, verify the deformed result as well as rest geometry. For a requested model deliver the actual model and inspection views. For critique, identify the most visible mismatch first. Check camera, pose and lighting before recommending a mesh change.

## Ink and color

Guide1 shows Grease Pencil Line Art with a collection source around 1:02:10. Start with contours. Enable intersections, creases or marked edges selectively after checking the preview. Keep construction guides and hidden duplicates out of the source. When stray lines appear, isolate which edge type or object produced them. Use a dark filled shape for the heavy lash and a much finer line for the jaw, ear and collarbone. A single uniform outline width cannot do both jobs.

Guide2 uses flat emission colors. Guide1 at 4:15:00 shows a dot-product cel group feeding its hard output into a color mix. Guide3 applies a similar two-value treatment to the hair. A portable equivalent uses a normalized shading normal and a normalized vector toward the light in the same space. Compare their dot product to a threshold, mix shadow and light colors with that mask and feed emission. Tune against the camera. Keep the face largely uninterrupted with a broad warm shadow and the hair readable as connected light and dark shapes. Inspect normals and smooth the broad planes if every polygon becomes a separate island. Preserve intentional ridges and tips.

## Final comparison

Inspect front, both three-quarters, profile and back at output size and as thumbnails. In profile the eyelashes and small mouth still make sense. At three-quarters the far eye occludes naturally. From behind the hair has volume and a readable contour. With shading disabled the pose and facial expression still read. Check for detached strokes, coincident surfaces, reversed exterior faces, accidental holes and cloth clipping. Compare to the relevant sheet and correct the largest mismatch before adding detail. Report the views actually checked and any unresolved issues.
