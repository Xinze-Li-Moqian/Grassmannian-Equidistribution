---
id: GE-S3-baire
kind: step
status: statement-frozen
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:209-214 · paper/sections/06-conclusion.tex:36-41"
package: density
statement_inputs: [GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.smoothBaire
lean_module: GrassmannianYangyang.Frozen.Paper.SmoothBaire
lean_fingerprint: n1:000000001be372bc
---

# GE-S3-baire: Baire space of smooth metrics

## Statement

Smooth metrics form a completely metrizable Baire space. Any nonempty open set meets each residual set.

In particular each nonempty open set meets any countable intersection of residual subsets.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:209–215).

~~~tex
Let $\mathcal U$ be a nonempty relatively open subset of $\mathcal C$.
By Section~\ref{sec:measures} it is open in $\Met^\infty(M)$,
a Baire space since it is an open subset of the Fr\'echet space of
smooth symmetric two-tensors. Choose $g_0\in\mathcal U$ in both the
residual set of Section~\ref{sec:inputs} and that of
\cite[Theorem~1.1]{LiStaffa}. The latter supplies a base-equidistributed
sequence, also for continuous tests by uniform approximation.
~~~

The source argument is located at paper/sections/06-conclusion.tex:36-41.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.smoothMetric_completelyMetrizable` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Topology.lean:32` at `836d63c`.
- Import `GrassmannianEquidistribution.smoothMetric_baire` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Topology.lean:44` at `836d63c`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_630f15fb4d26 | scope: statement | verdict: pass | campaign/reviews/density-statement-v1.md
