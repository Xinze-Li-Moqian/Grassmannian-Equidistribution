---
id: GE-S1-nonpositive
kind: step
status: accepted
source: "paper/sections/01-introduction.tex:102-113"
package: special
statement_inputs: [GE-D1-admissible, GE-D4-chi, GE-D1-projected, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base, GE-D1-orbit, GE-D1-line, GE-D1-lines, GE-D1-law, GE-D1-normal, GE-D1-liouville]
proof_inputs: [GE-L2.2, GE-S3-project, GE-S2-liouville, GE-X-RHW, GE-X-Han, GE-D1-area, GE-D1-reverse, GE-D1-sym, GE-D2-cover]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
lean_target: GrassmannianYangyang.nonpositiveImplication
lean_module: GrassmannianYangyang.Frozen.Paper.NonpositiveImplication
lean_fingerprint: n1:0000000002fddef4
provider_target: GrassmannianYangyang.Provider.nonpositiveImplication
provider_module: GrassmannianYangyang.Provider.Paper.NonpositiveImplication
layer: paper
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

Outline. Prove uniqueness for an oriented metric, descend that equality when necessary, and only then apply the sequence implication (paper/sections/01-introduction.tex:102–113).

### Step 1: Supply ergodicity on the oriented surface

Justification: First suppose the surface admits an orientation and choose one, $o$. Compactness gives completeness and finite area. Smoothness implies the regularity required in Rodriguez Hertz–Rodriguez Hertz–Wu, Theorem 1.1, since on relatively compact coordinate balls bounded fourth derivatives give locally Lipschitz third derivatives. On a surface the Gaussian curvature is half the scalar curvature, hence nonpositive. Apply [GE-X-RHW](GE-X-RHW.md) with the given negative Euler characteristic and scalar curvature inequality. Its conclusion for every measurable set preserved by inverse image under all time maps is exactly the ergodicity argument of [GE-X-Han](GE-X-Han.md). Both use the same normalized Liouville law. No choice of an ergodic individual time or change from exact to almost-everywhere invariance is needed.

### Step 2: Identify the admissible set on this surface

Justification: For any member $μ$, unfold admissibility. Supply its flowInvariant field at all real times and its areaProjection field to Han's Theorem 1.1 with $o$ and Step 1. These give precisely (1.1) in Han, so $μ=m_g$. The reversal field imposes an additional constraint that this implication need not use. Conversely [GE-S2-liouville](GE-S2-liouville.md) gives membership of $m_g$ itself. By extensionality the admissible set is the singleton.

### Step 3: Descend in the nonorientable case

Justification: Use the orientation double cover with the pullback metric of [GE-L2.2](GE-L2.2.md). It is nonempty since a basis at any base point gives a local orientation. The tautological choice gives an orientation upstairs. The sheets of a finite evenly covered atlas give a countable basis, and finitely many compact subpatches covering the base lift to pairs of compact sets, giving compactness. Distinct points separate by base neighborhoods or by sheets. Each connected component is open by local path connectivity and closed, so its image is open and compact, hence the entire base. Disconnection would therefore give two one-sheeted components, each furnishing a continuous orientation downstairs. This proves connectedness.

Equip the cover with its Borel structure. Lift a finite triangulation, subdivided into evenly covered patches. Each open cell has exactly two lifts, so the alternating cell count gives twice the negative Euler characteristic. In lifted charts the metric coefficients agree with those downstairs, hence so does scalar curvature at corresponding points. Apply Steps 1–2 on this cover. The last implication of GE-L2.2 now gives exactly the singleton equality downstairs.

### Step 4: Project the original sequence

Justification: Retain the equality from Step 2 or Step 3 as the first conjunct. Given any sequence and its stated base limit, apply [GE-S3-project](GE-S3-project.md) with this equality, sequence and convergence. Its second conjunct gives the required line limit with the same periods and ordering. This uses the projection argument of GrassmannianEquidistribution.projectedEquidistributed_of_unique_admissible at the original metric.

## Lean correspondence

For an oriented surface, the provider supplies the exact invariant-set ergodicity of `GrassmannianYangyang.externalRHW` to `GrassmannianYangyang.externalHan`. An admissible probability gives the required flow and base-marginal identities. The reverse inclusion follows from `GrassmannianYangyang.liouvilleMemAdmissible`.

Without an orientation, the connected orientation cover carries a canonical one. The covering doubles Euler characteristic, using the finite-fibre Euler formula after lifting the target to the cover's universe. The pullback scalar-curvature identity preserves the curvature inequality at each point. The final implication of `GrassmannianYangyang.orientationDoubleCover` descends uniqueness for the cover metric.

The provider applies the line-projection conclusion of `GrassmannianYangyang.projectUnique` to the original sequence and base limit. This is the fixed-metric projection step developed in the original library at formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Equidistribution.lean:27–40.

## Open issues

- [filled] The proof uses the frozen cited interfaces [GE-X-RHW](GE-X-RHW.md) and [GE-X-Han](GE-X-Han.md) for ergodicity and uniqueness, respectively.

## Review log
- 2026-12-14 | reviewer: ctx_9540dcaf6b52 | scope: statement | verdict: pass | campaign/reviews/special-rigidity-statement-v1.md
- 2026-12-14 | reviewer: ctx_6ebe638ff15a | scope: expansion | verdict: pass | campaign/reviews/special-research-expansion-v1.md
- 2026-12-14 | reviewer: ctx_21857b571dcd | scope: acceptance | verdict: pass | campaign/reviews/special-nonpositive-acceptance-v1.md
