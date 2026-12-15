module

public import GrassmannianPorted.Paper.External.Liouville
public import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Volume
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import TauCeti.Geometry.Symplectic.Cotangent.Bundle.GeodesicSpray
import TauCeti.Geometry.Symplectic.Cotangent.Bundle.Hyperregular
import TauCeti.Geometry.Symplectic.Cotangent.Bundle.Legendre.Metric
import TauCeti.Geometry.Symplectic.Manifold.LiouvilleMeasure
import TauCeti.Topology.FiberBundle.Countable

/-!
# Symplectic Cartan-Liouville measure on the tangent bundle of a surface

On a smooth Riemannian surface `(M, g)` modelled on a two-dimensional real inner product space `B`,
we construct the symplectic Liouville measure `cartanLiouvilleMeasure` of the kinetic mechanical
Lagrangian `L(v) = ½ ‖v‖_g²` on `TM = TangentBundle 𝓘(ℝ, B) M`, show that the geodesic spray flow
preserves it (`sprayFlow_measurePreserving_cartanLiouville`), and prove its fibrewise Lebesgue
disintegration over the Riemannian area measure (`lintegral_cartanLiouville_eq_riemannianVolume`).
-/

public noncomputable section

open Bundle FiberBundle Filter MeasureTheory Module Real Set TauCeti TauCeti.Manifold
open scoped ContDiff ENNReal InnerProductSpace Manifold Matrix Topology

namespace GrassmannianYangyang.Library.Dynamics

universe u v

local notation "E2" => EuclideanSpace ℝ (Fin 2)

section LinearModel

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]

private def basisB : Basis (Fin 2) ℝ B :=
  (Module.finBasis ℝ B).reindex (finCongr (Fact.out : finrank ℝ B = 2))

private def equivB : B ≃L[ℝ] E2 :=
  ((basisB (B := B)).equivFun.trans
    (EuclideanSpace.equiv (Fin 2) ℝ).symm.toLinearEquiv).toContinuousLinearEquiv

private def equivDual : (B →L[ℝ] ℝ) ≃L[ℝ] E2 :=
  ({ toFun := fun α ↦ (EuclideanSpace.equiv (Fin 2) ℝ).symm (fun i ↦ α (basisB i))
     invFun := fun p ↦ (∑ i : Fin 2, p i • (basisB (B := B)).coord i).toContinuousLinearMap
     map_add' := fun α β ↦ by ext i; simp
     map_smul' := fun c α ↦ by ext i; simp
     left_inv := fun α ↦ by
       ext v
       conv_rhs => rw [← (basisB (B := B)).sum_repr v, map_sum]
       simp only [LinearMap.coe_toContinuousLinearMap', LinearMap.sum_apply, LinearMap.smul_apply,
         Basis.coord_apply, smul_eq_mul, map_smul]
       refine Finset.sum_congr rfl fun i _ ↦ ?_
       simp [mul_comm]
     right_inv := fun p ↦ by
       ext i
       simp only [LinearMap.coe_toContinuousLinearMap', LinearMap.sum_apply, LinearMap.smul_apply,
         Basis.coord_apply, Basis.repr_self, smul_eq_mul, Finsupp.single_apply, mul_ite, mul_one,
         mul_zero]
       change (∑ x : Fin 2, if i = x then p x else 0) = p i
       rw [Finset.sum_ite_eq]
       simp } : (B →L[ℝ] ℝ) ≃ₗ[ℝ] E2).toContinuousLinearEquiv

private def equivCotangent : (B × (B →L[ℝ] ℝ)) ≃L[ℝ] (E2 × E2) :=
  (equivB (B := B)).prodCongr (equivDual (B := B))

private lemma equivB_apply (v : B) (i : Fin 2) :
    (equivB (B := B) v) i = (basisB (B := B)).repr v i := rfl

private lemma equivDual_apply (α : B →L[ℝ] ℝ) (i : Fin 2) :
    (equivDual (B := B) α) i = α (basisB i) := rfl

private lemma finrank_prod_eq_four : Fact (finrank ℝ (B × B) = 2 * 2) :=
  ⟨by rw [finrank_prod, Fact.out (p := finrank ℝ B = 2)]⟩

private lemma finrank_cotangent_eq_four : Fact (finrank ℝ (B × (B →L[ℝ] ℝ)) = 2 * 2) :=
  ⟨by
    have hdual : finrank ℝ (B →L[ℝ] ℝ) = 2 := by
      rw [(equivDual (B := B)).toLinearEquiv.finrank_eq, finrank_euclideanSpace_fin]
    rw [finrank_prod, hdual, Fact.out (p := finrank ℝ B = 2)]⟩

private lemma stdSymplecticForm_equivCotangent (u v : B × (B →L[ℝ] ℝ)) :
    stdSymplecticForm (equivCotangent u) (equivCotangent v) =
      strongDualCotangentSymplecticForm u v := by
  rw [stdSymplecticForm_apply, strongDualCotangentSymplecticForm_apply]
  have h1 : ⟪equivB u.1, equivDual v.2⟫_ℝ = v.2 u.1 := by
    rw [EuclideanSpace.inner_eq_star_dotProduct]
    conv_rhs => rw [← (basisB (B := B)).sum_repr u.1, map_sum]
    simp [dotProduct, equivB_apply, equivDual_apply, mul_comm]
  have h2 : ⟪equivDual u.2, equivB v.1⟫_ℝ = u.2 v.1 := by
    rw [EuclideanSpace.inner_eq_star_dotProduct]
    conv_rhs => rw [← (basisB (B := B)).sum_repr v.1, map_sum]
    simp [dotProduct, equivB_apply, equivDual_apply]
  change ⟪equivB u.1, equivDual v.2⟫_ℝ - ⟪equivDual u.2, equivB v.1⟫_ℝ = v.2 u.1 - u.2 v.1
  rw [h1, h2]

private lemma map_addHaar_equivB [MeasurableSpace B] [BorelSpace B] :
    Measure.map (equivB (B := B)) (Module.finBasis ℝ B).addHaar = (volume : Measure E2) := by
  set e := finCongr (Fact.out : finrank ℝ B = 2)
  have hb : (Module.finBasis ℝ B).map (equivB (B := B)).toLinearEquiv =
      (EuclideanSpace.basisFun (Fin 2) ℝ).toBasis.reindex e.symm := by
    ext i j
    simp only [Basis.map_apply, ContinuousLinearEquiv.coe_toLinearEquiv, Basis.reindex_apply,
      OrthonormalBasis.coe_toBasis, EuclideanSpace.basisFun_apply]
    change (basisB (B := B)).repr (Module.finBasis ℝ B i) j = _
    have hi : Module.finBasis ℝ B i = basisB (B := B) (e i) := by
      simp [basisB, e]
    rw [hi, Basis.repr_self, Finsupp.single_apply]
    simp [EuclideanSpace.single, PiLp.single_apply, eq_comm]
  rw [Module.Basis.map_addHaar, hb, Module.Basis.addHaar_reindex,
    OrthonormalBasis.addHaar_eq_volume]

end LinearModel

section SymplecticDisintegration

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M]

private abbrev kineticMetric [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] :
    ContMDiffNondegenerateMetric (I := 𝓘(ℝ, B)) (M := M) :=
  ContMDiffNondegenerateMetric.ofRiemannianBundle 𝓘(ℝ, B) M

private abbrev kineticLagrangian [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] :
    TangentBundle 𝓘(ℝ, B) M → ℝ :=
  mechanicalLagrangian (kineticMetric (B := B) (M := M)) 0

private def cartanForm [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] :
    SmoothTwoForm 𝓘(ℝ, B).tangent (TangentBundle 𝓘(ℝ, B) M) :=
  cartanTwoForm (kineticLagrangian (B := B) (M := M))
    (kineticMetric (B := B) (M := M)).contMDiff_mechanicalLagrangian_zero

/-- The symplectic Liouville measure on `TM` induced by the Cartan two-form of the kinetic
mechanical Lagrangian `L(v) = ½ ‖v‖_g²`. -/
def cartanLiouvilleMeasure
    [MeasurableSpace (TangentBundle 𝓘(ℝ, B) M)] [BorelSpace (TangentBundle 𝓘(ℝ, B) M)]
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] :
    Measure (TangentBundle 𝓘(ℝ, B) M) :=
  haveI : Fact (finrank ℝ (B × B) = 2 * 2) := finrank_prod_eq_four
  (cartanForm (B := B) (M := M)).liouvilleMeasure 2

/-! ### Step 1: Symplectic Liouville invariance of `UnitTangent.sprayFlow` -/

/-- The geodesic spray flow on `TM` preserves `cartanLiouvilleMeasure`. -/
theorem sprayFlow_measurePreserving_cartanLiouville
    [MeasurableSpace (TangentBundle 𝓘(ℝ, B) M)] [BorelSpace (TangentBundle 𝓘(ℝ, B) M)]
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    (t : ℝ) :
    MeasurePreserving (GrassmannianEquidistribution.UnitTangent.sprayFlow 𝓘(ℝ, B) M t)
      (cartanLiouvilleMeasure (B := B) (M := M))
      (cartanLiouvilleMeasure (B := B) (M := M)) := by
  have _ : Fact (finrank ℝ (B × B) = 2 * 2) := finrank_prod_eq_four
  have hω : (cartanForm (B := B) (M := M)).IsSymplectic :=
    ((kineticMetric (B := B) (M := M)).isHyperregularLagrangian_mechanicalLagrangian
      0).isRegularLagrangian.isSymplectic_cartanTwoForm _
  have hE : ContMDiff 𝓘(ℝ, B).tangent 𝓘(ℝ) ∞
      (lagrangianEnergy (kineticLagrangian (B := B) (M := M))) :=
    contMDiff_lagrangianEnergy
      (kineticMetric (B := B) (M := M)).contMDiff_mechanicalLagrangian_zero (by simp)
  have hham : (cartanForm (B := B) (M := M)).hamiltonianVectorField
      (lagrangianEnergy (kineticLagrangian (B := B) (M := M))) = geodesicSpray 𝓘(ℝ, B) M :=
    hamiltonianVectorField_lagrangianEnergy_eq_geodesicSpray
  have hc : IsCompleteVectorField ((cartanForm (B := B) (M := M)).hamiltonianVectorField
      (lagrangianEnergy (kineticLagrangian (B := B) (M := M)))) := by
    rw [hham]
    exact GrassmannianEquidistribution.UnitTangent.complete_spray
  have hmp := hω.measurePreserving_globalFlowDiffeomorph_liouvilleMeasure (n := 2) hE hc t
  have heq : (globalFlowDiffeomorph hc le_top
      (hω.isNondegenerate.contMDiff_hamiltonianVectorField le_rfl (by simpa using hE)) t :
        TangentBundle 𝓘(ℝ, B) M → TangentBundle 𝓘(ℝ, B) M) =
      GrassmannianEquidistribution.UnitTangent.sprayFlow 𝓘(ℝ, B) M t := by
    funext z
    rw [globalFlowDiffeomorph_apply, ← flowOf_eq_globalFlow,
      GrassmannianEquidistribution.UnitTangent.sprayFlow, ← flowOf_eq_globalFlow]
    simp only [hham]
  rw [cartanLiouvilleMeasure]
  rwa [heq] at hmp

/-! ### Step 2: Darboux chart for the canonical symplectic Liouville measure on `T*M` -/

private def darbouxCotangentChart (α : M) :
    OpenPartialHomeomorph (CotangentBundle 𝓘(ℝ, B) M) (E2 × E2) :=
  (chartAt (ModelProd B (B →L[ℝ] ℝ)) (TotalSpace.mk' (B →L[ℝ] ℝ) α 0)).transHomeomorph
    (equivCotangent (B := B)).toHomeomorph

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] in
private lemma cotangent_trivializationAt_baseSet (α : M) :
    (trivializationAt (B →L[ℝ] ℝ) (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x →L[ℝ] ℝ) α).baseSet =
      (chartAt B α).source := by
  ext x
  simp [hom_trivializationAt_baseSet, TangentBundle.trivializationAt_baseSet]

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M] in
private lemma darbouxCotangentChart_source (α : M) :
    (darbouxCotangentChart (B := B) α).source =
      (TotalSpace.proj : CotangentBundle 𝓘(ℝ, B) M → M) ⁻¹' (chartAt B α).source := by
  ext z
  simp only [darbouxCotangentChart, OpenPartialHomeomorph.transHomeomorph_source,
    FiberBundle.chartedSpace_chartAt, OpenPartialHomeomorph.trans_source,
    OpenPartialHomeomorph.prod_source, OpenPartialHomeomorph.refl_source, mem_inter_iff,
    mem_preimage, mem_prod, mem_univ, and_true]
  set tr := trivializationAt (B →L[ℝ] ℝ) (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x →L[ℝ] ℝ) α
  have hsrc : tr.toOpenPartialHomeomorph.source = TotalSpace.proj ⁻¹' (chartAt B α).source := by
    rw [Trivialization.source_eq, cotangent_trivializationAt_baseSet]
  constructor
  · intro h
    have h1 : z ∈ tr.source := h.1
    rwa [hsrc] at h1
  · intro hz
    have hz' : z ∈ tr.source := hsrc ▸ hz
    refine ⟨hz', ?_⟩
    change (tr z).1 ∈ (chartAt B α).source
    rw [tr.coe_fst hz']
    exact hz

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M] in
private lemma darbouxCotangentChart_target (α : M) :
    (darbouxCotangentChart (B := B) α).target =
      ((equivB (B := B)) '' (extChartAt 𝓘(ℝ, B) α).target) ×ˢ (univ : Set E2) := by
  ext ⟨q, p⟩
  set tr := trivializationAt (B →L[ℝ] ℝ) (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x →L[ℝ] ℝ) α
  simp only [darbouxCotangentChart, OpenPartialHomeomorph.transHomeomorph_target, mem_preimage,
    mem_prod, mem_image, mem_univ, and_true, FiberBundle.chartedSpace_chartAt,
    OpenPartialHomeomorph.trans_target, OpenPartialHomeomorph.prod_target,
    OpenPartialHomeomorph.refl_target, mem_inter_iff]
  have htgt : tr.toOpenPartialHomeomorph.target =
      (chartAt B α).source ×ˢ (univ : Set (B →L[ℝ] ℝ)) := by
    rw [Trivialization.target_eq, cotangent_trivializationAt_baseSet]
  rw [htgt]
  change ((equivB (B := B)).symm q ∈ (chartAt B α).target ∧ True) ∧
      ((chartAt B α).symm ((equivB (B := B)).symm q) ∈ (chartAt B α).source ∧ True) ↔ _
  simp only [and_true, extChartAt_target, modelWithCornersSelf_coe, range_id, inter_univ]
  constructor
  · intro h
    exact ⟨(equivB (B := B)).symm q, h.1, (equivB (B := B)).apply_symm_apply q⟩
  · rintro ⟨x, hx, rfl⟩
    rw [ContinuousLinearEquiv.symm_apply_apply]
    exact ⟨hx, (chartAt B α).map_target hx⟩

omit [CompactSpace M] [T2Space M] in
private lemma map_symm_volume_darbouxCotangentChart (α : M) :
    letI : MeasurableSpace (CotangentBundle 𝓘(ℝ, B) M) := borel (CotangentBundle 𝓘(ℝ, B) M)
    haveI : BorelSpace (CotangentBundle 𝓘(ℝ, B) M) := ⟨rfl⟩
    haveI : Fact (finrank ℝ (B × (B →L[ℝ] ℝ)) = 2 * 2) := finrank_cotangent_eq_four
    (volume.restrict (darbouxCotangentChart (B := B) α).target).map
        (darbouxCotangentChart (B := B) α).symm =
      ((CotangentBundle.symplecticForm 𝓘(ℝ, B) M).liouvilleMeasure 2).restrict
        (darbouxCotangentChart (B := B) α).source := by
  let _ : MeasurableSpace (CotangentBundle 𝓘(ℝ, B) M) := borel (CotangentBundle 𝓘(ℝ, B) M)
  have _ : BorelSpace (CotangentBundle 𝓘(ℝ, B) M) := ⟨rfl⟩
  have _ : Fact (finrank ℝ (B × (B →L[ℝ] ℝ)) = 2 * 2) := finrank_cotangent_eq_four
  have _ : Fact (finrank ℝ (B × (B →L[ℝ] ℝ)) = 2 * Fintype.card (Fin 2)) := by
    simpa using finrank_cotangent_eq_four (B := B)
  set z₀ : CotangentBundle 𝓘(ℝ, B) M := TotalSpace.mk' (B →L[ℝ] ℝ) α 0
  set J := 𝓘(ℝ, B).prod 𝓘(ℝ, B →L[ℝ] ℝ)
  set e := darbouxCotangentChart (B := B) α
  have he_symm : ∀ w, e.symm w = (extChartAt J z₀).symm ((equivCotangent (B := B)).symm w) := by
    intro w
    change (chartAt (ModelProd B (B →L[ℝ] ℝ)) z₀).symm ((equivCotangent (B := B)).symm w) =
      (chartAt (ModelProd B (B →L[ℝ] ℝ)) z₀).symm (J.symm ((equivCotangent (B := B)).symm w))
    rfl
  have hmaps : MapsTo (equivCotangent (B := B)).symm e.target (extChartAt J z₀).target := by
    intro w hw
    have hw' : (equivCotangent (B := B)).symm w ∈
        (chartAt (ModelProd B (B →L[ℝ] ℝ)) z₀).target := hw
    rw [extChartAt_target]
    exact ⟨hw', by simp [J]⟩
  have hsmooth : ContMDiffOn 𝓘(ℝ, E2 × E2) J ∞ e.symm e.target := by
    have hcomp : ContMDiffOn 𝓘(ℝ, E2 × E2) J ∞
        ((extChartAt J z₀).symm ∘ (equivCotangent (B := B)).symm) e.target :=
      (contMDiffOn_extChartAt_symm z₀).comp
        (equivCotangent (B := B)).symm.contDiff.contMDiff.contMDiffOn hmaps
    exact hcomp.congr fun w _ ↦ he_symm w
  have hpull := OpenPartialHomeomorph.map_symm_volume_restrict_target (I := J) (ι := Fin 2)
    (σ := CotangentBundle.symplecticForm 𝓘(ℝ, B) M) e hsmooth ?_
  · simpa using hpull
  · intro w hw a b
    have hw' : (equivCotangent (B := B)).symm w ∈ (extChartAt J z₀).target := hmaps hw
    have hc_diff : MDifferentiableAt 𝓘(ℝ, B × (B →L[ℝ] ℝ)) J (extChartAt J z₀).symm
        ((equivCotangent (B := B)).symm w) :=
      ((contMDiffOn_extChartAt_symm (n := ∞) z₀).contMDiffAt
        ((isOpen_extChartAt_target z₀).mem_nhds hw')).mdifferentiableAt (by simp)
    have hψ_sm : ContMDiff 𝓘(ℝ, E2 × E2) 𝓘(ℝ, B × (B →L[ℝ] ℝ)) (1 : ℕ∞)
        (equivCotangent (B := B)).symm :=
      (equivCotangent (B := B)).symm.contDiff.contMDiff
    have hψ_diff : MDifferentiableAt 𝓘(ℝ, E2 × E2) 𝓘(ℝ, B × (B →L[ℝ] ℝ))
        (equivCotangent (B := B)).symm w :=
      hψ_sm.mdifferentiableAt (by simp)
    have hmf (v : E2 × E2) : mfderiv 𝓘(ℝ, E2 × E2) J e.symm w v =
        mfderiv 𝓘(ℝ, B × (B →L[ℝ] ℝ)) J (extChartAt J z₀).symm
          ((equivCotangent (B := B)).symm w) ((equivCotangent (B := B)).symm v) := by
      have hcomp := mfderiv_comp_apply (I := 𝓘(ℝ, E2 × E2)) (I' := 𝓘(ℝ, B × (B →L[ℝ] ℝ)))
        (I'' := J) w hc_diff hψ_diff v
      have hlin : mfderiv 𝓘(ℝ, E2 × E2) 𝓘(ℝ, B × (B →L[ℝ] ℝ))
          (equivCotangent (B := B)).symm w v = (equivCotangent (B := B)).symm v := by
        rw [mfderiv_eq_fderiv, ContinuousLinearEquiv.fderiv]
        rfl
      have hfun : (e.symm : E2 × E2 → CotangentBundle 𝓘(ℝ, B) M) =
          (extChartAt J z₀).symm ∘ (equivCotangent (B := B)).symm := funext he_symm
      rw [hfun]
      simpa [hlin] using hcomp
    rw [SmoothBundleForm.eval₂_apply, hmf a, hmf b]
    have hin := CotangentBundle.inChartAt_symplecticForm_apply (I := 𝓘(ℝ, B)) (M := M) z₀ hw'
      ![(equivCotangent (B := B)).symm a, (equivCotangent (B := B)).symm b]
    rw [RoughForm.inChartAt_apply] at hin
    have hval : (CotangentBundle.symplecticForm 𝓘(ℝ, B) M).val (e.symm w)
        ![mfderiv 𝓘(ℝ, B × (B →L[ℝ] ℝ)) J (extChartAt J z₀).symm
            ((equivCotangent (B := B)).symm w) ((equivCotangent (B := B)).symm a),
          mfderiv 𝓘(ℝ, B × (B →L[ℝ] ℝ)) J (extChartAt J z₀).symm
            ((equivCotangent (B := B)).symm w) ((equivCotangent (B := B)).symm b)] =
        strongDualCotangentSymplecticForm ((equivCotangent (B := B)).symm a)
          ((equivCotangent (B := B)).symm b) := by
      rw [he_symm]
      convert hin using 2
      · ext i
        fin_cases i <;> simp [J, mfderivWithin_univ]
      · rfl
      · rfl
    rw [hval, ← stdSymplecticForm_equivCotangent]
    have ha : (equivCotangent (B := B)) ((equivCotangent (B := B)).symm (a : E2 × E2)) = a :=
      (equivCotangent (B := B)).apply_symm_apply _
    have hb : (equivCotangent (B := B)) ((equivCotangent (B := B)).symm (b : E2 × E2)) = b :=
      (equivCotangent (B := B)).apply_symm_apply _
    exact congrArg₂ (fun u v ↦ stdSymplecticForm u v) ha hb

/-! ### Step 3: Fibrewise Lebesgue disintegration of `cartanLiouvilleMeasure` -/

private def fiberCotangentEquiv
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    (α : M) {x : M} (hx : x ∈ (chartAt B α).source) : ℂ ≃L[ℝ] E2 :=
  ({ toFun := fun w ↦ (EuclideanSpace.equiv (Fin 2) ℝ).symm fun i ↦
        ⟪GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x w,
          (trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).symmL ℝ x (basisB i)⟫_ℝ
     invFun := fun p ↦ (GrassmannianEquidistribution.UnitTangent.frameAtPoint
        (I := 𝓘(ℝ, B)) x).symm
        (Riemannian.Tensor.rieszDual (I := 𝓘(ℝ, B)) x
          (((equivDual (B := B)).symm p).comp
            ((trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).continuousLinearMapAt ℝ x)))
     map_add' := fun _ _ ↦ by ext i; simp [inner_add_left]
     map_smul' := fun r w ↦ by
       ext i
       change ⟪GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x (r • w),
         (trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).symmL ℝ x (basisB i)⟫_ℝ =
         r * ⟪GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x w,
           (trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).symmL ℝ x (basisB i)⟫_ℝ
       rw [map_smul, real_inner_smul_left]
     left_inv := fun w ↦ by
       apply (GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x).injective
       rw [LinearIsometryEquiv.apply_symm_apply]
       symm
       rw [Riemannian.Tensor.eq_rieszDual_iff_inner_eq]
       intro v
       have htriv : x ∈ (trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).baseSet := by
         simpa only [TangentBundle.trivializationAt_baseSet] using hx
       set u : B := (trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).continuousLinearMapAt ℝ x v
       have hv : v = (trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).symmL ℝ x u :=
         ((trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).symmL_continuousLinearMapAt htriv v).symm
       rw [ContinuousLinearMap.comp_apply]
       change ⟪GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x w, v⟫_ℝ =
         ((equivDual (B := B)).symm ((EuclideanSpace.equiv (Fin 2) ℝ).symm fun i ↦
           ⟪GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x w,
             (trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).symmL ℝ x (basisB i)⟫_ℝ)) u
       conv_lhs => rw [hv, ← (basisB (B := B)).sum_repr u, map_sum, inner_sum]
       conv_rhs => rw [← (basisB (B := B)).sum_repr u, map_sum]
       refine Finset.sum_congr rfl fun i _ ↦ ?_
       rw [map_smul, real_inner_smul_right, map_smul, smul_eq_mul]
       congr 1
       have hbi : ((equivDual (B := B)).symm ((EuclideanSpace.equiv (Fin 2) ℝ).symm fun j ↦
           ⟪GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x w,
             (trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).symmL ℝ x (basisB j)⟫_ℝ))
           (basisB i) =
           ⟪GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x w,
             (trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).symmL ℝ x (basisB i)⟫_ℝ := by
         rw [← equivDual_apply, (equivDual (B := B)).apply_symm_apply]
         rfl
       exact hbi.symm
     right_inv := fun p ↦ by
       ext i
       have htriv : x ∈ (trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).baseSet := by
         simpa only [TangentBundle.trivializationAt_baseSet] using hx
       change ⟪GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x
         ((GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x).symm
           (Riemannian.Tensor.rieszDual (I := 𝓘(ℝ, B)) x
             (((equivDual (B := B)).symm p).comp
               ((trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).continuousLinearMapAt ℝ x)))),
         (trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).symmL ℝ x (basisB i)⟫_ℝ = p i
       rw [LinearIsometryEquiv.apply_symm_apply, Riemannian.Tensor.inner_rieszDual,
         ContinuousLinearMap.comp_apply,
         (trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).continuousLinearMapAt_symmL htriv,
         ← equivDual_apply, (equivDual (B := B)).apply_symm_apply] } :
    ℂ ≃ₗ[ℝ] E2).toContinuousLinearEquiv

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M] in
private lemma fiberCotangentEquiv_apply
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    (α : M) {x : M} (hx : x ∈ (chartAt B α).source) (w : ℂ) (i : Fin 2) :
    fiberCotangentEquiv (B := B) α hx w i =
      ⟪GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x w,
        (trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).symmL ℝ x (basisB i)⟫_ℝ := rfl

private lemma abs_det_eq_sqrt_det_mul_transpose (L : E2 ≃L[ℝ] E2) :
    |L.toContinuousLinearMap.det| =
      Real.sqrt ((LinearMap.toMatrix (EuclideanSpace.basisFun (Fin 2) ℝ).toBasis
        (EuclideanSpace.basisFun (Fin 2) ℝ).toBasis L.toContinuousLinearMap.toLinearMap) *
        (LinearMap.toMatrix (EuclideanSpace.basisFun (Fin 2) ℝ).toBasis
          (EuclideanSpace.basisFun (Fin 2) ℝ).toBasis
            L.toContinuousLinearMap.toLinearMap)ᵀ).det := by
  let e2 := (EuclideanSpace.basisFun (Fin 2) ℝ).toBasis
  let A := LinearMap.toMatrix e2 e2 L.toContinuousLinearMap.toLinearMap
  change |LinearMap.det L.toContinuousLinearMap.toLinearMap| = Real.sqrt (A * Aᵀ).det
  rw [Matrix.det_mul, Matrix.det_transpose, ← sq, Real.sqrt_sq_eq_abs,
    ← LinearMap.det_toMatrix e2 L.toContinuousLinearMap.toLinearMap]

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M] in
private lemma abs_det_fiberCotangentEquiv
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    (α : M) {x : M} (hx : x ∈ (chartAt B α).source) :
    |(Complex.orthonormalBasisOneI.repr.symm.toContinuousLinearEquiv.trans
        (fiberCotangentEquiv (B := B) α hx)).toContinuousLinearMap.det| =
      chartVolumeDensity (I := 𝓘(ℝ, B)) α x := by
  let c : OrthonormalBasis (Fin 2) ℝ ℂ := Complex.orthonormalBasisOneI
  let L : E2 ≃L[ℝ] E2 := c.repr.symm.toContinuousLinearEquiv.trans (fiberCotangentEquiv α hx)
  let e2 : Basis (Fin 2) ℝ E2 := (EuclideanSpace.basisFun (Fin 2) ℝ).toBasis
  let A : Matrix (Fin 2) (Fin 2) ℝ := LinearMap.toMatrix e2 e2 L.toContinuousLinearMap.toLinearMap
  let σ : Fin 2 ≃ Fin (finrank ℝ B) := (finCongr (Fact.out : finrank ℝ B = 2)).symm
  have hAA : A * Aᵀ = (Riemannian.Tensor.chartGramMatrix (I := 𝓘(ℝ, B)) α x).submatrix σ σ := by
    ext i k
    rw [Matrix.mul_apply]
    have hA (r j : Fin 2) : A r j =
        ⟪c j, (GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x).symm
          ((trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).symmL ℝ x (basisB r))⟫_ℝ := by
      have h1 : A r j = (L (e2 j)) r := by
        simp [A, e2, LinearMap.toMatrix_apply, EuclideanSpace.basisFun_repr]
      rw [h1]
      have h2 : c.repr.symm (e2 j) = c j := by
        simp [e2]
      change fiberCotangentEquiv α hx (c.repr.symm (e2 j)) r = _
      rw [h2, fiberCotangentEquiv_apply]
      exact ((GrassmannianEquidistribution.UnitTangent.frameAtPoint
        (I := 𝓘(ℝ, B)) x).symm.inner_map_map _ _).symm.trans (by simp)
    simp_rw [Matrix.transpose_apply, hA]
    have hinner := c.sum_inner_mul_inner
      ((GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x).symm
        ((trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).symmL ℝ x (basisB i)))
      ((GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x).symm
        ((trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).symmL ℝ x (basisB k)))
    have hsym : ∑ j : Fin 2,
        ⟪c j, (GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x).symm
          ((trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).symmL ℝ x (basisB i))⟫_ℝ *
        ⟪c j, (GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x).symm
          ((trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).symmL ℝ x (basisB k))⟫_ℝ =
        ⟪(GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x).symm
          ((trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).symmL ℝ x (basisB i)),
        (GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x).symm
          ((trivializationAt B (TangentSpace 𝓘(ℝ, B)) α).symmL ℝ x (basisB k))⟫_ℝ := by
      simpa only [real_inner_comm] using hinner
    rw [hsym, LinearIsometryEquiv.inner_map_map]
    simp [Matrix.submatrix_apply, Riemannian.Tensor.chartGramMatrix_apply,
      Riemannian.Tensor.chartLocalFrame_eq_symmL, basisB, σ]
  rw [abs_det_eq_sqrt_det_mul_transpose L]
  change Real.sqrt (A * Aᵀ).det = chartVolumeDensity (I := 𝓘(ℝ, B)) α x
  have hre : (Riemannian.Tensor.chartGramMatrix (I := 𝓘(ℝ, B)) α x).submatrix σ σ =
      Matrix.reindex σ.symm σ.symm (Riemannian.Tensor.chartGramMatrix (I := 𝓘(ℝ, B)) α x) := rfl
  rw [hAA, hre, Matrix.det_reindex_self, chartVolumeDensity_def]

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M] in
private lemma lintegral_eq_chartVolumeDensity_mul_fiberCotangentEquiv
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    (α : M) {x : M} (hx : x ∈ (chartAt B α).source) (f : E2 → ℝ≥0∞) :
    ∫⁻ p : E2, f p ∂volume =
      ENNReal.ofReal (chartVolumeDensity (I := 𝓘(ℝ, B)) α x) *
        ∫⁻ w : ℂ, f (fiberCotangentEquiv (B := B) α hx w) ∂volume := by
  let c : OrthonormalBasis (Fin 2) ℝ ℂ := Complex.orthonormalBasisOneI
  let L : E2 ≃L[ℝ] E2 := c.repr.symm.toContinuousLinearEquiv.trans (fiberCotangentEquiv α hx)
  have himg_univ : L '' (univ : Set E2) = univ := Set.image_univ.trans L.surjective.range_eq
  have hstep : ∫⁻ p : E2, f p ∂volume =
      ENNReal.ofReal |L.toContinuousLinearMap.det| * ∫⁻ y : E2, f (L y) ∂volume := by
    rw [← setLIntegral_univ, ← himg_univ,
      lintegral_image_eq_lintegral_abs_det_fderiv_mul volume MeasurableSet.univ
        (fun y _ ↦ L.hasFDerivAt.hasFDerivWithinAt) L.injective.injOn,
      setLIntegral_univ, lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  rw [hstep, abs_det_fiberCotangentEquiv (B := B) α hx]
  congr 1
  have hmp : MeasurePreserving c.repr.symm volume volume :=
    c.repr.symm.measurePreserving
  rw [← hmp.lintegral_comp_emb c.repr.symm.toHomeomorph.measurableEmbedding]
  rfl

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M] in
private lemma darbouxCotangentChart_legendreMap
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    (α : M) {x : M} (hx : x ∈ (chartAt B α).source) (w : ℂ) :
    darbouxCotangentChart (B := B) α
      (legendreMap (kineticLagrangian (B := B) (M := M))
        ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x w⟩) =
      (equivB (extChartAt 𝓘(ℝ, B) α x), fiberCotangentEquiv (B := B) α hx w) := by
  have hbase : x ∈ (trivializationAt (B →L[ℝ] ℝ)
      (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y →L[ℝ] ℝ) α).baseSet := by
    rwa [cotangent_trivializationAt_baseSet]
  have hleg : legendreMap (kineticLagrangian (B := B) (M := M))
      ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x w⟩ =
      TotalSpace.mk' (B →L[ℝ] ℝ) x
        (kineticMetric (B := B) (M := M) x
          (GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x w)) :=
    legendreMap_mechanicalLagrangian (kineticMetric (B := B) (M := M)).apply_comm 0 _
  rw [hleg]
  apply Prod.ext
  · change equivB (chartAt B α ((trivializationAt (B →L[ℝ] ℝ)
      (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y →L[ℝ] ℝ) α
      (TotalSpace.mk' (B →L[ℝ] ℝ) x _)).1)) = equivB (chartAt B α x)
    rw [Trivialization.coe_fst _ hbase]
  · ext i
    change (trivializationAt (B →L[ℝ] ℝ) (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y →L[ℝ] ℝ) α
      (TotalSpace.mk' (B →L[ℝ] ℝ) x
        (kineticMetric (B := B) (M := M) x
          (GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x w)))).2
        (basisB i) = fiberCotangentEquiv (B := B) α hx w i
    rw [hom_trivializationAt_apply]
    simp only [ContinuousLinearMap.inCoordinates, Trivial.fiberBundle_trivializationAt',
      Trivial.continuousLinearMapAt_trivialization, ContinuousLinearMap.id_comp,
      ContinuousLinearMap.comp_apply,
      Manifold.ContMDiffNondegenerateMetric.ofRiemannianBundle_apply, fiberCotangentEquiv_apply]

omit [CompactSpace M] [T2Space M] in
private lemma measurePreserving_legendreDiffeomorph_cartanLiouville
    [MeasurableSpace (TangentBundle 𝓘(ℝ, B) M)] [BorelSpace (TangentBundle 𝓘(ℝ, B) M)]
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] :
    letI : MeasurableSpace (CotangentBundle 𝓘(ℝ, B) M) := borel (CotangentBundle 𝓘(ℝ, B) M)
    haveI : BorelSpace (CotangentBundle 𝓘(ℝ, B) M) := ⟨rfl⟩
    haveI : Fact (finrank ℝ (B × (B →L[ℝ] ℝ)) = 2 * 2) := finrank_cotangent_eq_four
    let hhyp := (kineticMetric (B := B) (M := M)).isHyperregularLagrangian_mechanicalLagrangian 0
    let FL := hhyp.legendreDiffeomorph
      (kineticMetric (B := B) (M := M)).contMDiff_mechanicalLagrangian_zero
    MeasurePreserving FL (cartanLiouvilleMeasure (B := B) (M := M))
      ((CotangentBundle.symplecticForm 𝓘(ℝ, B) M).liouvilleMeasure 2) := by
  let _ : MeasurableSpace (CotangentBundle 𝓘(ℝ, B) M) := borel (CotangentBundle 𝓘(ℝ, B) M)
  have _ : BorelSpace (CotangentBundle 𝓘(ℝ, B) M) := ⟨rfl⟩
  have _ : Fact (finrank ℝ (B × B) = 2 * 2) := finrank_prod_eq_four
  have _ : Fact (finrank ℝ (B × (B →L[ℝ] ℝ)) = 2 * 2) := finrank_cotangent_eq_four
  set hhyp := (kineticMetric (B := B) (M := M)).isHyperregularLagrangian_mechanicalLagrangian 0
  set FL := hhyp.legendreDiffeomorph
    (kineticMetric (B := B) (M := M)).contMDiff_mechanicalLagrangian_zero
  have hpull : mpullback 𝓘(ℝ, B).tangent (𝓘(ℝ, B).prod 𝓘(ℝ, B →L[ℝ] ℝ)) FL
      (CotangentBundle.symplecticForm 𝓘(ℝ, B) M).val = (cartanForm (B := B) (M := M)).val := by
    have hp := congrArg Subtype.val (mpullback_legendreMap_symplecticForm
      (kineticMetric (B := B) (M := M)).contMDiff_mechanicalLagrangian_zero)
    rw [SmoothForm.coe_mpullback] at hp
    simpa [FL, cartanForm] using hp
  have hmap := FL.toHomeomorph.measurableEmbedding.map_liouvilleMeasure (n := 2)
    (FL.mdifferentiable (by simp)) hpull
  rw [FL.toHomeomorph.surjective.range_eq, Measure.restrict_univ] at hmap
  rw [cartanLiouvilleMeasure]
  exact ⟨FL.continuous.measurable, hmap⟩

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M] in
private lemma darbouxCotangentChart_symm_mem_preimage_iff
    (α : M) {s : Set M} (hsub : s ⊆ (chartAt B α).source)
    {y : B} (hy : y ∈ (extChartAt 𝓘(ℝ, B) α).target) (p : E2) :
    (darbouxCotangentChart (B := B) α).symm (equivB y, p) ∈
        (TotalSpace.proj : CotangentBundle 𝓘(ℝ, B) M → M) ⁻¹' s ↔
      (equivB y, p) ∈
        ((equivB (B := B)) '' ((extChartAt 𝓘(ℝ, B) α) '' s)) ×ˢ (univ : Set E2) := by
  have hsrc : (extChartAt 𝓘(ℝ, B) α).symm y ∈ (chartAt B α).source :=
    (chartAt B α).map_target (by simpa [extChartAt_target] using hy)
  have hbase : (extChartAt 𝓘(ℝ, B) α).symm y ∈ (trivializationAt (B →L[ℝ] ℝ)
      (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x →L[ℝ] ℝ) α).baseSet := by
    rwa [cotangent_trivializationAt_baseSet]
  have hproj : ((darbouxCotangentChart (B := B) α).symm (equivB y, p)).proj =
      (extChartAt 𝓘(ℝ, B) α).symm y := by
    have h1 : (equivCotangent (B := B)).toHomeomorph.symm (equivB y, p) =
        (y, equivDual.symm p) := by
      change ((equivB (B := B)).symm (equivB y), (equivDual (B := B)).symm p) = _
      rw [ContinuousLinearEquiv.symm_apply_apply]
    have he_eval : (darbouxCotangentChart (B := B) α).symm (equivB y, p) =
        (trivializationAt (B →L[ℝ] ℝ)
          (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x →L[ℝ] ℝ) α).toOpenPartialHomeomorph.symm
          ((chartAt B α).symm y, equivDual.symm p) := by
      dsimp only [darbouxCotangentChart]
      rw [OpenPartialHomeomorph.transHomeomorph_symm_apply, Function.comp_apply, h1]
      rfl
    rw [he_eval]
    exact Trivialization.proj_symm_apply' _ hbase
  change ((darbouxCotangentChart (B := B) α).symm (equivB y, p)).proj ∈ s ↔ _
  rw [hproj]
  simp only [mem_prod, mem_image, mem_univ, and_true]
  constructor
  · intro hxs
    exact ⟨y, ⟨(extChartAt 𝓘(ℝ, B) α).symm y, hxs, (extChartAt 𝓘(ℝ, B) α).right_inv hy⟩, rfl⟩
  · rintro ⟨_, ⟨x, hxs, rfl⟩, hy'⟩
    have heq : extChartAt 𝓘(ℝ, B) α x = y := equivB.injective hy'
    rw [← heq, (extChartAt 𝓘(ℝ, B) α).left_inv (by simpa [extChartAt_source] using hsub hxs)]
    exact hxs

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] in
private lemma measurableSet_extChartAt_image [MeasurableSpace M] [BorelSpace M]
    (α : M) {s : Set M} (hs : MeasurableSet s) (hsub : s ⊆ (chartAt B α).source) :
    letI : MeasurableSpace B := extChartAtMeasurableSpaceE (E := B)
    MeasurableSet ((extChartAt 𝓘(ℝ, B) α) '' s) := by
  let _ : MeasurableSpace B := extChartAtMeasurableSpaceE (E := B)
  have _ : BorelSpace B := extChartAtBorelSpaceE (E := B)
  have heq_img : (extChartAt 𝓘(ℝ, B) α) '' s =
      Subtype.val '' ((fun y : (chartAt B α).target ↦ (chartAt B α).symm y) ⁻¹' s) := by
    ext y
    simp only [mem_image, mem_preimage, Subtype.exists, exists_prop]
    constructor
    · rintro ⟨x, hxs, rfl⟩
      exact ⟨chartAt B α x, (chartAt B α).map_source (hsub hxs),
        by simpa [(chartAt B α).left_inv (hsub hxs)] using hxs, rfl⟩
    · rintro ⟨a, ha, hxs, rfl⟩
      exact ⟨(chartAt B α).symm a, hxs, by simp [(chartAt B α).right_inv ha]⟩
  rw [heq_img]
  exact (MeasurableEmbedding.subtypeVal
    (chartAt B α).open_target.measurableSet).measurableSet_image.2
    (hs.preimage (chartAt B α).continuousOn_symm.domRestrict.measurable)

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M] in
private lemma setLIntegral_equivB_addHaar
    [MeasurableSpace B] [BorelSpace B] {S : Set B} (hS : MeasurableSet S) (F : E2 → ℝ≥0∞) :
    ∫⁻ q in (equivB (B := B)) '' S, F q
        ∂(Measure.map (equivB (B := B)) (Module.finBasis ℝ B).addHaar) =
      ∫⁻ y in S, F (equivB y) ∂(Module.finBasis ℝ B).addHaar := by
  have hemb : MeasurableEmbedding (equivB (B := B)) := equivB.toHomeomorph.measurableEmbedding
  have hq : MeasurableSet ((equivB (B := B)) '' S) := hemb.measurableSet_image.2 hS
  rw [← lintegral_indicator hq, hemb.lintegral_map, ← lintegral_indicator hS]
  refine lintegral_congr fun y ↦ ?_
  by_cases hy : y ∈ S
  · rw [indicator_of_mem (mem_image_of_mem _ hy), indicator_of_mem hy]
  · rw [indicator_of_notMem hy, indicator_of_notMem]
    rintro ⟨y', hy', hyy'⟩
    exact hy (equivB.injective hyy' ▸ hy')

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M] in
private lemma lintegral_darbouxCotangentChart_fiber
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    (α : M) {x : M} (hx : x ∈ (chartAt B α).source) (h : TangentBundle 𝓘(ℝ, B) M → ℝ≥0∞) :
    let hhyp := (kineticMetric (B := B) (M := M)).isHyperregularLagrangian_mechanicalLagrangian 0
    let FL := hhyp.legendreDiffeomorph
      (kineticMetric (B := B) (M := M)).contMDiff_mechanicalLagrangian_zero
    ∫⁻ p : E2, h (FL.symm ((darbouxCotangentChart (B := B) α).symm
        (equivB (extChartAt 𝓘(ℝ, B) α x), p))) ∂volume =
      ENNReal.ofReal (chartVolumeDensity (I := 𝓘(ℝ, B)) α x) *
        ∫⁻ w : ℂ, h ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint
          (I := 𝓘(ℝ, B)) x w⟩ ∂volume := by
  intro hhyp FL
  rw [lintegral_eq_chartVolumeDensity_mul_fiberCotangentEquiv (B := B) α hx]
  congr 1
  refine lintegral_congr fun w ↦ ?_
  have hmem : legendreMap (kineticLagrangian (B := B) (M := M))
      ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B)) x w⟩ ∈
      (darbouxCotangentChart (B := B) α).source := by
    rw [darbouxCotangentChart_source]; simpa using hx
  rw [← darbouxCotangentChart_legendreMap (B := B) α hx w,
    (darbouxCotangentChart (B := B) α).left_inv hmem,
    hhyp.legendreDiffeomorph_symm_apply_legendreMap]

omit [CompactSpace M] [T2Space M] in
private lemma setLIntegral_cartanLiouville_of_subset
    [MeasurableSpace M] [BorelSpace M]
    [MeasurableSpace (TangentBundle 𝓘(ℝ, B) M)] [BorelSpace (TangentBundle 𝓘(ℝ, B) M)]
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    (α : M) {s : Set M} (hs : MeasurableSet s) (hsub : s ⊆ (chartAt B α).source)
    (h : TangentBundle 𝓘(ℝ, B) M → ℝ≥0∞) (hh : Measurable h) :
    haveI : IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
      IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle (IB := 𝓘(ℝ, B)) (n := ∞)
    ∫⁻ z in (TotalSpace.proj : TangentBundle 𝓘(ℝ, B) M → M) ⁻¹' s, h z
        ∂(cartanLiouvilleMeasure (B := B) (M := M)) =
      ∫⁻ x in s,
        (∫⁻ w : ℂ, h ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint
          (I := 𝓘(ℝ, B)) x w⟩ ∂volume) ∂(riemannianVolume 𝓘(ℝ, B) M) := by
  let _ : MeasurableSpace (CotangentBundle 𝓘(ℝ, B) M) := borel (CotangentBundle 𝓘(ℝ, B) M)
  have _ : BorelSpace (CotangentBundle 𝓘(ℝ, B) M) := ⟨rfl⟩
  let _ : MeasurableSpace B := extChartAtMeasurableSpaceE (E := B)
  have _ : BorelSpace B := extChartAtBorelSpaceE (E := B)
  have _ : Fact (finrank ℝ (B × (B →L[ℝ] ℝ)) = 2 * 2) := finrank_cotangent_eq_four
  have _ : IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle (IB := 𝓘(ℝ, B)) (n := ∞)
  set hhyp := (kineticMetric (B := B) (M := M)).isHyperregularLagrangian_mechanicalLagrangian 0
  set FL := hhyp.legendreDiffeomorph
    (kineticMetric (B := B) (M := M)).contMDiff_mechanicalLagrangian_zero
  have hFL_mp := measurePreserving_legendreDiffeomorph_cartanLiouville (B := B) (M := M)
  have hcot_eq : ∫⁻ z in (TotalSpace.proj : TangentBundle 𝓘(ℝ, B) M → M) ⁻¹' s, h z
        ∂(cartanLiouvilleMeasure (B := B) (M := M)) =
      ∫⁻ p in (TotalSpace.proj : CotangentBundle 𝓘(ℝ, B) M → M) ⁻¹' s, h (FL.symm p)
        ∂((CotangentBundle.symplecticForm 𝓘(ℝ, B) M).liouvilleMeasure 2) := by
    have hpre : FL ⁻¹' ((TotalSpace.proj : CotangentBundle 𝓘(ℝ, B) M → M) ⁻¹' s) =
        (TotalSpace.proj : TangentBundle 𝓘(ℝ, B) M → M) ⁻¹' s := by ext z; simp [FL]
    rw [← hFL_mp.setLIntegral_comp_preimage_emb FL.toHomeomorph.measurableEmbedding
      (f := fun p ↦ h (FL.symm p)) ((TotalSpace.proj : CotangentBundle 𝓘(ℝ, B) M → M) ⁻¹' s),
      hpre]
    simp [FL, hhyp.legendreDiffeomorph_symm_apply_legendreMap]
  rw [hcot_eq]
  set e := darbouxCotangentChart (B := B) α
  have hsub_cot : (TotalSpace.proj : CotangentBundle 𝓘(ℝ, B) M → M) ⁻¹' s ⊆ e.source := by
    rw [darbouxCotangentChart_source]; exact preimage_mono hsub
  have hs_cot : MeasurableSet ((TotalSpace.proj : CotangentBundle 𝓘(ℝ, B) M → M) ⁻¹' s) :=
    hs.preimage (FiberBundle.continuous_proj _ _).measurable
  have hmeas_symm : AEMeasurable e.symm (volume.restrict e.target) :=
    e.continuousOn_symm.aemeasurable e.open_target.measurableSet
  have hmeas_fn : Measurable (fun p : CotangentBundle 𝓘(ℝ, B) M ↦ h (FL.symm p)) :=
    hh.comp FL.symm.continuous.measurable
  rw [(Measure.restrict_restrict_of_subset hsub_cot).symm,
    ← map_symm_volume_darbouxCotangentChart (B := B) α, ← lintegral_indicator hs_cot,
    lintegral_map' (hmeas_fn.indicator hs_cot).aemeasurable hmeas_symm]
  have hmeas_s_img : MeasurableSet ((extChartAt 𝓘(ℝ, B) α) '' s) :=
    measurableSet_extChartAt_image α hs hsub
  have hmeas_q : MeasurableSet ((equivB (B := B)) '' ((extChartAt 𝓘(ℝ, B) α) '' s)) :=
    equivB.toHomeomorph.measurableEmbedding.measurableSet_image.2 hmeas_s_img
  have hind_eq : ∀ y ∈ e.target,
      ((TotalSpace.proj : CotangentBundle 𝓘(ℝ, B) M → M) ⁻¹' s).indicator
        (fun p ↦ h (FL.symm p)) (e.symm y) =
      (((equivB (B := B)) '' ((extChartAt 𝓘(ℝ, B) α) '' s)) ×ˢ (univ : Set E2)).indicator
        (fun y ↦ h (FL.symm (e.symm y))) y := by
    rintro ⟨q, p⟩ hqp
    rw [darbouxCotangentChart_target] at hqp
    rcases hqp.1 with ⟨y, hy, rfl⟩
    have hiff := darbouxCotangentChart_symm_mem_preimage_iff (B := B) α hsub hy p
    by_cases hmem : e.symm (equivB y, p) ∈ (TotalSpace.proj : CotangentBundle 𝓘(ℝ, B) M → M) ⁻¹' s
    · rw [indicator_of_mem hmem, indicator_of_mem (hiff.mp hmem)]
    · rw [indicator_of_notMem hmem, indicator_of_notMem (mt hiff.mpr hmem)]
  have hsub_tgt : ((equivB (B := B)) '' ((extChartAt 𝓘(ℝ, B) α) '' s)) ×ˢ (univ : Set E2) ⊆
      e.target := by
    rw [darbouxCotangentChart_target]
    exact prod_mono (image_mono ((extChartAt 𝓘(ℝ, B) α).mapsTo.mono_left
      (by simpa [extChartAt_source] using hsub) |>.image_subset)) subset_rfl
  rw [setLIntegral_congr_fun e.open_target.measurableSet hind_eq,
    lintegral_indicator (hmeas_q.prod MeasurableSet.univ),
    Measure.restrict_restrict_of_subset hsub_tgt,
    Measure.volume_eq_prod, ← Measure.prod_restrict, Measure.restrict_univ]
  have hmeas_comp : AEMeasurable (fun y : E2 × E2 ↦ h (FL.symm (e.symm y)))
      ((volume.restrict ((equivB (B := B)) '' ((extChartAt 𝓘(ℝ, B) α) '' s))).prod volume) := by
    rw [← Measure.restrict_univ (μ := (volume : Measure E2)),
      Measure.prod_restrict, Measure.restrict_univ, ← Measure.volume_eq_prod]
    exact hmeas_fn.comp_aemeasurable
      (hmeas_symm.mono_measure (Measure.restrict_mono hsub_tgt le_rfl))
  rw [lintegral_prod _ hmeas_comp]
  set Fq : E2 → ℝ≥0∞ := fun q ↦
    ENNReal.ofReal (chartVolumeDensity (I := 𝓘(ℝ, B)) α
        ((extChartAt 𝓘(ℝ, B) α).symm (equivB.symm q))) *
      ∫⁻ w : ℂ, h ⟨(extChartAt 𝓘(ℝ, B) α).symm (equivB.symm q),
        GrassmannianEquidistribution.UnitTangent.frameAtPoint (I := 𝓘(ℝ, B))
          ((extChartAt 𝓘(ℝ, B) α).symm (equivB.symm q)) w⟩ ∂volume
  have himg : ∀ q ∈ (equivB (B := B)) '' ((extChartAt 𝓘(ℝ, B) α) '' s),
      ∫⁻ p : E2, h (FL.symm (e.symm (q, p))) ∂volume = Fq q := by
    rintro q ⟨y, ⟨x, hxs, rfl⟩, rfl⟩
    have hx_eq : (extChartAt 𝓘(ℝ, B) α).symm (equivB.symm (equivB (extChartAt 𝓘(ℝ, B) α x))) =
        x := by
      rw [ContinuousLinearEquiv.symm_apply_apply,
        (extChartAt 𝓘(ℝ, B) α).left_inv (by simpa [extChartAt_source] using hsub hxs)]
    dsimp only [Fq]; rw [hx_eq]
    exact lintegral_darbouxCotangentChart_fiber (B := B) α (hsub hxs) h
  rw [setLIntegral_congr_fun hmeas_q himg, ← map_addHaar_equivB (B := B),
    setLIntegral_equivB_addHaar hmeas_s_img, setLIntegral_riemannianVolume_of_subset hsub hs]
  refine setLIntegral_congr_fun hmeas_s_img fun y _ ↦ ?_
  dsimp only [Fq]; rw [ContinuousLinearEquiv.symm_apply_apply]

omit [T2Space M] in
/-- Fibrewise Lebesgue disintegration of `cartanLiouvilleMeasure` against `riemannianVolume`. -/
theorem lintegral_cartanLiouville_eq_riemannianVolume
    [MeasurableSpace M] [BorelSpace M]
    [MeasurableSpace (TangentBundle 𝓘(ℝ, B) M)] [BorelSpace (TangentBundle 𝓘(ℝ, B) M)]
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    (h : TangentBundle 𝓘(ℝ, B) M → ℝ≥0∞) (hh : Measurable h) :
    haveI : IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
      IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle (IB := 𝓘(ℝ, B)) (n := ∞)
    ∫⁻ z, h z ∂(cartanLiouvilleMeasure (B := B) (M := M)) =
      ∫⁻ x, (∫⁻ w : ℂ, h ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint
        (I := 𝓘(ℝ, B)) x w⟩ ∂volume) ∂(riemannianVolume 𝓘(ℝ, B) M) := by
  have _ : IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle (IB := 𝓘(ℝ, B)) (n := ∞)
  have hfin : ∀ T : Finset M,
      ∫⁻ z in (TotalSpace.proj : TangentBundle 𝓘(ℝ, B) M → M) ⁻¹' (⋃ α ∈ T, (chartAt B α).source),
          h z ∂(cartanLiouvilleMeasure (B := B) (M := M)) =
        ∫⁻ x in ⋃ α ∈ T, (chartAt B α).source,
          (∫⁻ w : ℂ, h ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint
            (I := 𝓘(ℝ, B)) x w⟩ ∂volume) ∂(riemannianVolume 𝓘(ℝ, B) M) := by
    intro T
    classical
    induction T using Finset.induction_on with
    | empty => simp
    | @insert α T _ ih =>
      set U := (chartAt B α).source
      set V := ⋃ β ∈ T, (chartAt B β).source
      have hU : MeasurableSet U := (chartAt B α).open_source.measurableSet
      have hV : MeasurableSet V :=
        MeasurableSet.biUnion T.countable_toSet fun β _ ↦ (chartAt B β).open_source.measurableSet
      have hunion : (⋃ β ∈ insert α T, (chartAt B β).source) = (U \ V) ∪ V := by
        rw [Finset.set_biUnion_insert, sdiff_union_self]
      have hdisj : Disjoint (U \ V) V := disjoint_sdiff_self_left
      rw [hunion, preimage_union,
        lintegral_union (hV.preimage (FiberBundle.continuous_proj _ _).measurable)
          (hdisj.preimage _),
        lintegral_union hV hdisj,
        setLIntegral_cartanLiouville_of_subset α (hU.diff hV) sdiff_subset h hh, ih]
  obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover (fun α : M ↦ (chartAt B α).source)
    (fun α ↦ (chartAt B α).open_source)
    (fun x _ ↦ mem_iUnion.2 ⟨x, mem_chart_source B x⟩)
  have huniv : (⋃ α ∈ T, (chartAt B α).source) = univ :=
    univ_subset_iff.1 hT
  have hres := hfin T
  rw [huniv, preimage_univ, Measure.restrict_univ, Measure.restrict_univ] at hres
  exact hres

end SymplecticDisintegration

end GrassmannianYangyang.Library.Dynamics
