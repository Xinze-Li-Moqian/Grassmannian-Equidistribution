---
id: GE-X-whitneyApproximation
kind: theorem
status: statement-frozen
source: "Whitney §8 Thm. 2(a),(d) p. 654 · paper/sections/03-conjugate-points.tex:318-322"
package: literature
statement_inputs: [GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
lean_target: GrassmannianYangyang.externalWhitneyApproximation
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalWhitneyApproximation
lean_fingerprint: n1:0000000040b3acd3
---

# GE-X-whitneyApproximation: Whitney §8 Thm. 2(a),(d) p. 654

## Statement

[Whitney, Annals 37 (1936), §8, Theorem 2(a),(d), p. 654](https://people.math.osu.edu/davis.12/courses/6701/whitney36.pdf#page=11)

> “Let $M$ and $N$ be analytic $m$- and $n$-manifolds in Euclidean spaces $E_\mu$ and $E_\nu$ respectively. Let $f$ be a $C^r$-map of $M$ into $N$ ($r\ge0$ finite). Let $\eta$ be a positive continuous function in $M$. Then there is a $C^r$-map $F$ of $M$ into $N$ with the following properties: (a) $F$ approximates $(f,M,r,\eta)$. […] (d) $F$ is analytic.”

Let M⊂ℝ^μ and N⊂ℝ^ν be real-analytic embedded manifolds of dimensions m,n with admissible coordinate systems. For every finite integer r≥0, every Cʳ map f:M→N and every continuous η:M→(0,∞), there exists a real-analytic map F:M→N approximating (f,M,r,η) in the sense of §6.

## Conventions

Whitney §§5–6 pp. 651–652 and §8 Theorem 2(a),(d) p. 654. The coordinate parametrizations extend with the required regularity across their closed parameter balls and only finitely many chart images meet any compact set. For every domain chart θᵢ and every p=θᵢ(x) there is a target chart χⱼ containing both images such that for every multi-index α with |α|≤r the Euclidean norm of D^α(χⱼ⁻¹∘F∘θᵢ)(x)−D^α(χⱼ⁻¹∘f∘θᵢ)(x) is strictly below η(p). Include order zero.

**Project application outside the stub.** For a compact analytic source and Euclidean target use coordinate charts on a neighborhood of the compact range with compatible linear coordinates. Pass from finitely many local derivative bounds to the prescribed smooth neighborhood by choosing a sufficiently large finite r and small tolerance. Derive any metric, positivity and pullback assertions separately.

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
variable (B M) [IsManifold 𝓘(ℝ,B) ω M] in
theorem whitneyApproximation : External.WhitneyApproximation B M
```

Predicate body in its original local context.

```lean
def External.WhitneyApproximation [IsManifold 𝓘(ℝ,B) ω M] : Prop :=
  ∀ ι : M → H₅, Topology.IsEmbedding ι → ContMDiff IB I₅ ω ι →
    (∀ x, Injective (mfderiv IB I₅ ι x)) →
    ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
      (r : ℕ) (f : C^r⟮IB,M; 𝓘(ℝ,E),E⟯) (U : Set C^r⟮IB,M; 𝓘(ℝ,E),E⟯),
      IsOpen U → f ∈ U → ∃ g ∈ U, ContMDiff IB 𝓘(ℝ,E) ω (g : C^r⟮IB,M; 𝓘(ℝ,E),E⟯)
```

- Adapt `ExternalInputs.whitneyApproximation` from `formalization/ExternalInputs/Whitney.lean:45` at `836d63c`.
- Import `GrassmannianEquidistribution.External.WhitneyApproximation` from `formalization/GrassmannianEquidistribution/Paper/External/Whitney.lean:43` at `836d63c`.

## Open issues

None concerning the cited statement. The project application remains to be verified separately.

## Review log
- 2026-12-13 | reviewer: ctx_1a861a7d3a9e | scope: statement | verdict: pass | campaign/reviews/literature-eight-statement-v1.md
