---
id: GE-S3-hyper
kind: step
status: statement-frozen
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:229-243"
package: density
statement_inputs: [GE-D2-index, GE-D2-return, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere, GE-D2-jet]
proof_inputs: [GE-S3-select, GE-S3-disk, GE-L3-local, GE-S2-persist, GE-S2-spectrum]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.nearbyHyperbolic
lean_module: GrassmannianYangyang.Frozen.Paper.NearbyHyperbolic
lean_fingerprint: n1:000000005d4b43e4
---

# GE-S3-hyper: Hyperbolic mark retaining the same variation

## Statement

Keep an already hyperbolic mark. Otherwise choose a sufficiently near hyperbolic cycle in the disk at the same metric, keeping the strict compact test.

At the selected generic metric every neighborhood of the original mark contains a hyperbolic periodic mark satisfying the same negative test.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D2-index](GE-D2-index.md), [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:229–243).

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

Use [GE-S3-select](GE-S3-select.md), [GE-S3-disk](GE-S3-disk.md), [GE-L3-local](GE-L3-local.md), [GE-S2-persist](GE-S2-persist.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:229-243.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.hyperbolic_with_test` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Hyperbolic.lean:64` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.TwistJet.hyperbolic_near` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Hyperbolic.lean:33` at `836d63c`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_139ee486ebd4 | scope: statement | verdict: pass | campaign/reviews/density-statement-v2.md
