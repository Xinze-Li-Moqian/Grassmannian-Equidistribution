---
id: GE-X-morseIndex
kind: theorem
status: scaffold
source: "PSU Def. 3.7.14 and Thm. 3.7.18 pp. 97–100 · paper/sections/02-preliminaries.tex:50-55 · overleaf/sections/02-preliminaries.tex:90-97"
package: literature
statement_inputs: [GE-D1-metric, GE-D1-jacobi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
external: true
---

# GE-X-morseIndex: PSU Def. 3.7.14 and Thm. 3.7.18 pp. 97–100

## Statement

[Paternain–Salo–Uhlmann, 2022 author edition, Definition 3.7.14 p. 97 and Theorem 3.7.18 pp. 99–100](https://users.jyu.fi/~salomi/lecturenotes/GIP2D_driver.pdf#page=115)

For a geodesic segment on $[a,b]$ the conjugate times $a<t_j\le b$ to $a$ are finite in number. Writing $m_j$ for the dimension of Jacobi fields vanishing at $a,t_j$, the index is $\sum_{t_j<b}m_j$ and the nonpositive index is $\sum_{t_j\le b}m_j$.

Sign of the two-component Dirichlet segment index with conjugate times strictly before the endpoint.

## Conventions

**Normalization.** Use the sign of the first index only. A parallel orthonormal frame converts the Dirichlet H¹ vector fields into two components on a unit-speed segment. A conjugate endpoint alone contributes no negative direction.

Checked PDF SHA-256 `58a266e9668ef2268ff14044c30f1975a029a76c8ca3e7479ef59ebebffd80e6`.

Project substitute. The manuscript uses this standard fact without citing PSU. The author PDF supplies the independent reference.

Use exactly the registered binders and strict predicate below. The file header gives the cited edition and specialization.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-jacobi](GE-D1-jacobi.md).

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
variable (B M) in
theorem morseIndex : External.MorseIndex B M
```

Predicate body in its original local context.

```lean
def MorseIndex : Prop :=
  Module.finrank ℝ B = 2 → ∀ g : SmoothMetric B M,
  letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  ∀ γ : ℝ → M, IsGeodesicCurve IB γ → (∀ t, ‖curveVelocity IB γ t‖ = 1) →
  ∀ a b : ℝ, a < b →
  ∀ P : Fin 2 → ∀ t, TangentSpace IB (γ t),
    (∀ i, ∀ t ∈ Icc a b, ContMDiffAt 𝓘(ℝ) (IB).tangent ∞
      (fun u ↦ TotalSpace.mk' B (γ u) (P i u)) t ∧
      alongCurve (leviCivitaConnection IB M) γ (P i) t = 0) →
    (∀ t ∈ Icc a b, Orthonormal ℝ (fun i ↦ P i t)) →
  ∀ C : Fin 2 → Fin 2 → ℝ →ᵇ ℝ, (∀ i j, ∀ t ∈ Icc a b,
    C i j t = ⟪(leviCivitaConnection IB M).curvatureTensor (γ t)
      (P i t) (curveVelocity IB γ t) (curveVelocity IB γ t), P j t⟫_ℝ) →
    ((∃ t ∈ Ioo a b, IsConjugateOn IB γ (Icc a t) a t) ↔
      ∃ V : Fin 2 → W1p0 volume (⟨Ioo a b,isOpen_Ioo⟩ : Opens ℝ) 2, segmentIndex C V < 0)
```

- Adapt `ExternalInputs.morseIndex` from `formalization/ExternalInputs/MorseIndex.lean:30` at `836d63c`.
- Import `GrassmannianEquidistribution.External.MorseIndex` from `formalization/GrassmannianEquidistribution/Paper/External/MorseIndex.lean:44` at `836d63c`.

## Open issues



## Review log
