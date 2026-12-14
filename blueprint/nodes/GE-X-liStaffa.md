---
id: GE-X-liStaffa
kind: theorem
status: statement-frozen
source: "Li–Staffa Thm. 1.1, arXiv 2205.13694v3 pp. 1–2 · paper/sections/01-introduction.tex:5-8 · paper/sections/03-conjugate-points.tex:214-215 · paper/sections/06-conclusion.tex:19-23"
package: literature
statement_inputs: [GE-D1-metric, GE-D1-curve, GE-D1-area, GE-D1-orbit, GE-D1-flow, GE-D1-base, GE-D1-sphere, GE-D1-normal]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
lean_target: GrassmannianYangyang.externalLiStaffa
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalLiStaffa
lean_fingerprint: n1:00000000141efb9a
---

# GE-X-liStaffa: Li–Staffa Thm. 1.1, arXiv 2205.13694v3 pp. 1–2

## Statement

[Li–Staffa, 2205.13694v3, Theorem 1.1, pp. 1–2](https://arxiv.org/pdf/2205.13694v3#page=1)

> “Let $M$ be a closed $2$-manifold. For a Baire-generic set of $C^\infty$ Riemannian metrics $g$ on $M$, there exists a set of closed geodesics that is equidistributed in $M$. Specifically, for every $g$ in the generic set, there exists a sequence $\{\gamma_i:S^1\to M\}$ of closed geodesics in $(M,g)$, such that for every $C^\infty$ function $f:M\to\mathbb R$ we have $\lim_{k\to\infty}\frac{\sum_{i=1}^k\int_{\gamma_i} f\,dL_g}{\sum_{i=1}^k L_g(\gamma_i)}=\frac{\int_M f\,d\mathrm{Vol}_g}{\mathrm{Vol}(M,g)}$.”

For every closed smooth 2-manifold M there is a Baire-generic subset of smooth Riemannian metrics such that for each g in this subset there is a sequence (γᵢ:S¹→M)ᵢ≥₁ of closed g-geodesics for which, simultaneously for all f∈C∞(M;ℝ), the ratio (∑_{i=1}^k ∫_{γᵢ}f dL_g)/(∑_{i=1}^k L_g(γᵢ)) tends as k→∞ to (∫_M f dVol_g)/Vol_g(M).

## Conventions

In unit-speed coordinates on ℝ/Tℤ use T=L_g(γ) and integrate over [0,T]. A change of starting phase leaves the integral unchanged. A multiple traversal contributes its multiplicity in both numerator and denominator. The first k summands correspond to indices 0,…,k−1 in zero-based notation (Theorem 1.1, pp. 1–2).

Use the C∞ topology on metrics. Baire-generic means containing a countable intersection of open dense sets. A closed geodesic is a nonconstant periodic geodesic, with length and integrals taken along its parametrization. The denominator sums lengths. No orientation, curvature or prime-orbit restriction is stated.

**Project application outside the stub.** Choose unit-speed parametrizations retaining full lengths as marked periods. Extend the test class by uniform approximation on compact M since the normalized measures all have mass one. The assertion concerns cumulative base integrals only.

Checked PDF SHA-256 `1392b9e97f480fc1a4c4f31b7a71e55744f62536042e60f4d9a89748802a980b`.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-curve](GE-D1-curve.md), [GE-D1-area](GE-D1-area.md).

## Proof

Outline. Keep this theorem as a separate open literature obligation. Check the cited scope and its precise application independently.

## Lean correspondence

Registered external obligation. The strict predicate is a definition. Its external witness is unproved.

Registered signature, with proof omitted.

```lean
open GrassmannianEquidistribution Bundle Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
namespace ExternalInputs
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
  [MeasurableSpace M] [BorelSpace M]
variable (B M) in
theorem liStaffa : External.LiStaffa B M
```

Predicate body in its original local context.

```lean
def LiStaffa : Prop :=
  finrank ℝ B = 2 →
  ∀ᶠ g in residual (SmoothMetric B M),
    ∃ (c : ℕ → ℝ → M) (ℓ : ℕ → ℝ), (∀ j, g.IsClosedGeodesic (c j) (ℓ j)) ∧
      ∀ F : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯,
        Tendsto (fun n ↦ (∑ j ∈ range (n+1), ∫ t in (0 : ℝ)..ℓ j, F (c j t)) /
          (∑ j ∈ range (n+1), ℓ j)) atTop (𝓝 (⨍ x, F x ∂(g.area : Measure M)))
```

- Adapt `ExternalInputs.liStaffa` from `formalization/ExternalInputs/LiStaffa.lean:27` at `836d63c`.
- Import `GrassmannianEquidistribution.External.LiStaffa` from `formalization/GrassmannianEquidistribution/Paper/External/LiStaffa.lean:34` at `836d63c`.

## Open issues

None concerning the cited statement. The project application remains to be verified separately.

## Review log
- 2026-12-13 | reviewer: ctx_1a861a7d3a9e | scope: statement | verdict: pass | campaign/reviews/literature-eight-statement-v1.md
