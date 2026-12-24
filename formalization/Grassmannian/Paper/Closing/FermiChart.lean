module

public import Grassmannian.Geometry.Jacobi.ParallelNormal
public import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Exponential.Variation
import TauCeti.Geometry.Manifold.LocalDiffeomorph.Basic

/-! Local normal coordinates obtained by exponentiating the normal of
a unit-speed geodesic. The first model coordinate is normal distance. -/

@[expose] public noncomputable section

open Bundle Module Set TauCeti TauCeti.Manifold
open scoped ContDiff InnerProductSpace Manifold

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IBm" => 𝓘(ℝ, B)
local notation "P" => ℝ × ℝ
local notation "IP" => 𝓘(ℝ, P)
local notation "IR" => 𝓘(ℝ)

omit [Fact (finrank ℝ B = 2)] in
set_option backward.isDefEq.respectTransparency false in
/-- Normal and longitudinal derivatives of the normal exponential on its axis. -/
theorem mfderiv_normalExponential_axis (γ : ℝ → M) (N : ∀ t, TangentSpace IBm (γ t))
    (t : ℝ)
    (hN : ContMDiffAt IR (IBm).tangent ∞ (fun r ↦ TotalSpace.mk' B (γ r) (N r)) t) :
    let F := fun q : P ↦ exponentialVariation IBm γ N q.1 q.2
    let A := mfderiv IP IBm F (0, t)
    A (1, 0) = N t ∧ A (0, 1) = curveVelocity IBm γ t := by
  let F := fun q : P ↦ exponentialVariation IBm γ N q.1 q.2
  have hF : ContMDiffAt IP IBm ∞ F (0, t) := contMDiffAt_exponentialVariation_zero γ N hN
  have hn : HasMFDerivAt IR IP (fun q : ℝ ↦ (q, t)) 0 (ContinuousLinearMap.inl ℝ ℝ ℝ) :=
    (hasFDerivAt_id 0).prodMk (hasFDerivAt_const (c := t) (0 : ℝ)) |>.hasMFDerivAt
  have ht : HasMFDerivAt IR IP (fun q : ℝ ↦ ((0 : ℝ), q)) t
      (ContinuousLinearMap.inr ℝ ℝ ℝ) :=
    (hasFDerivAt_const (c := (0 : ℝ)) t).prodMk (hasFDerivAt_id t) |>.hasMFDerivAt
  have hn' := ((hF.mdifferentiableAt (by simp)).hasMFDerivAt.comp (0 : ℝ) hn).mfderiv
  have ht' := ((hF.mdifferentiableAt (by simp)).hasMFDerivAt.comp t ht).mfderiv
  constructor
  · have h := congrArg (fun L ↦ L (1 : ℝ)) hn'
    change mfderiv IR IBm (fun q ↦ exponentialVariation IBm γ N q t) 0 1 =
      mfderiv IP IBm F (0, t) (1, 0) at h
    exact h.symm.trans (by
      have hnorm := variationField_exponentialVariation γ N t
      simp only [variationField_apply, curveVelocity_apply] at hnorm
      exact hnorm)
  · have h := congrArg (fun L ↦ L (1 : ℝ)) ht'
    change mfderiv IR IBm (exponentialVariation IBm γ N 0) t 1 =
      mfderiv IP IBm F (0, t) (0, 1) at h
    rw [exponentialVariation_zero] at h
    exact h.symm.trans curveVelocity_apply.symm

/-- The normal exponential gives local coordinates at every point of the axis
where the normal and longitudinal tangent vectors form a basis. -/
theorem isLocalDiffeomorphAt_normalExponential (γ : ℝ → M)
    (N : ∀ t, TangentSpace IBm (γ t)) (t : ℝ)
    (hN : ContMDiff IR (IBm).tangent ∞ (fun r ↦ TotalSpace.mk' B (γ r) (N r)))
    (hframe : Function.Injective
      (fun q : P ↦ q.1 • N t + q.2 • curveVelocity IBm γ t)) :
    IsLocalDiffeomorphAt IP IBm ∞
      (fun q : P ↦ exponentialVariation IBm γ N q.1 q.2) (0, t) := by
  let A : P →L[ℝ] B :=
    mfderiv IP IBm (fun q : P ↦ exponentialVariation IBm γ N q.1 q.2) (0, t)
  obtain ⟨hn, ht⟩ := mfderiv_normalExponential_axis γ N t hN.contMDiffAt
  change A (1, 0) = N t at hn
  change A (0, 1) = curveVelocity IBm γ t at ht
  have hA (q : P) : A q = q.1 • N t + q.2 • curveVelocity IBm γ t := by
    calc
      A q = A (q.1 • ((1, 0) : P) + q.2 • ((0, 1) : P)) :=
        congrArg (fun p : P ↦ A p) (by ext <;> simp)
      _ = _ := by
        rw [map_add, map_smul, map_smul, hn, ht]
        rfl
  have hop := isOpen_setOfPred_smul_mem_expDomain (γ := γ) (V := N)
    (S := univ) isOpen_univ hN.continuous.continuousOn
  refine isLocalDiffeomorphAt_of_injective_mfderiv
    (contMDiffOn_exponentialVariation γ N (S := univ) hN.contMDiffOn) hop
    ⟨mem_univ _, by simpa only [zero_smul] using (zero_mem_expDomain (I := IBm) (γ t))⟩
    BoundarylessManifold.isInteriorPoint (by simp) ?_ ?_
  · intro x y hxy
    exact hframe ((hA x).symm.trans (hxy.trans (hA y)))
  · rw [Module.finrank_prod, Module.finrank_self, Fact.out (p := finrank ℝ B = 2)]

end Grassmannian
