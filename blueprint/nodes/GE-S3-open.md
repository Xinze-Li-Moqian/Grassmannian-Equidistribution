---
id: GE-S3-open
kind: step
status: statement-frozen
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:267-304"
package: density
statement_inputs: [GE-D2-KS, GE-D2-index, GE-D2-cover, GE-D1-metric, GE-D1-orbit, GE-D2-return, GE-D1-sphere, GE-D1-flow]
proof_inputs: [GE-S3-C2]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.openMarked
lean_module: GrassmannianYangyang.Frozen.Paper.OpenMarked
lean_fingerprint: n1:00000000a43df079
---

# GE-S3-open: Open marked property downstairs

## Statement

For smooth nearby metrics the existence of a hyperbolic mark with a negative test and transverse homoclinic on the chosen oriented surface persists, including continuous pullback from downstairs.

The downstairs locus admitting the three marked properties on the designated surface is open in the smooth topology.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D2-KS](GE-D2-KS.md), [GE-D2-index](GE-D2-index.md), [GE-D2-cover](GE-D2-cover.md).

## Proof

Outline. Continue that one mark on a fixed section through the tested phase. Keep [a,b] and f unchanged and continue the crossing on a second section disjoint from the orbit. Pull back nearby downstairs metrics on the same cover. The C² neighborhood supplied by persistence restricts to a smooth-open neighborhood (paper/sections/03-conjugate-points.tex:267–304).

Reference argument (paper/sections/03-conjugate-points.tex:267–304).

~~~tex
Only the marked hyperbolic orbit, its strict index inequality and
this transverse intersection are needed from now on. All three persist
under sufficiently small $C^2$ perturbations downstairs. Pullback to
the fixed cover is continuous. By the geodesic equation the vector
fields vary in $C^1$, and so do the return maps on fixed transverse
sections by the implicit function theorem. On a section at the
mark the hyperbolic fixed point continues, retaining the strict
inequality.

For continuity of the stable arcs in the $C^1$ topology, we use
the sequence construction of \cite[Sections~2--3]{AbbondandoloMajer}.
Recenter each return $\Phi$ at the continued fixed point. Write
$c_0$ for the space of null sequences $x=(x_j)_{j\ge0}$ in the
section coordinates, with the supremum norm.

On a neighborhood of zero in $c_0$ consider the map
\[
 x\longmapsto\bigl(\operatorname{pr}^s x_0,\,
                   (x_{j+1}-\Phi(x_j))_{j\ge0}\bigr)
\]
where $\operatorname{pr}^s$ projects onto the original
stable space $E^s$ along the unstable space. The map into
$E^s\times c_0$ is $C^1$ jointly in $x$ and the $C^1$ map $\Phi$
fixing zero, by uniform continuity of $D\Phi$ on a closed disk.
At the original return and the zero sequence the derivative in $x$
is invertible. One solves the stable recurrence forward from the
prescribed stable component and the unstable recurrence backward
from infinity, with geometrically summable bounds in both directions.
Setting the sequence component of the image to zero, the implicit
function theorem gives the local stable arc of initial points, varying
continuously in $C^1$. Apply the same argument to inverse returns
for the unstable arc.

In a section through the homoclinic point disjoint from the orbit,
the two crossing arcs are obtained by following
pieces of these local manifolds for finite forward and backward times
and projecting along the flow. Their transverse crossing persists
away from the continued orbit.
~~~

Use GE-S3-C2 and continuity of the identity from the smooth topology to the C² topology, including pullback on the fixed cover. The existing smooth-family argument is an alternative if only smooth openness is needed.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.continued_homoclinic` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Openness.lean:32` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.isOpen_markedHomoclinic` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Openness.lean:84` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.isOpen_of_smooth_families` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothFamilies.lean:23` at `836d63c`.

## Open issues

- [note] Smooth openness suffices for Proposition 3.5. See GE-S3-C2 for the stronger assertion in the reference proof.

## Review log

- 2026-12-13 | reviewer: ctx_139ee486ebd4 | scope: statement | verdict: pass | campaign/reviews/density-statement-v2.md
