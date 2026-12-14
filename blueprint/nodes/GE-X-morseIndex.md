---
id: GE-X-morseIndex
kind: theorem
status: statement-frozen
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
lean_target: GrassmannianYangyang.morseIndex
lean_module: GrassmannianYangyang.Frozen.Paper.MorseIndex
lean_fingerprint: n1:00000000a981ca77
---

# GE-X-morseIndex: PSU Def. 3.7.14 and Thm. 3.7.18 pp. 97–100

## Statement

For every closed connected smooth real surface $M$, smooth Riemannian metric $g$, complete unit-speed geodesic $\gamma:\mathbb R\to M$, real $a<b$, smooth parallel orthonormal frame $(P_0,P_1)$ along $\gamma$ on $[a,b]$, and bounded continuous functions $C_{ij}:\mathbb R\to\mathbb R$ satisfying
$$C_{ij}(s)=\langle R(P_i(s),\dot\gamma(s))\dot\gamma(s),P_j(s)\rangle_g\quad(a\le s\le b),$$
there is a time $t\in(a,b)$ conjugate to $a$ along $\gamma|_{[a,t]}$ if and only if there is a two-component Dirichlet variation $V\in H^1_0((a,b);\mathbb R)^2$ with
$$\sum_{i=0}^1\int_a^b |V_i'(s)|^2\,ds-
\sum_{i,j=0}^1\int_a^b C_{ij}(s)V_i(s)V_j(s)\,ds<0.$$

## Conventions

**Normalization.** Use the sign of the first index only. A parallel orthonormal frame converts the Dirichlet H¹ vector fields into two components on a unit-speed segment. A conjugate endpoint alone contributes no negative direction.

Checked PDF SHA-256 `58a266e9668ef2268ff14044c30f1975a029a76c8ca3e7479ef59ebebffd80e6`.

Project substitute. The manuscript uses this standard fact without citing PSU. The author PDF supplies the independent reference.

[Paternain–Salo–Uhlmann, 2022 author edition, Definition 3.7.14 p. 97 and Theorem 3.7.18 pp. 99–100](https://users.jyu.fi/~salomi/lecturenotes/GIP2D_driver.pdf#page=115)

The derivatives are weak derivatives and both endpoint traces vanish. Conjugacy means a nonzero Jacobi field vanishing at the indicated two times. The frame may have any orientation and need not contain the velocity.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-jacobi](GE-D1-jacobi.md).

## Proof

Outline. In the notation of PSU Theorem 3.7.18, “The indices $\mathrm{Ind}(\gamma)$ and $\mathrm{Ind}_0(\gamma)$ are finite, and they satisfy
$$\mathrm{Ind}(\gamma)=\sum_{t_j\in(a,b)}\dim J(\gamma|_{[a,t_j]}),\qquad
\mathrm{Ind}_0(\gamma)=\sum_{t_j\in(a,b]}\dim J(\gamma|_{[a,t_j]}).$$”
Use the first equality. Each conjugate time contributes a positive dimension. Positive index is equivalent to a negative vector, since such a vector spans a negative line. In the parallel frame covariant differentiation differentiates the coefficients, and Definition 3.7.14 gives exactly the displayed quadratic form. The cited theorem remains an external obligation.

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
- 2026-12-13 | reviewer: ctx_3014a426f9a7 | scope: statement | verdict: pass | campaign/reviews/GE-X-morseIndex-statement.md
