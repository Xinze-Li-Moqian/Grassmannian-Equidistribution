---
id: GE-S3-mark
kind: step
status: statement-frozen
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:245-265"
package: density
statement_inputs: [GE-D2-index, GE-D2-cover, GE-D2-KS, GE-D1-metric, GE-D1-orbit, GE-D2-return, GE-D1-sphere, GE-D1-flow]
proof_inputs: [GE-S3-hyper, GE-L2.13, GE-S2-cross, GE-S2-persist]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.orientedMark
lean_module: GrassmannianYangyang.Frozen.Paper.OrientedMark
lean_fingerprint: n1:00000000163767b7
---

# GE-S3-mark: Off-orbit crossing on the prescribed surface

## Statement

Lift the chosen mark only if necessary, preserving its test. Use the lifted Kupka–Smale property on the prescribed pullback and obtain the transverse homoclinic.

The designated oriented surface has a hyperbolic periodic mark with the same negative test and an off-orbit transverse homoclinic point.

## Conventions

Use a single witness (z,T,[a,b],f,w) with w off the marked orbit in its transverse homoclinic intersection. Keep the phase of the tested point and the entire test, even across several periods. Choose the identity cover for oriented M and a fixed connected orientation cover otherwise. Lift the mark and take its actual closing period, doubling the prime period if the sheets interchange. Use genericity downstairs and transfer Kupka–Smale to that pullback (paper/sections/03-conjugate-points.tex:217–265).

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D2-index](GE-D2-index.md), [GE-D2-cover](GE-D2-cover.md), [GE-D2-KS](GE-D2-KS.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:245–265).

~~~tex
If $M$ is nonorientable, pass to its connected orientation double
cover with the pullback of $g_0$. We check the Kupka--Smale property
for this particular metric. Over a prime orbit of period $T$ the
time-$T$ map permutes the two points above a mark. Thus there are
two lifts of prime period $T$ or one of prime period $2T$, and every
periodic orbit upstairs arises this way. The lifted return germs
are conjugate to the downstairs return or its square. No multiplier
upstairs is a root of unity, and hyperbolicity is preserved in both
directions. A hyperbolic return and its square have the same local
stable and unstable germs. Transport by the flow therefore identifies
the corresponding tangent planes under the covering on the global
manifolds. Transversality follows from Section~\ref{sec:inputs} even
for distinct lifts projecting to the same orbit. Choose a lift of
$\Gamma$ through a lift of its mark. Its index test is unchanged
by local isometry.

On the resulting oriented surface, which is $M$ itself if orientable,
the metric is smooth and Kupka--Smale. Contreras and Oliveira
\cite[Theorem~A]{CO} give a homoclinic point off the chosen orbit.
The intersection is transverse by the equal-orbit case of the
Kupka--Smale condition.
~~~

Use [GE-S3-hyper](GE-S3-hyper.md), [GE-L2.13](GE-L2.13.md), [GE-S2-cross](GE-S2-cross.md), [GE-S2-persist](GE-S2-persist.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:245-265.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.homoclinic_or_lift` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Homoclinic.lean:39` at `836d63c`.
- Import `GrassmannianEquidistribution.smooth_marked_in_open` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Marked.lean:31` at `836d63c`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_139ee486ebd4 | scope: statement | verdict: pass | campaign/reviews/density-statement-v2.md
