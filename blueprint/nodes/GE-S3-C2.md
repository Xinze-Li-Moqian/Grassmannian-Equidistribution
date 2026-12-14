---
id: GE-S3-C2
kind: step
status: statement-frozen
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:267-304"
package: density
statement_inputs: [GE-D1-metric, GE-D2-KS, GE-D2-index, GE-D2-cover, GE-D2-return, GE-D1-orbit, GE-D2-radial, GE-D1-sphere, GE-D1-flow]
proof_inputs: [GE-S3-cross, GE-S2-persist, GE-S3-sequences]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.persistence
lean_module: GrassmannianYangyang.Frozen.Paper.Persistence
lean_fingerprint: n1:0000000055d94e97
---

# GE-S3-C2: Persistence in the C² topology

## Statement

At a smooth metric with a hyperbolic periodic orbit carrying a strict negative index test and an off-orbit transverse homoclinic on the designated oriented surface, these three properties persist for all smooth metrics sufficiently close in C² downstairs, using the fixed pullback if needed.

In particular the continued mark may be tested with the same compact interval and function for all sufficiently close metrics.

## Conventions

C² closeness is imposed on smooth metrics in finitely many relatively compact charts. Use radial identification on the fixed bundle, also after pullback.

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-metric](GE-D1-metric.md), [GE-D2-KS](GE-D2-KS.md), [GE-D2-index](GE-D2-index.md), [GE-D2-cover](GE-D2-cover.md), [GE-D2-return](GE-D2-return.md).

## Proof

Outline. In coordinates the spray uses the inverse metric and first derivatives of the metric. Radial transport adds only first derivatives, so the fields converge in C¹. On each fixed compact time window Grönwall first gives convergence of trajectories, then of their derivatives by the variational equation with uniformly convergent coefficients. Subdivide among finitely many charts. A section defining function has time derivative bounded away from zero near each selected hit. Implicit differentiation gives C¹ convergence of hit maps on smaller disks. Continue the saddle by invertibility of DReturn−I, then use GE-S3-sequences and GE-S3-cross. The continued marked initial vector converges, so GE-S2-persist applies with the original test.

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

Extend GE-S3-cross to a C² neighborhood via continuous C¹ dependence of local returns and the parameter argument of GE-S3-sequences. Track the strict test of GE-S2-persist using continuity of curvature in C². The smooth-family result alone leaves this extension open.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.SmoothMetric.continued_homoclinic` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Openness.lean:32` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.isOpen_markedHomoclinic` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Openness.lean:84` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.isOpen_of_smooth_families` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothFamilies.lean:23` at `836d63c`.

## Open issues

None at statement level. The proof obligations above remain.

## Review log

- 2026-12-13 | reviewer: ctx_139ee486ebd4 | scope: statement | verdict: pass | campaign/reviews/density-statement-v2.md
