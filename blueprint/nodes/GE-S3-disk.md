---
id: GE-S3-disk
kind: step
status: statement-frozen
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:229-240 · overleaf/sections/02-preliminaries.tex:299-305"
package: density
statement_inputs: [GE-D2-jet, GE-D2-return, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-L2.12]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.diskCycle
lean_module: GrassmannianYangyang.Frozen.Paper.DiskCycle
lean_fingerprint: n1:00000000faf94da8
---

# GE-S3-disk: Disk cycles are marked flow returns

## Statement

The area disk return in the jet data gives a positive total period for every local cycle, with derivative representing the transverse flow at that period. Every closing iterate is nondegenerate at the selected generic metric.

For the prime disk return at a generic mark, each closing iterate is nondegenerate and a hyperbolic disk cycle gives a hyperbolic flow orbit.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D2-jet](GE-D2-jet.md), [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Use the GE-D2-return hit near the prime time. At every nearby point, differentiating the hit adds X dτ, killed by dλ. Flow invariance of dλ therefore preserves its nondegenerate disk restriction everywhere in the germ. For a q-cycle sum its q positive hit times. Modulo X its derivative is the time-sum derivative, hence conjugate to a positive power of the prime transverse return of the closed orbit through the cycle point. Apply nondegeneracy at that multiple. Hyperbolicity descends since any unit-modulus eigenvalue remains so under powers (paper/sections/03-conjugate-points.tex:229–242).

Reference argument (paper/sections/03-conjugate-points.tex:229–243).

~~~tex
If $z$ is hyperbolic, mark it on its orbit. Otherwise take a small
transverse disk through $z$ and the local return near the prime
period. The return preserves the area given by the restriction of
$d\lambda$ for the geodesic contact form $\lambda$
\cite[pp.~766--767]{Contreras}. Indeed, the variable return time
contributes only a flow-direction term, annihilated by $d\lambda$.
At any cycle the derivative of a closing iterate represents the
linearized flow modulo the flow direction at the sum of the return
times. This sum is a positive multiple of the prime period of the
resulting closed orbit. Thus Section~\ref{sec:inputs} gives
nondegeneracy for every closing iterate, and a hyperbolic cycle gives
a hyperbolic flow orbit. By the local lemma in that section choose
a hyperbolic periodic point on the disk close enough to $z$ for the
same index inequality to hold. Mark this point on its orbit.
In either case let $\Gamma$ be the marked hyperbolic orbit.
~~~

Use [GE-L2.12](GE-L2.12.md) for this implication. The detailed argument is located at overleaf/sections/02-preliminaries.tex:299-305.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.SymplecticDiskReturn.area` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Cycles.lean:36` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.SymplecticDiskReturn.flow_cycles` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Cycles.lean:46` at `836d63c`.

## Open issues

- [note] Registered linear symplecticity alone is insufficient for a nonlinear area germ. The generic twist data contain the disk.

## Review log

- 2026-12-13 | reviewer: ctx_139ee486ebd4 | scope: statement | verdict: pass | campaign/reviews/density-statement-v2.md
