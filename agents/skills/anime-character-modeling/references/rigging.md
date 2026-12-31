# Posing and deformation checks

Open [deform.jpg](deform.jpg) from “The Character Rigging Tutorial I Wish I Had As A Beginner”. Timestamps are minutes and seconds. Keep a working rig when one exists. A provisional armature can test a blockout before final topology. Preserve the neutral mesh and any existing weights, actions and shape keys.

## Place a simple rig · 0:48–16:36

- Fit bone heads at the actual rotation centers. A bone can be parented with Keep Offset when its pivot should remain separate. Verify that clavicle → upper arm → forearm → hand follow the intended side and that the neck follows the upper spine. Build one side using .L or .R names, symmetrize and verify the parenting on the mirrored side. Wire display with In Front lets the surface remain visible.
- Inspect from the side. Use volume snapping to start inside a limb, then adjust the hinge for the drawing. An elbow that looks too round may benefit from moving its pivot slightly toward the back of the arm. For the knee try slightly toward the front of the leg. Leave a slight natural bend for inverse kinematics (IK). Verify by bending both ways through the intended range. Avoid changing rest bones on a bound production rig without checking existing poses.
- Show bone axes. Adjust roll in Edit Mode so the local hinge axes agree along a chain and across corresponding limbs. At 26:05–27:30 the tutorial tests local rotations and Individual Origins for bending a chain. A wrist revolving around a distant point indicates a pivot problem. A correctly placed hinge bending sideways points to roll or the IK pole.
- On a fresh copy, select the mesh, make the armature active and parent with automatic weights as a starting point. For custom rigs match deforming bone names to vertex groups. Repose immediately after binding. Weight colors describe the **selected group**.

## Repair influence · 16:37–23:20

Use a light wire overlay to see the vertices that can actually receive weights. Enable Auto Normalize for ordinary deform groups, inspect any locked groups, use symmetry only where intended, and show zero weights for the active group. Switch to all groups to distinguish an unweighted vertex from one assigned to another bone. Use low brush strength to refine a transition. Recheck both the active group and its neighbors after each edit.

| What appears in the posed camera | Check and fix |
|---|---|
| The bottom lip stretches as the head tilts | Inspect the neck group at the chin and mouth. Reassign stray influence to the head or intended jaw control. |
| The upper arm drags a broad patch of chest | Check clavicle parenting and pivot first. Reduce upper-arm spill across the chest while preserving the shoulder transition. |
| A finger responds halfway or moves its neighbors | Check residual palm influence. When adding fingers to an existing bind, preserve a backup, select the new finger bones **and the hand** in Pose Mode, make the mesh active and use Weight Paint → Weights → Assign Automatic from Bones for the selected bones. Inspect each digit and compare unaffected groups. |
| A joint pinches despite correct pivot and weights | Check that the cage actually has vertices across the fold. Adjust the distribution of bend loops or use a corrective shape for the extreme if the neutral shape must remain intact. |

## Rigify when appropriate · 30:24–53:40

Use if available and suited to the model. Keep the metarig as the editable source and the generated rig for posing. For an existing supported skeleton, reuse its verified joints as placement guides. Keep regeneration experiments on a copy.

1. Fit the limb chains, torso, neck, hands and feet. For a humanoid start with a human metarig. If adding a sample chain such as a tail, check its root bone's rig type, chain connectivity and parent. For a graphic anime face with independent eyelid pieces the tutorial favors expression shape keys over a full automatic facial rig. On a new metarig without a facial rig, omit the entire unused face preset including its children. Retain the head and neck. Test lid, iris and mouth pieces together through blink and expression extremes.
2. Before generating, check intended origin and transforms. The fresh metarig example uses zero location and rotation with unit scale. Resolve unintended scale before generating so controls fit. Bind the mesh to the generated rig. For weight edits expose **DEF** bones. Animator controls move them, while ORG and MCH collections support rig evaluation. A control showing no weights is normal.
3. For an anchored hand use the IK target and elbow pole. For an arm swing try forward kinematics (FK). A hidden or visible collection does not select the active solver. Inspect the limb's IK/FK property. The example uses zero for IK and one for FK. Match the pose when switching solvers. Check the wrist silhouette in the camera and a side view.
4. At 49:51–50:45 compare the deep knee bend with the leg tweak controls shown. Try the knee's Rubber Tweak property where available and preserve a distinct kneecap plane. Recheck the underlying weights. At 51:02 the metarig's Toe Tip Roll option adds a toe roll control after regeneration. Use the generated Roll On Toe setting to change pivot behavior. Enable it when the shot needs a tiptoe pivot and check that the contact point stays planted.
5. At 42:00 the generated finger master rotates the whole digit and scaling the control curls the segments. Use the individual rings to stagger the bends.
6. For a final deformation check, compare neutral, raised arm, open and curled fingers, head turn, deep knee bend and foot roll as applicable. Inspect the dressed mesh, hair, detached graphic details and any normal-transfer source with controls hidden. Verify the rest state after testing. Keep only the poses requested for delivery.
