module

public import GrassmannianYangyang.Frozen.Paper.MinimizingPeriod
public import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Basic
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import GrassmannianEquidistribution.Paper.Definitions.Geometry.Geodesic
import TauCeti.Geometry.Manifold.IsManifold.Basic
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Compact
import TauCeti.Geometry.Manifold.Riemannian.SecondVariation.Length
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Polarization
import TauCeti.Geometry.Manifold.Topology

@[expose] public noncomputable section

open Bundle ContMDiffRiemannianMetric CovariantDerivative Filter MeasureTheory Module Set
open TauCeti TauCeti.Manifold
open GrassmannianEquidistribution (HasMonodromy)
open scoped ContDiff Manifold Topology GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)

section Riemannian

variable [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Both seam signs cancel before applying the exponential, even when the normal
field is antiperiodic. -/
private theorem exp_smul_eq_of_transport {x x' : M} (hx : x' = x)
    (n : TangentSpace IB x) (n' : TangentSpace IB x') (s y σ : ℝ)
    (hn : (hx ▸ n') = σ • n) (hσ : σ = -1 ∨ σ = 1) :
    riemannianExp IB M x' (s • ((σ * y) • n')) = riemannianExp IB M x (s • (y • n)) := by
  subst x'
  change n' = σ • n at hn
  have hsq : σ * σ = 1 := by rcases hσ with rfl | rfl <;> norm_num
  rw [hn, smul_smul (σ * y), mul_right_comm, hsq, one_mul]

omit [CompactSpace M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
/-- On a unit-speed surface curve the index of a scalar multiple of a parallel
unit normal is the scalar index used in the periodic argument. -/
private theorem indexForm_eq_scalar {c : ℝ → M} (N : ∀ t, TangentSpace IB (c t))
    (y : ℝ → ℝ) (hy : ContDiff ℝ ∞ y)
    (hN : ContMDiff 𝓘(ℝ) (IB).tangent ∞ (fun t ↦ TotalSpace.mk' B (c t) (N t)))
    (hunit : ∀ t, ‖curveVelocity IB c t‖ = 1)
    (hnormal : ∀ t, alongCurve (leviCivitaConnection IB M) c N t = 0 ∧
      inner ℝ (N t) (curveVelocity IB c t) = 0 ∧ inner ℝ (N t) (N t) = 1)
    (T : ℝ) :
    indexForm IB c (fun t ↦ y t • N t) (fun t ↦ y t • N t) 0 T =
      ∫ t in (0 : ℝ)..T, (deriv y t) ^ 2 -
        (leviCivitaConnection IB M).scalarCurvature (c t) / 2 * y t ^ 2 := by
  rw [indexForm_def]
  apply intervalIntegral.integral_congr
  intro t _
  obtain ⟨hparallel, horth, hnorm⟩ := hnormal t
  have hderiv := (hy.differentiable (by simp) t).hasDerivAt
  have hNd := (hN t).mdifferentiableAt (by simp)
  rw [indexFormIntegrand_smul_of_parallel hderiv hNd hparallel]
  have hdim : finrank ℝ (TangentSpace IB (c t)) = 2 :=
    (TauCeti.finrank_tangentSpace (c t)).trans Fact.out
  have hcurvature := (leviCivitaConnection IB M).curvatureTensor_eq_scalarCurvature_div_two_smul
    (isMetricCompatible_leviCivitaConnection IB) hdim (N t) (curveVelocity IB c t)
    (curveVelocity IB c t)
  rw [hcurvature, horth, zero_smul, sub_zero, real_inner_self_eq_norm_sq, hunit, one_pow,
    one_smul, real_inner_smul_left, hnorm, mul_one, ← real_inner_self_eq_norm_sq, hnorm,
    mul_one, mul_comm (y t ^ 2)]

end Riemannian

/-- Nonnegativity of the normal index of any marked orbit for a metric without
conjugate points, allowing the two factors of the field to be antiperiodic. -/
theorem periodicIndex (g : SmoothMetric B M) (hg : NoConjugatePoints g) (γ : MarkedOrbit g) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    let c := fun t : ℝ ↦ baseProjection g (geodesicFlow g t γ.point)
    ∀ (σ : ℝ) (N : ∀ t : ℝ, TangentSpace IB (c t)) (y : ℝ → ℝ),
      (σ = -1 ∨ σ = 1) ∧
      ContMDiff 𝓘(ℝ) (IB).tangent ∞ (fun t : ℝ ↦ TotalSpace.mk' B (c t) (N t)) ∧
      (∀ t : ℝ, alongCurve (leviCivitaConnection IB M) c N t = 0 ∧
        inner ℝ (N t) (curveVelocity IB c t) = 0 ∧ inner ℝ (N t) (N t) = 1) ∧
      (∀ t : ℝ, ∃ ht : c (t + γ.period) = c t, (ht ▸ N (t + γ.period)) = σ • N t) ∧
      ContDiff ℝ ∞ y ∧
      (∀ t : ℝ, y (t + γ.period) = σ * y t) →
      0 ≤ ∫ t in (0 : ℝ)..γ.period,
        (deriv y t) ^ 2 - g.scalarCurvature (c t) / 2 * y t ^ 2 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let c := fun t : ℝ ↦ baseProjection g (geodesicFlow g t γ.point)
  dsimp only
  intro σ N y ⟨hσ, hN, hnormal, hNperiod, hy, hyperiod⟩
  let T := γ.period
  have hT : 0 < T := γ.period_pos
  let J (t : ℝ) : TangentSpace IB (c t) := y t • N t
  have hJ : ContMDiff 𝓘(ℝ) (IB).tangent ∞ (fun t ↦ TotalSpace.mk' B (c t) (J t)) :=
    hy.contMDiff.smul_totalSpace hN
  have hc : c = maximalGeodesic IB M γ.point.val.proj γ.point.val.snd :=
    funext fun t ↦ (g.geodesic_unit γ.point t).symm
  have hgeo : IsGeodesicCurveOn IB c univ := by
    rw [hc]
    exact (isGeodesicCurveOnFrom_maximalGeodesic_univ_of_compactSpace
      γ.point.val.proj γ.point.val.snd).isGeodesicCurveOn
  have hunit (t : ℝ) : ‖curveVelocity IB c t‖ = 1 := by
    have hinterval : geodesicInterval IB M γ.point.val.proj γ.point.val.snd = univ :=
      (isGeodesicallyCompleteAt_of_compactSpace γ.point.val.proj).geodesicInterval_eq_univ _
    have ht : t ∈ geodesicInterval IB M γ.point.val.proj γ.point.val.snd := by
      rw [hinterval]
      exact mem_univ t
    rw [hc, norm_curveVelocity_maximalGeodesic ht]
    exact γ.point.property
  let F := exponentialVariation IB c J
  have hF : ContMDiff 𝓘(ℝ, ℝ × ℝ) IB ∞ (fun z : ℝ × ℝ ↦ F z.1 z.2) := by
    intro z
    exact contMDiffAt_exponentialVariation c J (hJ z.2) (by simp)
  have hperiod (s : ℝ) : Function.Periodic (F s) T := by
    intro t
    obtain ⟨he, hn⟩ := hNperiod t
    simpa only [F, J, exponentialVariation_apply, T, hyperiod] using
      exp_smul_eq_of_transport he (N t) (N (t + T)) s (y t) σ hn hσ
  let _ := (IB).locallyPathConnectedSpace_of_chartedSpace M
  let _ := (IB).semilocallySimplyConnectedSpace M
  let _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let o := c 0
  let p := UniversalCover.proj (x₀ := o)
  have hp : IsQuotientCoveringMap p (FundamentalGroup M o) :=
    UniversalCover.isQuotientCoveringMap
  let variation (r : unitInterval) (s : ℝ) := F s (r.val * T)
  have hvariation : Continuous (Function.uncurry variation) :=
    hF.continuous.comp
      (continuous_snd.prodMk ((continuous_subtypeVal.comp continuous_fst).mul_const T))
  have hclosed (s : ℝ) : variation 1 s = variation 0 s := by
    simpa [variation] using hperiod s 0
  obtain ⟨δ, hδ⟩ := HasMonodromy.exists_of_loop hp
    (hvariation.comp (continuous_id.prodMk continuous_const)) (hclosed 0)
  have hγ : g.represents δ γ := by
    change HasMonodromy p δ (fun r : unitInterval ↦ c (r.val * T))
    change HasMonodromy p δ (fun r : unitInterval ↦ F 0 (r.val * T)) at hδ
    rwa [show F 0 = c from exponentialVariation_zero c J] at hδ
  have hlen : IsLocalMin (fun s ↦ Manifold.pathELength IB (F s) 0 T) 0 := by
    have hc_len : Manifold.pathELength IB (F 0) 0 T = ENNReal.ofReal T := by
      rw [show F 0 = c from exponentialVariation_zero c J]
      simpa only [sub_zero] using pathELength_eq_of_norm_curveVelocity_eq_one
        (I := IB) (a := 0) (b := T) (fun t _ ↦ hunit t)
    filter_upwards [HasMonodromy.eventually_of_continuous hp hvariation hδ] with s hs
    let f (r : ℝ) := r * T
    have hsmooth : ContMDiff 𝓘(ℝ) IB ∞ (F s) :=
      hF.comp (contMDiff_const.prodMk_space contMDiff_id)
    have hpiece : IsPiecewiseContMDiffOn IB 1 (F s ∘ f) 0 1 := by
      apply IsPiecewiseContMDiffOn.of_contMDiffOn zero_lt_one
      exact ((hsmooth.comp (contDiff_id.mul contDiff_const).contMDiff).of_le (by simp)).contMDiffOn
    have hm := minimizingPeriod g δ hg γ hγ (F s ∘ f) ⟨hpiece, hs (hclosed s)⟩
    have hparam : g.loopLength (F s ∘ f) = Manifold.pathELength IB (F s) 0 T := by
      change Manifold.pathELength IB (F s ∘ f) 0 1 = _
      simpa [f] using Manifold.pathELength_comp_of_monotoneOn (I := IB) (a := 0) (b := 1)
        zero_le_one (fun _ _ _ _ hab ↦ mul_le_mul_of_nonneg_right hab hT.le)
        (differentiable_id.mul_const T).differentiableOn
        (hsmooth.mdifferentiable (by simp)).mdifferentiableOn
    simpa only [hc_len, hparam] using hm
  have hindex := indexForm_sub_starProjection_nonneg_of_isLocalMin_pathELength_exponentialVariation
    hT.le ((hJ.of_le (by simp)).contMDiffOn) (hgeo.mono (uniqueDiffOn_Ioo _ _) (subset_univ _))
    zero_lt_one (fun t _ ↦ hunit t) hlen
  have hnormalJ (t : ℝ) : inner ℝ (J t) (curveVelocity IB c t) = 0 := by
    rw [show J t = y t • N t from rfl, real_inner_smul_left, (hnormal t).2.1, mul_zero]
  have hproj (t : ℝ) : (ℝ ∙ curveVelocity IB c t).starProjection (J t) = 0 := by
    rw [Submodule.starProjection_unit_singleton ℝ (hunit t), real_inner_comm, hnormalJ, zero_smul]
  have hindexJ : 0 ≤ indexForm IB c J J 0 T := by simpa only [hproj, sub_zero] using hindex
  rw [indexForm_eq_scalar N y hy hN hunit hnormal T] at hindexJ
  simpa only [g.scalarCurvature_def] using hindexJ

end GrassmannianYangyang.Provider
