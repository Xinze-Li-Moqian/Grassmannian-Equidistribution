---
id: GE-X-whitneyEmbedding
kind: theorem
status: statement-frozen
source: "Whitney §8 Thm. 1 p. 654 · paper/sections/03-conjugate-points.tex:306-313"
package: literature
statement_inputs: [GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
lean_target: GrassmannianYangyang.externalWhitneyEmbedding
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalWhitneyEmbedding
lean_fingerprint: n1:00000000281c72ed
---

# GE-X-whitneyEmbedding: Whitney §8 Thm. 1 p. 654

## Statement

[Whitney, Annals 37 (1936), §8, Theorem 1, p. 654](https://people.math.osu.edu/davis.12/courses/6701/whitney36.pdf#page=11)

“Any $C^r$-$m$-manifold ($r\ge1$ finite or infinite) is $C^r$-homeomorphic with an analytic manifold in Euclidean space $E_{2m+1}$.”

For every integer m≥0 and every r∈{1,2,…,∞}, each Cʳ manifold M of dimension m admits a real-analytic embedded m-manifold N⊂ℝ^(2m+1) and a bijection M→N of class Cʳ with inverse of class Cʳ.

## Conventions

Whitney §§1–3 pp. 646–649 and §8 Theorem 1 p. 654. Use Hausdorff manifolds with countable coordinate covers by open balls, without boundary. The term Cʳ-homeomorphic means the two atlases agree up to Cʳ coordinate changes in both directions after identifying corresponding points. The image is a regular analytic submanifold. Analyticity is a property of N with its embedded charts.

**Project application outside the stub.** Set m=2, r=∞. Transfer the analytic atlas to M via the smooth diffeomorphism, then use the inclusion into ℝ⁵. Compactness of the image follows separately when M is compact.

Checked PDF SHA-256 `6f8eae8b909c1f4499c4c1295d70bd103ed413b3ea3ff21fff3aac7ec83ef94d`.

See [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Keep this theorem as a separate open literature obligation. Check the cited scope and its precise application independently.

## Lean correspondence

Registered external obligation. The strict predicate is a definition. Its external witness is unproved.

Registered signature, with proof omitted.

```lean
open Bundle Set TauCeti Module Function
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty TauCeti.ManifoldWeakWhitney
open GrassmannianEquidistribution
namespace ExternalInputs
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
local notation "IB" => 𝓘(ℝ,B)
local notation "H₅" => EuclideanSpace ℝ (Fin 5)
local notation "I₅" => 𝓘(ℝ,H₅)
variable [CompactSpace M] [T2Space M] [SecondCountableTopology M]
variable (B M) [IsManifold 𝓘(ℝ,B) ∞ M] in
theorem whitneyEmbedding : External.WhitneyEmbedding B M
```

Predicate body in its original local context.

```lean
def External.WhitneyEmbedding [IsManifold 𝓘(ℝ,B) ∞ M] : Prop :=
  finrank ℝ B = 2 →
  ∃ (N : Type v) (_ : TopologicalSpace N) (_ : ChartedSpace B N)
    (_ : IsManifold IB ω N) (_ : M ≃ₘ^∞⟮IB,IB⟯ N) (ι : N → H₅),
    Topology.IsEmbedding ι ∧ ContMDiff IB I₅ ω ι ∧ ∀ x, Injective (mfderiv IB I₅ ι x)
```

- Adapt `ExternalInputs.whitneyEmbedding` from `formalization/ExternalInputs/Whitney.lean:42` at `836d63c`.
- Import `GrassmannianEquidistribution.External.WhitneyEmbedding` from `formalization/GrassmannianEquidistribution/Paper/External/Whitney.lean:33` at `836d63c`.

## Open issues

None concerning the cited statement. The project application remains to be verified separately.

## Review log
- 2026-12-13 | reviewer: ctx_1a861a7d3a9e | scope: statement | verdict: pass | campaign/reviews/literature-eight-statement-v1.md
