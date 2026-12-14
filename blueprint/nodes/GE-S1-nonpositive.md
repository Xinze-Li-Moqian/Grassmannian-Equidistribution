---
id: GE-S1-nonpositive
kind: step
status: statement-frozen
source: "paper/sections/01-introduction.tex:102-113"
package: special
statement_inputs: [GE-D1-admissible, GE-D4-chi, GE-D1-projected, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base, GE-D1-orbit, GE-D1-line, GE-D1-lines, GE-D1-law, GE-D1-normal, GE-D1-liouville]
proof_inputs: [GE-L2.2, GE-S3-project, GE-S2-liouville, GE-X-RHW, GE-X-Han]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
lean_target: GrassmannianYangyang.nonpositiveImplication
lean_module: GrassmannianYangyang.Frozen.Paper.NonpositiveImplication
lean_fingerprint: n1:0000000002fddef4
---

# GE-S1-nonpositive: Base rigidity from ergodicity in nonpositive curvature

## Statement

On a closed nonpositively curved surface of negative Euler characteristic, apply RHW ergodicity and Han uniqueness on the oriented surface. Lift when necessary and deduce the cumulative assertion.

For every such metric, P_g={m_g} and every base-equidistributed sequence is Grassmannian-equidistributed.

## Conventions

For both proposed inputs use Liouville probability and ergodicity of the ℝ-action. For every measurable B with m_g(φ_t⁻¹B △ B)=0 for each real t, require m_g(B)∈{0,1}. This is equivalent to testing exactly invariant Borel sets. Indeed the set where the forward time averages of 1_B converge to one is exactly invariant by the bounded endpoint error and agrees almost everywhere with B by Fubini on each integer time interval. Choose a Borel representative first for completed sets. No individual time map needs to be ergodic (project clarification of “ergodic” in paper/sections/01-introduction.tex:107, RHW/Han unchecked externally).

Checked Han arXiv 2611.18817v1 pp. 1–3, SHA-256 `13aad5a6e960d2a257b4fd16cd417a5dd9b8b09797d38823d02a462ecba4a3a3`, and RHW arXiv 2610.27697v2 p. 1, SHA-256 `3db6ce8c1aff0d1104b7b7420b2674c72f4b18dc8204fc92177cbf64d733f856`.

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D4-chi](GE-D4-chi.md), [GE-D1-projected](GE-D1-projected.md).

## Proof

Outline. Smoothness on a compact surface gives locally Lipschitz third derivatives. If M is orientable, choose an orientation and apply RHW on M to obtain Liouville ergodicity. Han then identifies every admissible probability with m_g. If M is nonorientable, its connected orientation double cover preserves K≤0 and doubles χ. Apply RHW and Han there to the equal-sheet lift from GE-L2.2 and push down. In both cases GE-S3-project gives the sequence conclusion.

Reference argument (paper/sections/01-introduction.tex:102–117).

~~~tex
Katok, Knieper and Weiss \cite[Conjecture~3]{KKW} asked whether
Liouville measure is the only invariant probability projecting to
normalized volume on a compact negatively curved manifold.
Han \cite[Theorem~1.1]{Han} proved this in dimension two, more
generally on connected complete oriented surfaces of finite area
with ergodic Liouville measure. No symmetry under velocity reversal
is needed in his theorem. Together with the ergodicity theorem of
Rodriguez Hertz, Rodriguez Hertz and Wu \cite[Theorem~1.1]{RHW}, this
gives uniqueness on closed surfaces of nonpositive curvature and
negative Euler characteristic, by passage to the orientation cover
when necessary. In these cases every base-equidistributed sequence
satisfies \eqref{eq:grassmannian}. Theorem~\ref{thm:rigidity} below
uses reversal symmetry, automatic for the measures associated with
tangent lines. It makes the first angular Fourier mode vanish, a
property we use in the transport equation. We make no ergodicity
assumption.
~~~

Use [GE-L2.2](GE-L2.2.md), [GE-S3-project](GE-S3-project.md), [GE-S2-liouville](GE-S2-liouville.md) for this implication. The detailed argument is located at paper/sections/01-introduction.tex:102-113.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

Propose two external children. GE-X-RHW (Thm. 1.1 p. 1) gives Liouville ergodicity for every closed connected χ<0 surface with C³⁺ᴸⁱᵖ metric and K≤0. GE-X-Han (Thm. 1.1 p. 3, (1.1) p. 2) gives equality to Liouville probability for every invariant probability projecting to normalized area on a connected complete oriented finite-area surface with ergodic Liouville law. Neither input requires reversal symmetry.

## Review log
- 2026-12-14 | reviewer: ctx_9540dcaf6b52 | scope: statement | verdict: pass | campaign/reviews/special-rigidity-statement-v1.md
