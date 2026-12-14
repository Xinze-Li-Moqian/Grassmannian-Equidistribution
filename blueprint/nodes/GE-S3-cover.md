---
id: GE-S3-cover
kind: step
status: statement-frozen
source: "§3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · paper/sections/03-conjugate-points.tex:63-66"
package: support
statement_inputs: [GE-D2-cover, GE-D1-admissible, GE-D2-index, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-flow, GE-D1-jacobi]
proof_inputs: [GE-L2.2, GE-S2-segment]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.liftSupport
lean_module: GrassmannianYangyang.Frozen.Paper.LiftSupport
lean_fingerprint: n1:00000000f28bb470
---

# GE-S3-cover: Support descent

## Statement

Local isometry lifts conjugacy, and the projected support of the lifted probability lies in the original support. Hence oriented support inclusion implies the unrestricted one.

For nonorientable M and the sheet-average lift μ̂, every lift of a conjugate direction has conjugate points and Π(supp μ̂)⊆supp μ.

## Conventions

Let μ∈P_g be an invariant, reversal-symmetric probability projecting to normalized area. In oriented charts F has constant coefficient 1 and positive coefficients twice those of μ, with no negative modes. Support is closed support in S_gM.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-cover](GE-D2-cover.md), [GE-D1-admissible](GE-D1-admissible.md), [GE-D2-index](GE-D2-index.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:63–65).

~~~tex
On a nonorientable surface, use the lift of $\mu$ from
Section~\ref{sec:measures}. Conjugate points lift by local isometry
and the image of the lifted support lies in $\supp\mu$.
~~~

Use [GE-L2.2](GE-L2.2.md), [GE-S2-segment](GE-S2-segment.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:63-66.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.OrientationLift.conjugateDirection` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Index.lean:43` at `836d63c`.
- Adapt `GrassmannianEquidistribution.OrientationLift.map_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean:66` at `836d63c`.

## Open issues

- [note] The geometric transfer and measure push are available. The support consequence is used inside the proof of Lemma 3.1.

## Review log
- 2026-12-13 | reviewer: ctx_c12f887f4da6 | scope: statement | verdict: pass | campaign/reviews/support-first-statement-v1.md
