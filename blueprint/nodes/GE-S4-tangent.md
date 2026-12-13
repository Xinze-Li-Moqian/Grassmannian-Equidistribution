---
id: GE-S4-tangent
kind: step
status: statement-specified
source: "§4 lem:length-bound (overleaf/sections/04-currents.tex:55) · paper/sections/04-currents.tex:219-225"
package: currents
statement_inputs: [GE-D4-L, GE-D4-intersection]
proof_inputs: [GE-S4-lift, GE-S4-track, GE-S4-densityAngle]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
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

Open. No complete provider identified for this scope.

## Open issues



## Review log
