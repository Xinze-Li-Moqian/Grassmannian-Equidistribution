---
id: GE-S2-closed
kind: step
status: audited
source: "§2 lem:index-criterion (overleaf/sections/02-preliminaries.tex:90) · overleaf/sections/02-preliminaries.tex:90-97 · paper/sections/01-introduction.tex:138-140 · paper/sections/02-preliminaries.tex:56-60"
package: jacobi
statement_inputs: [GE-D1-region, GE-D1-metric]
proof_inputs: [GE-S2-segment, GE-S2-persist, GE-D1-base, GE-D1-flow, GE-D1-jacobi, GE-D1-reverse, GE-D1-sphere, GE-D2-index, GE-D2-radial]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.closedNoConjugate
lean_module: GrassmannianYangyang.Frozen.Paper.ClosedNoConjugate
lean_fingerprint: n1:00000000d16fca03
provider_target: GrassmannianYangyang.Provider.closedNoConjugate
provider_module: GrassmannianYangyang.Provider.Paper.ClosedNoConjugate
layer: paper
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S2-closed: Closedness of N

## Statement

The set of metrics with no conjugate points is closed in the smooth topology. A negative test at one direction witnesses openness of the complement.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. At a metric with conjugate points, select one initial direction and one
fixed compact test with strictly negative index. Transport the direction through
the radial identifications, use persistence in the C² topology, and pull the
resulting metric neighborhood back to the smooth topology.

### Step 1: A metric outside the locus supplies a fixed negative test

Justification: Fix a smooth metric $g\notin\mathcal N$ on the closed surface.
Unfolding `NoConjugatePoints g` gives a direction $z\in S_gM$ for which the
complete unit-speed geodesic $t\mapsto\pi(\varphi_t^g z)$ has conjugate times.
Both times belong to $\mathbb R$. Apply the forward implication of
[GE-S2-segment](GE-S2-segment.md) to this geodesic. It gives one real smooth
compactly supported function $b$ with $I_{g,z}(b,b)<0$.

### Step 2: The same test persists along a continuous section of directions

Justification: Take $g$ itself as reference in
[GE-S2-persist](GE-S2-persist.md). Its fixed-test conclusion gives a neighborhood
of $(g,z)$ in the product of the chart C² metric topology and $S_gM$ where
$I_{h,\operatorname{radial}_{g\to h}(w)}(b,b)<0$. Here the radial map sends a
reference direction $w$ to a unit direction for $h$. Restrict this neighborhood
along the continuous map $h\mapsto(h,z)$ to get a C² neighborhood of $g$ on which
the inequality holds at $w=z$. The identity from smooth metrics with the
chart C∞ topology to the same smooth metrics with the chart C² topology is
continuous, since the C∞ topology controls the derivatives through order two.
Pulling back along this identity gives a smooth neighborhood of $g$ with the
same strict inequality.

### Step 3: The complement is open

Justification: In that smooth neighborhood, each $h$ has the negative test $b$
at $\operatorname{radial}_{g\to h}(z)\in S_hM$. Apply the reverse implication of
[GE-S2-segment](GE-S2-segment.md) at this direction to obtain conjugate times,
so $h\notin\mathcal N$. Every point of the complement therefore has a smooth
neighborhood in the complement. Taking the complement of this open set gives
the required closedness of $\mathcal N$.

## Lean correspondence

`GrassmannianYangyang.closedNoConjugate` in
`GrassmannianYangyang.Frozen.Paper.ClosedNoConjugate` links the source
conclusion to the provider. The proof reaches the registered Morse index
stub through GE-S2-segment.

- `GrassmannianYangyang.Provider.closedNoConjugate` applies the two directions of the frozen segment criterion and the fixed-test clause of the frozen persistence theorem. The proof explicitly pulls the chart C² product neighborhood back along the fixed-direction section of the smooth metric space.
- Import `GrassmannianEquidistribution.SmoothMetric.isClosed_noConjugatePoints` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Proof.lean:76` at `836d63c`.
- Adapt `ExternalInputs.closed_no_conjugate` from `formalization/ExternalInputs/Applications.lean:49` at `836d63c`.

## Open issues

- [filled] `paper/sections/02-preliminaries.tex:56-60` passes from joint persistence
  to openness of the metric locus in one sentence. Step 2 supplies the radial
  section at a fixed witness and the continuous change of metric topology.
- [note] The sketch uses the frozen GE-S2-segment and GE-S2-persist statements.
  The closure is conditional on GE-X-morseIndex via GE-S2-segment.

## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
- 2026-12-13 | reviewer: ctx_92122155f376 | scope: acceptance | verdict: pass | campaign/reviews/jacobi-five-proofs-acceptance.md
