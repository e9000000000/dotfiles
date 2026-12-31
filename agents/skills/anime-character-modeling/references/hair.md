# Hair as shaped polygon panels

Open [masses.jpg](masses.jpg) for the broad cuts, [locks.jpg](locks.jpg) for the isolated geometry and [turn.jpg](turn.jpg) for the final rotation. All three are from guide3. The displayed object colors distinguish front and back groups. Judge the design in the smaller flat preview.

## Work from the outside inward

1. **0:10–0:26** Sketch the profile on a plane passing beside the head. Allow air above the crown, swell behind the skull, drop past the nape and bend away near the shoulders. Use mirrored sides to establish width. Bridge across the crown and back with a few broad rows. In front, check the clear opening around the temples, the strips of background beside the neck and the kick at the ends. If it looks like a helmet, move the back mass away from the nape and vary the fall at the shoulder before cutting tips.
2. **0:28–1:16** Use separate front panels. In the example two lifted roots form a shallow M with a V between them. The roots project beyond the forehead in profile. Turn each panel over a ridge, then sweep back at the temple. Separate the short cheek fringe from a much longer narrow lock in front of the ear. From above, check that the part continues into the crown and that the inner corners meet without a hole. Keep the brow and outer lash legible.
3. **1:20–2:14** Cut short temple points first. Establish uninterrupted long edge paths down the back. Change the inclination of successive cross rows to turn the surface. Break the bottom into wider lobes, then taper selected lobes. Compare 1:36 and 1:44 in the masses sheet. A few edits at the ends change the whole profile while the upper mass stays quiet.
4. **2:14–3:08** Pull overlapping layers apart in depth. Preserve a backing mass under the gaps. Move individual tips outward or inward and check from underneath. A thin accent may briefly leave the silhouette and curl back. If the ends look like a saw blade, move the branch points to different heights, combine neighboring points and vary how far they turn.
5. **3:08–4:08** Isolate a panel. Shape each cross section with a broad face and a narrower return. Twist that section along the fall to reveal a different width in profile. Carry neighboring strips together until the split. From a shared edge row, send one strip down as a long taper and fan adjacent strips into several shorter points with different turns. Add a thin secondary lock where it creates a readable gap. Avoid individual tubes for every strand.
6. **4:10–4:44** Restore the other masses, inspect the part from above and the cap from inside. Patch accidental gaps at the crown. Distinguish intentional open strips from reversed exterior faces. Inspect the material from both sides before deciding where to add a return or thickness. Check that thin strokes do not appear across the face when the view changes.
7. **4:45–4:53** Compare both profiles and the back with the turn sheet. The bright side has a few dark tapered separations. The shadow side reads as a largely continuous shape. The long front pieces cross the shoulder line while the short fringe stops at the cheek. The broad back stays calmer than the front. Remove competing internal lines if the mass breaks into stripes.

## Optional graphic highlight

At 17:15 in “I Studied Japan's 3D Modeling Philosophy for 30 Days”, the artist cuts a highlight directly into the hair surface. For a fixed cel accent, draw its tapered outline across the broad panel, assign the enclosed faces a light flat color and inspect the turn. Keep the existing curvature. If the cut pinches the panel or interferes with deformation, use a mask instead. Reserve light-dependent glints for a shader.

## Scripted cut example

For a panel like the isolated fringe at 3:36, use the optional helper in [construction.py](../scripts/construction.py). This off-center variation fits an approximate head made from the portrait guides at unit height. The chin sits at Z zero and the face looks toward negative Y. Scale all coordinates by the same head height as the guides and align to the head origin. These are example coordinates for a new fringe. Start with `tools` from the portrait snippet or load the file directly.

```python
from pathlib import Path
from runpy import run_path
tools = run_path(str(Path(skill_dir) / "scripts" / "construction.py"))
rows = [
    [(-.08,-.32,.96),(.04,-.35,.99),(.12,-.29,.96),(.153,-.26,.944),(.18,-.21,.93)],
    [(-.02,-.52,.83),(.15,-.54,.85),(.26,-.43,.81),(.31,-.365,.794),(.33,-.28,.78)],
    [(.06,-.55,.70),(.21,-.535,.71),(.32,-.38,.69),(.389,-.293,.676),(.406,-.20,.66)],
]
branches = [
    (1, [[(.09,-.54,.655),(.160,-.527,.66)]], (.060,-.532,.585)),
    (2, [[(.230,-.507,.675),(.282,-.435,.672)]], (.236,-.477,.626)),
    (4, [[(.390,-.249,.46),(.422,-.208,.463),(.428,-.16,.47)],
         [(.376,-.286,.30),(.403,-.246,.296),(.408,-.21,.29)]], (.328,-.34,.18)),
]
verts, edges, faces = tools["split_panel"](rows, branches, flip=True)
```

Pass the result to `mesh.from_pydata(verts, edges, faces)` and update the mesh. Each tuple gives the inclusive end column, additional cross rows and a single tip. The next branch reuses that end column. Columns begin at zero. Reverse winding with `flip` when needed. The long lock uses columns 2–4. Its middle column forms a ridge that keeps the lock visible as it turns edge-on. Angular side views reveal flat strips that disappear from the silhouette. For a ridge continuing into one tip, span multiple columns in that branch. For different split heights, extend the shared grid locally before separating its strips. This creates an open surface. Inspect silhouette, winding and side visibility on the fitted mesh.

Compare the generated front and side views with [panel-fit.png](panel-fit.png), a projection of this example over the guide wires. Fit the first row into the cap. Move the next row toward negative Y to stand clear of the forehead, then wrap its outer columns back toward positive Y around the temple. Keep the two short tips clear of the brow unless the brief calls for overlap. Check the longer piece at eye level from both quarters. If it touches the outer lash, move that section outward and back while preserving the tip. Test against the actual head before using it. The wire guides alone cannot prove clearance.
