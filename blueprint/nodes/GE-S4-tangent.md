---
id: GE-S4-tangent
kind: step
status: statement-frozen
source: "§4 lem:length-bound (overleaf/sections/04-currents.tex:55) · paper/sections/04-currents.tex:219-225"
package: currents
statement_inputs: [GE-D4-L, GE-D4-intersection, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-region, GE-D1-reverse, GE-D1-sphere, GE-D2-radial, GE-D4-current, GE-D4-mass, GE-D4-push]
proof_inputs: [GE-S4-lift, GE-S4-track, GE-S4-densityAngle]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.mixedTangenciesNull
lean_module: GrassmannianYangyang.Frozen.Paper.MixedTangenciesNull
lean_fingerprint: n1:0000000065ad518b
---

# GE-S4-tangent: Mixed-metric tangencies are null

## Statement

For a fixed g-line tangent h-lines are covered by countably many smooth one-parameter images in the two-dimensional h-line space, null for transverse Liouville. Linked endpoints force at least one meeting.

Precisely, for each fixed lifted g-line, the set of actual h-lines tangent somewhere to it is transverse L_h-null.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-L](GE-D4-L.md), [GE-D4-intersection](GE-D4-intersection.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:219–225).

~~~tex
Consider an actual lifted $g$-line and an actual lifted $h$-line.
Linked endpoints force a meeting, although there can now be several.
For a fixed $g$-line the tangent $h$-lines have transverse Liouville
measure zero. In the two-dimensional space of $h$-lines these are
the image of the smooth one-parameter family of tangent initial
data, using countably many flow boxes. Thus almost every linked pair
contributes at least one transverse crossing.
~~~

Use [GE-S4-lift](GE-S4-lift.md), [GE-S4-track](GE-S4-track.md), [GE-S4-densityAngle](GE-S4-densityAngle.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:219-225.

## Lean correspondence

The candidate gives the mixed-metric meeting implication for linked endpoints. At a meeting it compares the source direction normalized in the target metric to both orientations of the target unit direction. The target oriented Liouville transverse law gives zero mass to the resulting tangency set, so almost every linked target line has a transverse crossing.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_6270689aa859 | scope: statement | verdict: pass | campaign/reviews/currents-tracking-inputs-and-tangencies-statement-v1.md
