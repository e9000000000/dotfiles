# Building the portrait

For a new design, see the [side-by-side silhouette test](form.md) before reusing portrait proportions. Use [head.jpg](head.jpg) for the cage and [features.jpg](features.jpg) for the constructed marks. These are guide1 observations. The suggested operations below reproduce the visible transitions. The last row of the features sheet includes a work-in-progress profile and the late frontal preview.

## Construct depth from two drawings

- **0:20–0:32** Cut the front half of the head into a plane with X symmetry. Keep a short flat crown, a widening temple, a long cheek slope, a short break at the jaw and a very small flat at the chin. In profile trace a second contour. Carry the forehead out, cut back into the socket, push the nose into a short shelf, step back through the lips to a small chin. Leave a large rounded cranium behind the face and an explicit corner where it returns toward the neck.
- **0:36–0:56** Use the two silhouettes as limits. Place intermediate longitudinal strips around the skull. At the widest cross section, bow the diagonal strips out far enough that the three-quarter skull fills the space between the two limits. Keep the center strip narrow through nose and mouth. The back of the skull ends higher than the chin. Do not continue a round tube down to the jaw. Pull the brow band back into the eye openings, then turn the cheek immediately below them.
- **1:18–1:38** Fit the thin neck under the back half of the jaw and flare into the shoulder cut. Place the ears as simple angled paddles, upper rim near the lower half of the eyes. Draw a rim and a hooked inner fold. In profile the jaw rises to meet the ear. In front the neck stays visibly narrower than the jaw above it.
- **2:46–3:26** Revisit the lips and chin from the side. Let the upper lip overhang a small recessed seam. Give the lower lip its own short plane. Check from low down for pinching. The frontal result can be a tiny bent stroke even with real profile relief.
- **3:30–4:10** Add and redistribute loops where the cheek turns into the eye rim, across the jaw and around the cranium. Keep the eye border, nose shelf and lip seam intact while relaxing broad areas. Check the three-quarter cheek for a flat diagonal or a protruding muzzle. Correct the intermediate strips before moving the front outline.

## Build the eyes like layered cutouts

1. At 1:40–1:52 a shallow circular iris piece gets an inset rim, a small angular center and a separate lower color region. Seat it within the opening with light sclera showing at the sides. Let the lid crop the top. In the example the dark pupil encloses a small bright angular accent above a yellow lower crescent. Adapt these regions to the new design.
2. At 1:52–2:06 a band follows the socket. Make a thick dark upper arc with a pointed outer wing. Taper it sharply at the inside. The lighter lower edge is a shorter, finer sweep with room at the corners. The opening is visibly wider than the iris. Keep the outer contour angled even when the iris is round.
3. At 2:56–3:06 short pointed wedges grow from the upper band. Give each a wide foot seated in the band and a narrow lifted tip. Check from the top and side for floating wedges. Maintain a thin lid crease and a separate slim arched brow. Keep the iris shallow enough that it never precedes the lid in profile. If the gaze looks startled, first lower the upper edge across the iris and inspect the amount of white below.
4. Reserve the darkest, thickest marks for the eyes. The nose reads as a speck from the front and a projection from the side. The tiny mouth in this expression peaks at center. Fine diagonal cheek hatching appears under the outer halves of the eyes. Conform these marks closely to the surface and inspect grazing angles.

## Measured starting points

Guide1 at 4:32:00 has roughly 154 pixels from bare crown to chin. Treat measurements as approximate projected ratios. The pose is slightly turned. Use the character brief to vary them.

| Landmark | Fraction of crown-to-chin height |
|---|---|
| Skull width without ears | 0.76 |
| Brow height measured down from crown | 0.41 |
| Eye centers down from crown | 0.60 |
| Center-to-center spacing | 0.32 |
| Iris diameter | 0.11 |
| Nose mark down from crown | 0.70 |
| Mouth down from crown | 0.84 |
| Neck width under jaw | 0.27 |

For a similar portrait, load the helper from the skill folder in Python. Set `skill_dir` and `head_height` in the caller.

```python
from pathlib import Path
from runpy import run_path
tools = run_path(str(Path(skill_dir) / "scripts" / "construction.py"))
guides = tools["portrait"](head_height)
verts, edges, faces = guides["Block_front"]
```

Each entry fits `mesh.from_pydata(verts, edges, faces)`. Use a separate wire object per path, hidden from rendering. Z runs from chin at zero to crown at head height. The face looks toward negative Y. The front paths lie in XZ and the profile paths lie in YZ. Use `Block_front` with `Block_side` first. Compare `Jaw` and the feature strokes with `Refined_side` later. They are separate projections from different moments. Match heights and refine depth by eye. A front chin at Y zero and a profile chin forward of zero are two constraints on one chin, never two vertices to weld blindly.
