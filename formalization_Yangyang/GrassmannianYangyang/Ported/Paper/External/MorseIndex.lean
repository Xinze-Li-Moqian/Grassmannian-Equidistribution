-- Ported from formalization/GrassmannianEquidistribution/Paper/External/MorseIndex.lean (last changed 7f9e95840, sha256 d1952ddc3ee92b990b7d5a3fd87594f52144e5087e6c7186614d044c6a020556).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Geometry.Index
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.IndexForm.Dirichlet

/-!
# Literature statement for `lem:index-criterion`

Paternain, Salo and Uhlmann, *Geometric Inverse Problems*, 2022 author
version, Definition 3.7.14 and Theorem 3.7.18, pp. 97, 99–100.
We need only positivity of the strict index, for segments of complete
unit-speed geodesics on a surface. Coordinates are taken in any parallel
orthonormal basis. Both components of a field are in the Dirichlet space.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)

open TopologicalSpace MeasureTheory BoundedContinuousFunction CovariantDerivative
open scoped InnerProductSpace Distributions

namespace External

/-- The whole vector index form on a two-dimensional segment, in a parallel
frame. The i,j coefficient is the curvature pairing in that frame. -/
def segmentIndex {Ω : Opens ℝ} (C : Fin 2 → Fin 2 → ℝ →ᵇ ℝ)
    (V : Fin 2 → W1p0 volume Ω 2) : ℝ :=
  (∑ i, ‖W1p.gradient (V i).val‖ ^ 2) -
    ∑ i, ∑ j, ⟪mulLpL (volume.restrict (Ω : Set ℝ)) 2 (C i j) (W1p.value (V i).val),
      W1p.value (V j).val⟫_ℝ

variable (B M) [T2Space M] in
/-- Sign of Ind, with the right endpoint *excluded*. No smooth compactly
supported scalar extremal, complete-line conjugacy, or stability is assumed. -/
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

end External

end GrassmannianEquidistribution
