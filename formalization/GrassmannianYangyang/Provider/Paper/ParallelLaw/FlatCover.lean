module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import TauCeti.Geometry.Manifold.Orientation.Basic
public import TauCeti.Geometry.Manifold.Riemannian.Isometry.Local
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import GrassmannianYangyang.Provider.Paper.ParallelLaw.DeckTranslations
import GrassmannianYangyang.Provider.Paper.ParallelLaw.FlatExponential
import TauCeti.AlgebraicTopology.UniversalCover.Action
import TauCeti.Geometry.Manifold.Orientation.Pullback
import TauCeti.Geometry.Manifold.Riemannian.Covering.Deck
import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.HopfRinow
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Distance
import TauCeti.Geometry.Manifold.Topology
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Polarization

@[expose] public noncomputable section

open Bundle CovariantDerivative Function Module TauCeti TauCeti.Manifold
open scoped ContDiff InnerProductSpace Manifold TauCeti.MetricCInfty

namespace GrassmannianYangyang.Provider.ParallelLaw

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [ConnectedSpace M]

local notation "I" => 𝓘(ℝ, B)
local notation "IC" => 𝓘(ℝ, ℂ)

private def linearRiemannianIsometry {E F : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F] (L : E ≃ₗᵢ[ℝ] F) :
    RiemannianIsometry 𝓘(ℝ, E) 𝓘(ℝ, F) E F where
  toDiffeomorph := L.toContinuousLinearEquiv.toDiffeomorph
  inner_mfderiv' x v w := by
    have hD : mfderiv 𝓘(ℝ, E) 𝓘(ℝ, F) L x =
        (L.toContinuousLinearEquiv : E →L[ℝ] F) :=
      L.toContinuousLinearEquiv.toContinuousLinearMap.hasFDerivAt.hasMFDerivAt.mfderiv
    change ⟪mfderiv 𝓘(ℝ, E) 𝓘(ℝ, F) L x v, mfderiv 𝓘(ℝ, E) 𝓘(ℝ, F) L x w⟫_ℝ = _
    rw [hD]
    exact L.inner_map_map v w

/-- A flat oriented closed surface has a Euclidean covering whose fibres respect translations. -/
theorem existsFlatCover (g : SmoothMetric B M) (x₀ : M)
    (ho : Orientable I M) (hk : ∀ x, g.scalarCurvature x = 0) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
    ∃ q : ℂ → M, IsCoveringMap q ∧ Surjective q ∧ IsLocalRiemannianIsometry IC I q ∧
      ∀ {x y : ℂ}, q x = q y → ∀ a : ℂ, q (x + a) = q (y + a) := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let : IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x) :=
    Bundle.instIsContMDiffRiemannianBundle g
  let := (I).locallyPathConnectedSpace_of_chartedSpace M
  let := (I).semilocallySimplyConnectedSpace M
  let : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let U := UniversalCover x₀
  let Γ := FundamentalGroup M x₀
  let p : U → M := UniversalCover.proj
  let u₀ : U := UniversalCover.basepointLift x₀
  let lift := g.universalCover x₀
  let : RiemannianBundle (fun x : U ↦ TangentSpace I x) := ⟨lift.toRiemannianMetric⟩
  let : IsContMDiffRiemannianBundle I ∞ B (fun x : U ↦ TangentSpace I x) :=
    Bundle.instIsContMDiffRiemannianBundle lift
  let : LocallyCompactSpace U := Manifold.locallyCompact_of_finiteDimensional I
  let : IsContinuousRiemannianBundle B (fun x : U ↦ TangentSpace I x) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle (IB := I) (n := ∞) (F := B)
      (V := fun x : U ↦ TangentSpace I x)
  let : MetricSpace U := TauCeti.MetricSpace.ofRiemannianMetric I U
  let : CompleteSpace U := g.completeSpace_universalCover x₀
    (isGeodesicallyCompleteAt_of_compactSpace x₀)
  let cov := leviCivitaConnection I U
  have hzero (x : U) : cov.scalarCurvature x = 0 := by
    rw [← lift.scalarCurvature_eq_scalarCurvature_leviCivitaConnection rfl,
      g.scalarCurvature_universalCover, hk]
  have hdim : finrank ℝ B = 2 := Fact.out
  have hK : cov.HasConstantSectionalCurvature (isMetricCompatible_leviCivitaConnection I) 0 := by
    rw [hasConstantSectionalCurvature_iff]
    intro x
    have hsc := cov.hasSectionalCurvatureAt_scalarCurvature_div_two
      (isMetricCompatible_leviCivitaConnection I) (x := x) hdim
    simpa only [hzero, zero_div] using hsc
  let L : ℂ ≃ₗᵢ[ℝ] TangentSpace I u₀ := Complex.isometryOfOrthonormal
    ((stdOrthonormalBasis ℝ (TangentSpace I u₀)).reindex
      (finCongr ((TauCeti.finrank_tangentSpace u₀).trans hdim)))
  let F : RiemannianIsometry IC I ℂ U :=
    (linearRiemannianIsometry L).trans (flatExponential u₀ hK)
  let hp : IsQuotientCoveringMap p Γ := UniversalCover.isQuotientCoveringMap
  have hpI : IsLocalRiemannianIsometry I I p := g.isLocalRiemannianIsometry_universalCoverProj x₀
  let q := p ∘ F
  have hq : IsLocalRiemannianIsometry IC I q := hpI.comp F.isLocalRiemannianIsometry
  obtain ⟨o⟩ := ho.nonempty_orientation
  have hq1 : ContMDiff IC I 1 q := hq.contMDiff.of_le (by simp)
  have hidx : Fintype.card (Fin (finrank ℝ B)) = finrank ℝ ℂ := by
    rw [Fintype.card_fin, hdim, Complex.finrank_real_complex]
  let oq := o.pullback hq1 hq.isInvertible_mfderiv hidx
  have hpres (z : ℂ) : Manifold.Orientation.IsOrientationPreservingAt oq o q z :=
    o.isOrientationPreservingAt_pullback hq1 hq.isInvertible_mfderiv hidx z
  have hdeck (a : Γ) (z : ℂ) :
      F.symm (a • F z) = z + F.symm (a • F 0) := by
    let A := (F.trans (hp.deckIsometry hpI a)).trans F.symm
    let f : ℂ ≃ᵢ ℂ := A
    have hf (w : ℂ) : f w = F.symm (a • F w) := by
      change A w = _
      simp [A, RiemannianIsometry.trans_apply]
    have hcomp : q ∘ f = q := by
      funext z
      change p (F (f z)) = p (F z)
      rw [hf, F.apply_symm_apply]
      exact UniversalCover.proj_smul a (F z)
    have hpresf : Manifold.Orientation.IsOrientationPreservingAt oq oq f 0 :=
      (hpres (f 0)).of_comp (hcomp.symm ▸ hpres 0)
        (A.toDiffeomorph.mdifferentiable (by simp) 0)
    have hfixed (z : ℂ) (hz : f z = z) (w : ℂ) : f w = w := by
      have h := congrArg F hz
      rw [hf, F.apply_symm_apply] at h
      let := hp.isCancelSMul
      have ha : a = 1 := IsCancelSMul.right_cancel a 1 (F z) (by simpa using h)
      rw [hf, ha, one_smul, F.symm_apply_apply]
    simpa only [hf] using isometry_eq_add_of_preserving oq f hpresf hfixed z
  refine ⟨q, hp.isCoveringMap.comp_homeomorph F.toDiffeomorph.toHomeomorph,
    hp.surjective.comp F.surjective, hq, ?_⟩
  intro x y he a
  obtain ⟨b, hb⟩ := hp.apply_eq_iff_mem_orbit.mp he
  change b • F y = F x at hb
  have hx : y + F.symm (b • F 0) = x :=
    (hdeck b y).symm.trans (by rw [hb, F.symm_apply_apply])
  rw [← hx, add_right_comm, ← hdeck b (y + a)]
  change p (F (F.symm (b • F (y + a)))) = p (F (y + a))
  rw [F.apply_symm_apply]
  exact UniversalCover.proj_smul b (F (y + a))

end GrassmannianYangyang.Provider.ParallelLaw
