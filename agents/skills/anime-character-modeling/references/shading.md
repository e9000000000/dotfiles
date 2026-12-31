# Controlling a cel shadow

Open [shadows.jpg](shadows.jpg) from “Smooth 3D Anime Shading For Impatient People”. Times are minutes and seconds. Use the existing two-color cel material as a baseline. The video shows custom node groups. The instructions describe their function so the method can be adapted to a scene without those groups.

First rotate the key direction across the face while holding the camera still. Then hold the light still and turn the head. If the **silhouette** is wrong, return to [form.md](form.md). If a moving shadow splinters over an otherwise good surface, choose a shading method below. Keep the edit reversible.

| Desired result | Method | Main tradeoff |
|---|---|---|
| A small dark accent always stays visible | Fixed color or mask | It remains even in direct light. |
| A designed cheek and nose boundary moves horizontally with the light | Face shadow map | A single authored sweep mainly describes one light elevation. |
| Broader, cleaner light over a turning head, sleeve or body | Custom normals from a smooth proxy | The proxy must remain aligned through deformation. |
| A final graphic correction for one camera | Grease Pencil overlay | It needs updating when the drawing moves in frame. |

## Fixed accents · 1:40–5:00

Reserve these for stable details like the underside of a nose, a narrow contact under a fold or a recess in trim. Sample the intended shadow color. Assign it as a flat emission material to a small existing region or use a paint mask to force the shadow side of the color mix. For a painted mask, confirm the active image and UV coverage first. Preview the mask alone to check polarity. Keep temporary cuts out of the deformation loops where a painted shape suffices. Turn the light through the accent. Avoid a double-dark seam when the moving shadow passes over it.

## Face shadow map · 5:15–10:28

1. Use a compatible signed distance field (SDF) face shader when the designer wants to place the light break precisely around the nose and under the eyes. The demonstrated texture combines authored shadow masks for successive lighting angles. A grayscale image alone does not provide directional shading. The shader must interpret it using light direction relative to the head and the map's own side and threshold conventions.
2. Select facial skin, optionally the sclera if designed to follow the same light. Exclude lash geometry, irises, hair, teeth, tongue and inner mouth. End at the eye and lip rims. Keep the original texture UVs. Create a separate named face UV map when the model already has textures, and reference that map explicitly in the shader. Mark the intended border, check the selection by seam, and use an angle-based unwrap for a continuous face island.
3. Orient the forehead upward and the nose on the vertical center of the UV square. Overlay the island on the actual field. Fit the UVs to the field with proportional edits. Move corresponding points together on a symmetric map. Use the continuous grayscale or soft output temporarily. In the example the paired marks sit beside the nose and the triangular regions under the eyes. For another map use its landmarks. Avoid a seam through the cheek.
4. The example group's range preview at 9:49–10:25 uses red for a minimum set too high and blue for a maximum set too low. Lower the minimum and raise the maximum until clipping indicators disappear. Set the middle so the black/white split crosses the center of the face. These colors are specific to this debug output. Restore the actual light/shadow mix and test both directions. Check that the sweep follows the head, does not invert at center and leaves the mouth interior alone.

## Custom normals · 10:30–18:16

Show split normals in Edit Mode. Lighting can change dramatically while the outer contour stays exactly the same. Check face orientation first. Leave exterior faces oriented outward while editing shading normals.

- **Keep an existing normal design, 12:45–13:15.** When facial expressions disturb authored normals, use a duplicate with exactly matching face-corner order and the desired normals. Align it to the head motion and use Data Transfer after armature deformation, Face Corner Data → Custom Normals → Topology. Test with expressions. If vertex order or faces differ, use spatial mapping as below.
- **Single direction, 13:15–14:24.** Copy a normal from a plane facing forward and slightly up. Paste that vector to the selected skin corners. This creates a graphic, mostly uniform face that can switch all at once. Choose it only if the abrupt switch fits the design.
- **Moving break, 14:25–15:45.** Fit a smooth subdivided cube or ellipsoid over the face. Its broad curvature should ignore nostrils, small lip changes and socket dents. Assign a facial vertex group on the destination mesh. Add Data Transfer on the character, source the smooth proxy, enable Face Corner Data → Custom Normals, select Nearest Face Interpolated and restrict the modifier to the facial group. The panel is visible at 15:33. Inspect the mask border at the ear and jaw. If clothing darkens too, check the group before editing the material.
- **Sleeves and body, 15:45–17:00.** Use a simplified duplicate that follows the broad body or sleeve volume. Smooth the duplicate and transfer only to its matching region. Separate nearby limbs and folds into masks if nearest-surface sampling jumps between them. Keep source objects excluded from renders and Line Art while available for evaluation.

For an animated character, test the transfer **after** the Armature modifier with a proxy that follows the head bone or deforms with the body. Compare rest, turn and extreme expression. A proxy left at the rest position can sample the wrong side of the model. Check the actual target renderer if delivery involves export.

## Shot correction · 18:24–21:55

Where compositing is available, a separate light mask can be painted independently of base colors. On a flat-color shot, place a blank Grease Pencil object between camera and subject, outside the near clip. Parent it to the camera while preserving the placement. In camera view draw with matching flat light or shadow colors on a separate layer. Check the composite at delivery size. Camera parenting locks the correction to the frame. Scrub character and camera motion, redraw affected frames or limit the layer to the intended shot. For a reusable orbiting asset, solve the recurring issue on the mesh or shader.
