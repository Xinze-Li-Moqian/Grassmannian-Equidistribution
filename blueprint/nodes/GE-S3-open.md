---
id: GE-S3-open
kind: step
status: accepted
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:267-304"
package: density
statement_inputs: [GE-D2-KS, GE-D2-index, GE-D2-cover, GE-D1-metric, GE-D1-orbit, GE-D2-return, GE-D1-sphere, GE-D1-flow]
proof_inputs: [GE-S3-C2, GE-D2-radial]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.openMarked
lean_module: GrassmannianYangyang.Frozen.Paper.OpenMarked
provider_target: GrassmannianYangyang.Provider.openMarked
provider_module: GrassmannianYangyang.Provider.Paper.OpenMarked
layer: paper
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

Outline. Use the chart $C^2$ persistence result pointwise and transfer its neighborhood to the smooth topology by the continuous identity map.

### Step 1: Persistence supplies a downstairs neighborhood of each witness

Justification: Take a metric in the locus and unpack its test $b$, smoothness, compact support and the oriented or nonorientable marked alternative. For the oriented case apply the first conjunct of [GE-S3-C2](GE-S3-C2.md) to the displayed orbit and the whole marked point-period space as the neighborhood of its point and period. It supplies, eventually in the downstairs chart $C^2$ neighborhood filter, a marked orbit with the three required properties using the same $b$. In the nonorientable case apply the second conjunct to the orbit on the specified cover, again taking the whole point-period space. Its filter is still on the downstairs metrics and its eventual witnesses live on the pullback of each of them. The orientability alternatives refer to the base manifold, so the chosen one is valid for all nearby metrics.

### Step 2: The same locus is a smooth neighborhood

Justification: The metric topology controlling all finite chart derivatives is finer than the metric topology controlling through order two, by antitonicity of the chart topology as a function of the order. The identity from the smooth metric space to the chart $C^2$ metric space is continuous. Transfer the eventual statement to the smooth neighborhood filter and repackage the nearby mark with the same $b$ and its smooth compact support. Since this works at every point of the locus, it is open.

## Lean correspondence

Adapt the original smooth openness step at `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Openness.lean:70–88` using the frozen pointwise chart C² persistence contract directly. Pullback continuity belongs to that contract in the nonorientable alternative.

## Open issues

- [note] Smooth openness suffices for Proposition 3.5. See GE-S3-C2 for the stronger assertion in the reference proof.

## Review log

- 2026-12-13 | reviewer: ctx_139ee486ebd4 | scope: statement | verdict: pass | campaign/reviews/density-statement-v2.md
- 2026-12-13 | reviewer: ctx_a8e9ef54f790 | scope: expansion | verdict: pass | campaign/reviews/density-expansion-dynamics-ports-v1.md
- 2026-12-13 | reviewer: ctx_b76606fdbb5e | scope: acceptance | verdict: pass | campaign/reviews/density-acceptance-v3.md
