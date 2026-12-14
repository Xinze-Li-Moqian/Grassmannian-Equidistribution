module

public import GrassmannianYangyang.Frozen.Paper.CrossingJacobian
public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.Reversal
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.UnitTangent.AbsoluteSine
import Mathlib.MeasureTheory.Integral.Prod
import TauCeti.Geometry.Manifold.Riemannian.Distance.Length
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.HopfRinow
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Exponential.VariableBase
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Flow.Basic
import Mathlib.Analysis.Calculus.ImplicitFunction.ProdDomain

/-! # Independent time shifts in the crossing integral

Use normal coordinates at the crossing to solve for nearby intersection times.
The central geodesics become straight lines, so the partial derivative is the
two-column velocity matrix. Fatou applies directly to the countably generated
right-neighborhood filter. Product measure preservation then removes both shifts.
-/

public noncomputable section

open MeasureTheory Filter Set Topology Real Module Bundle TauCeti TauCeti.Manifold Classical
open scoped Manifold ContDiff ENNReal GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

-- The travel-time argument follows the proof in AngularDifferentiation.
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M]

/-- Fibrewise inner product of unit tangent vectors, matching the frozen `dot` let-binding. -/
private def sDot (g : SmoothMetric B M) (z w : UnitSphere g) : ℝ :=
  if h : z.val.proj = w.val.proj then g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0

/-- Geodesic travel-time distance matching the frozen `d` let-binding. -/
private def gDist (g : SmoothMetric B M) (x y : M) : ℝ :=
  sInf {t : ℝ | 0 ≤ t ∧ ∃ z : UnitSphere g,
    baseProjection g z = x ∧ baseProjection g (geodesicFlow g t z) = y}

omit [MeasurableSpace M] [BorelSpace M] in
/-- On a closed connected Riemannian surface, the geodesic travel-time infimum equals `dist`. -/
private theorem gDist_eq_dist (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    letI := g.continuous_metric
    letI : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) M
    ∀ x y : M, gDist g x y = dist x y := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) M
  have _ : CompleteSpace M := completeSpace_iff_isComplete_univ.mpr isCompact_univ.isComplete
  have hdim : finrank ℝ B = 2 := Fact.out
  intro x y
  let Sset : Set ℝ := {t : ℝ | 0 ≤ t ∧ ∃ z : UnitSphere g,
    baseProjection g z = x ∧ baseProjection g (geodesicFlow g t z) = y}
  have hmem : dist x y ∈ Sset := by
    refine ⟨dist_nonneg, ?_⟩
    by_cases hxy : x = y
    · subst hxy
      have hnt : Nontrivial (TangentSpace 𝓘(ℝ, B) x) := by
        have hpos : 0 < finrank ℝ (TangentSpace 𝓘(ℝ, B) x) := by
          change 0 < finrank ℝ B; omega
        exact Module.nontrivial_of_finrank_pos hpos
      obtain ⟨v, hv⟩ := exists_ne (0 : TangentSpace 𝓘(ℝ, B) x)
      let u : TangentSpace 𝓘(ℝ, B) x := ‖v‖⁻¹ • v
      have hu : ‖u‖ = 1 := by
        rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr hv)]
      refine ⟨⟨TotalSpace.mk' B x u, hu⟩, rfl, ?_⟩
      rw [dist_self, Flow.map_zero_apply]
      rfl
    · have hexp_univ : expDomain 𝓘(ℝ, B) M x = univ :=
        ((tfae_expDomain_eq_univ (I := 𝓘(ℝ, B)) x).out 3 1).mp ‹CompleteSpace M›
      obtain ⟨v, hv_exp, hv_norm⟩ :=
        exists_riemannianExp_eq_and_norm_eq_dist (I := 𝓘(ℝ, B)) (M := M) hexp_univ y
      have hv0 : v ≠ 0 := by
        intro h0
        rw [h0, norm_zero] at hv_norm
        exact hxy (dist_eq_zero.mp hv_norm.symm)
      let u : TangentSpace 𝓘(ℝ, B) x := ‖v‖⁻¹ • v
      have hu : ‖u‖ = 1 := by
        rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr hv0)]
      refine ⟨⟨TotalSpace.mk' B x u, hu⟩, rfl, ?_⟩
      change (GrassmannianEquidistribution.UnitTangent.flow 𝓘(ℝ, B) M (dist x y) _).val.proj = y
      rw [GrassmannianEquidistribution.UnitTangent.velocity_lift]
      change maximalGeodesic 𝓘(ℝ, B) M x u (dist x y) = y
      rw [← riemannianExp_smul (I := 𝓘(ℝ, B)) x u (dist x y), ← hv_norm]
      have hsmul : ‖v‖ • u = v := by
        dsimp only [u]
        rw [smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.mpr hv0), one_smul]
      rw [hsmul, hv_exp]
  apply le_antisymm (csInf_le ⟨0, fun t (ht : t ∈ Sset) ↦ ht.1⟩ hmem)
  refine le_csInf ⟨dist x y, hmem⟩ ?_
  rintro t ⟨ht0, z, hzx, hzy⟩
  let γ : ℝ → M := fun s ↦ baseProjection g (geodesicFlow g s z)
  have hgeo := GrassmannianEquidistribution.UnitTangent.geodesic (I := 𝓘(ℝ, B)) (M := M) z
  have hsmooth : ContMDiffOn 𝓘(ℝ) 𝓘(ℝ, B) 1 γ (Icc 0 t) :=
    (hgeo.isGeodesicCurveOn.contMDiffOn.mono (subset_univ _)).of_le (by simp)
  have hγ0 : γ 0 = x := by dsimp only [γ]; rw [Flow.map_zero_apply]; exact hzx
  have hspeed : ∀ s ∈ Ioo 0 t, ‖curveVelocity 𝓘(ℝ, B) γ s‖ = 1 := fun s _ ↦ by
    have hv := GrassmannianEquidistribution.UnitTangent.velocity_lift (I := 𝓘(ℝ, B)) z s
    have hnorm : ‖(GrassmannianEquidistribution.UnitTangent.flow 𝓘(ℝ, B) M s z).val.snd‖ = 1 :=
      (GrassmannianEquidistribution.UnitTangent.flow 𝓘(ℝ, B) M s z).property
    have hγeq : γ = fun r ↦ maximalGeodesic 𝓘(ℝ, B) M z.val.proj z.val.snd r := by
      funext r
      change (GrassmannianEquidistribution.UnitTangent.flow 𝓘(ℝ, B) M r z).val.proj = _
      rw [GrassmannianEquidistribution.UnitTangent.velocity_lift]
    rw [hγeq]
    have hvel : ‖(TotalSpace.mk' B (maximalGeodesic 𝓘(ℝ, B) M z.val.proj z.val.snd s)
        (curveVelocity 𝓘(ℝ, B) (maximalGeodesic 𝓘(ℝ, B) M z.val.proj z.val.snd) s)).snd‖ =
        ‖(GrassmannianEquidistribution.UnitTangent.flow 𝓘(ℝ, B) M s z).val.snd‖ :=
      congrArg (fun q : TangentBundle 𝓘(ℝ, B) M ↦ ‖q.snd‖) hv.symm
    exact hvel.trans hnorm
  have hlen : Manifold.pathELength 𝓘(ℝ, B) γ 0 t = ENNReal.ofReal (t - 0) :=
    TauCeti.Manifold.pathELength_eq_of_norm_curveVelocity_eq_one hspeed
  have hle := TauCeti.IsRiemannianManifold.dist_le_toReal_pathELength 𝓘(ℝ, B)
    hsmooth hγ0 hzy ht0 (by rw [hlen]; exact ENNReal.ofReal_ne_top)
  simpa only [hlen, sub_zero, ENNReal.toReal_ofReal ht0] using hle

section Integration

variable {X : Type*} [MeasurableSpace X] (μ : Measure X) [IsFiniteMeasure μ]
  (φ : ℝ → X → X) (s : ℝ) (K : X × X → ℝ)

private def shifted (q : X × X) (t : ℝ × ℝ) :=
  ENNReal.ofReal (K (Prod.map (φ t.1) (φ t.2) q))

private def average (q : X × X) :=
  ∫⁻ a in Ioo 0 s, ∫⁻ b in Ioo 0 s, shifted φ K q (a,b)

private theorem average_formula (hp : Measurable (Function.uncurry φ))
    (hi : ∀ t, μ.map (φ t) = μ) (hs : 0 < s) (hk : Measurable K)
    (hb : ∃ C, ∀ q, K q ∈ Icc 0 C) :
    Measurable (average φ s K) ∧
    (∫⁻ q, average φ s K q ∂μ.prod μ) = ENNReal.ofReal (s ^ 2) *
      ENNReal.ofReal (∫ z, ∫ w, K (z,w) ∂μ ∂μ) := by
  let m := (volume : Measure ℝ).restrict (Ioo 0 s)
  have h : Measurable (Function.uncurry (shifted φ K)) :=
    (hk.comp ((hp.comp (measurable_snd.fst.prodMk measurable_fst.fst)).prodMk
      (hp.comp (measurable_snd.snd.prodMk measurable_fst.snd)))).ennreal_ofReal
  have he : average φ s K = fun q ↦ ∫⁻ t, shifted φ K q t ∂m.prod m := by
    funext q
    exact (lintegral_prod _ (h.comp measurable_prodMk_left).aemeasurable).symm
  rw [he]
  refine ⟨h.lintegral_prod_right', ?_⟩
  have hφ (t : ℝ) : MeasurePreserving (φ t) μ μ :=
    ⟨hp.comp measurable_prodMk_left, hi t⟩
  obtain ⟨C,hC⟩ := hb
  have hK : Integrable K (μ.prod μ) := Integrable.of_bound hk.aestronglyMeasurable C
    (.of_forall fun q ↦ by rw [Real.norm_eq_abs, abs_of_nonneg (hC q).1]; exact (hC q).2)
  have he' (t : ℝ × ℝ) : (∫⁻ q, shifted φ K q t ∂μ.prod μ) =
      ENNReal.ofReal (∫ z, ∫ w, K (z,w) ∂μ ∂μ) := by
    rw [← integral_prod K hK, ofReal_integral_eq_lintegral_ofReal hK
      (.of_forall fun q ↦ (hC q).1)]
    exact ((hφ t.1).prod (hφ t.2)).lintegral_comp hk.ennreal_ofReal
  rw [lintegral_lintegral_swap h.aemeasurable]
  simp_rw [he']
  rw [lintegral_const, ← univ_prod_univ, Measure.prod_prod, mul_comm, ENNReal.ofReal_pow hs.le]
  simp [m, Real.volume_Ioo, pow_two]

private theorem integrate_crossings (hp : Measurable (Function.uncurry φ))
    (hi : ∀ t, μ.map (φ t) = μ) (hs : 0 < s) (H : Set (X × X)) (hH : MeasurableSet H)
    (k : ℝ → X × X → ℝ) (hk : ∀ ε, Measurable (k ε) ∧ ∃ C, ∀ q, k ε q ∈ Icc 0 C)
    (hj : ∀ q, (if q ∈ H then 1 else 0 : ℝ≥0∞) ≤
      liminf (fun ε ↦ average φ s (k ε) q) (𝓝[>] 0)) :
    μ.prod μ H ≤ ENNReal.ofReal (s ^ 2) * liminf (fun ε ↦
      ENNReal.ofReal (∫ z, ∫ w, k ε (z,w) ∂μ ∂μ)) (𝓝[>] 0) := by
  have hf (ε : ℝ) := average_formula μ φ s (k ε) hp hi hs (hk ε).1 (hk ε).2
  rw [← lintegral_indicator_one hH]
  refine (lintegral_mono (fun q ↦ ?_)).trans
    ((lintegral_liminf_le (u := 𝓝[>] (0 : ℝ)) (fun ε ↦ (hf ε).1)).trans_eq ?_)
  · simpa only [Set.indicator, Pi.one_apply] using hj q
  · simp_rw [fun ε ↦ (hf ε).2]
    exact ENNReal.liminf_const_mul_of_ne_top ENNReal.ofReal_ne_top

end Integration

variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
local notation "p" => baseProjection g
local notation "Φ" => geodesicFlow g
local notation "I" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle I M
local notation "RB" => RiemannianBundle (fun x : M ↦ TangentSpace I x)
local notation "R²" => ℝ × ℝ
local notation "J₂" => 𝓘(ℝ, ℝ × ℝ)
open GrassmannianEquidistribution (UnitTangent)
open scoped RealInnerProductSpace

private def weight (T : M → S → S) (ε : ℝ) (q : S × S) :=
  (if gDist g (p q.1) (p q.2) < ε then 1 / (π * ε ^ 2) else 0) *
    √(1 - sDot g q.1 (T (p q.1) q.2) ^ 2)

private theorem weight_spec (T : M → S → S) (hT : Measurable (Function.uncurry T)) (ε : ℝ) :
    Measurable (weight g T ε) ∧ ∃ C, ∀ q, weight g T ε q ∈ Icc 0 C := by
  let _ : RB := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric I M
  constructor
  · have hd : Continuous (fun q : S × S ↦ gDist g (p q.1) (p q.2)) := by
      simp_rw [gDist_eq_dist g]
      exact ((p).continuous.comp continuous_fst).dist ((p).continuous.comp continuous_snd)
    refine Measurable.mul (Measurable.ite (measurableSet_lt hd.measurable measurable_const)
      measurable_const measurable_const) ?_
    have h : Measurable (fun q : S × S ↦ √(1 - sDot g q.1 q.2 ^ 2)) := by
      have he : (fun q : S × S ↦ √(1 - sDot g q.1 q.2 ^ 2)) = fun q : S × S ↦
          if p q.2 = p q.1 then UnitTangent.absoluteSine («I» := I) q.1 q.2 else 1 := by
        funext q
        rcases q with ⟨⟨⟨x,u⟩,hu⟩,⟨⟨y,v⟩,hv⟩⟩
        change _ = if y = x then _ else _
        by_cases e : y = x
        · subst y
          simp only [sDot, UnitTangent.absoluteSine, ↓reduceDIte, ↓reduceIte]
          change √(1 - ⟪u,v⟫ ^ 2) = √(1 - ⟪v,u⟫ ^ 2)
          rw [real_inner_comm]
        · simp [sDot,e,Ne.symm e]
      rw [he]
      exact Measurable.ite (isClosed_eq ((p).continuous.comp continuous_snd)
        ((p).continuous.comp continuous_fst)).measurableSet
        (UnitTangent.measurable_absoluteSine («I» := I) (M := M)) measurable_const
    exact h.comp (measurable_fst.prodMk
      (hT.comp (((p).continuous.measurable.comp measurable_fst).prodMk measurable_snd)))
  · refine ⟨1 / (π * ε ^ 2), fun q ↦ ?_⟩
    unfold weight
    split
    · exact ⟨by positivity, mul_le_of_le_one_right (by positivity)
        (Real.sqrt_le_one.mpr (sub_le_self _ (sq_nonneg _)))⟩
    · rw [zero_mul]
      exact ⟨le_rfl, by positivity⟩

/-- A positive Gram determinant makes the two time columns invertible. -/
private theorem time_invertible {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] (hd : finrank ℝ E = 2) (u v : E) (hu : ‖u‖ = 1) (hv : ‖v‖ = 1)
    (hs : 0 < √(1 - ⟪u,v⟫ ^ 2)) (A : R² →L[ℝ] E)
    (hA : ∀ k : R², A k = k.1 • u - k.2 • v) : A.IsInvertible := by
  have hinj : Function.Injective A := by
    apply (injective_iff_map_eq_zero A).mpr
    rintro ⟨a,b⟩ hab
    rw [hA, sub_eq_zero] at hab
    have h₁ := congrArg (fun y ↦ ⟪u,y⟫) hab
    have h₂ := congrArg (fun y ↦ ⟪y,v⟫) hab
    simp only [real_inner_smul_right, real_inner_smul_left, real_inner_self_eq_norm_sq,
      hu,hv,one_pow,mul_one] at h₁ h₂
    have h₃ : a * (1 - ⟪u,v⟫ ^ 2) = 0 := by
      linear_combination h₁ - ⟪u,v⟫ * h₂
    have ha := (mul_eq_zero.mp h₃).resolve_right (Real.sqrt_pos.mp hs).ne'
    exact Prod.ext ha (by simpa [ha] using h₂.symm)
  have hdim : finrank ℝ (ℝ × ℝ) = finrank ℝ E := by simp [finrank_prod, hd]
  have hsur := (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
    hdim (f := A.toLinearMap)).mp hinj
  exact ⟨(LinearEquiv.ofBijective A.toLinearMap ⟨hinj,hsur⟩).toContinuousLinearEquiv,rfl⟩

private theorem solve_times {X E : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [CompleteSpace X] [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    (hd : finrank ℝ E = 2) (u v : E) (hu : ‖u‖ = 1) (hv : ‖v‖ = 1)
    (hs : 0 < √(1 - ⟪u,v⟫ ^ 2)) (x : X) (D : X × R² → E)
    (hD : ContDiffAt ℝ 1 D (x,0))
    (he : ∀ᶠ t : R² in 𝓝 0, D (x,t) = t.1 • u - t.2 • v) :
    ∃ τ : X → R², Tendsto τ (𝓝 x) (𝓝 0) ∧ ∀ᶠ y in 𝓝 x, D (y,τ y) = 0 := by
  have h := hD.hasStrictFDerivAt_fderiv one_ne_zero
  have hi : (fderiv ℝ D (x,0) ∘L .inr ℝ X R²).IsInvertible := by
    apply time_invertible hd u v hu hv hs
    let A := (ContinuousLinearMap.fst ℝ ℝ ℝ).smulRight u -
      (ContinuousLinearMap.snd ℝ ℝ ℝ).smulRight v
    have h' := h.hasFDerivAt.comp (0 : R²) (hasFDerivAt_prodMk_right x 0)
    have he' : D ∘ Prod.mk x =ᶠ[𝓝 0] A := he
    rw [h'.unique (A.hasFDerivAt.congr_of_eventuallyEq he')]
    exact fun _ ↦ rfl
  refine ⟨_, h.tendsto_implicitFunctionOfProdDomain hi, ?_⟩
  have h0 : D (x,0) = 0 := by simpa using he.self_of_nhds
  exact (h.eventually_apply_implicitFunctionOfProdDomain hi).mono fun _ hy ↦ hy.trans h0

section Persistence

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "V" => B × B

/- Use the ambient tangent bundle chart so that the initial velocity is a free parameter. -/
omit [Fact (finrank ℝ B = 2)] in
private theorem endpoint_chart (a : S) :
    ∃ (e : S → V) (Y : V × ℝ → M), ContinuousAt e a ∧
      ContMDiffAt 𝓘(ℝ, (B × B) × ℝ) I 1 Y (e a,0) ∧
      ∀ᶠ z in 𝓝 a, ∀ t : ℝ, Y (e z,t) = p (Φ t z) := by
  let _ : RB := ⟨g.toRiemannianMetric⟩
  let c := extChartAt (I).tangent a.val
  let e (z : S) := c z.val
  let Y (q : V × ℝ) := maximalGeodesic I M (c.symm q.1).proj (c.symm q.1).snd q.2
  have he : c.symm (e a) = a.val := c.left_inv (mem_extChartAt_source _)
  refine ⟨e,Y,(continuousAt_extChartAt («I» := (I).tangent) a.val).comp
    continuous_subtypeVal.continuousAt, ?_, ?_⟩
  · have ht : c.target ∈ 𝓝 (e a) :=
      mem_interior_iff_mem_nhds.mp
        ((I).tangent.isInteriorPoint_iff.mp BoundarylessManifold.isInteriorPoint)
    have hc : ContMDiffAt 𝓘(ℝ, B × B) (I).tangent 1 c.symm (e a) :=
      (contMDiffOn_extChartAt_symm _).contMDiffAt ht
    have hγ := (contMDiffOn_maximalGeodesic («I» := I) (M := M)).contMDiffAt
      (x := (a.val,0)) (isOpen_setOfPred_mem_geodesicInterval.mem_nhds zero_mem_geodesicInterval)
    exact (hγ.of_le (show (1 : ℕ∞ω) ≤ (∞ : ℕ∞ω) by simp)).comp_of_eq
      ((hc.comp_of_eq contDiffAt_fst.contMDiffAt rfl).prodMk contDiffAt_snd.contMDiffAt)
      (Prod.ext he rfl)
  · filter_upwards [continuous_subtypeVal.continuousAt
      (extChartAt_source_mem_nhds («I» := (I).tangent) a.val)] with z hz
    intro t
    unfold Y e
    dsimp only
    rw [c.left_inv hz]
    exact (congrArg (fun q : TM ↦ q.proj)
      (UnitTangent.velocity_lift («I» := I) z t)).symm

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] in
private theorem normal_coordinates (x : M) :
    letI : RB := ⟨g.toRiemannianMetric⟩
    ∃ L : M → TangentSpace I x, ContMDiffAt I 𝓘(ℝ, TangentSpace I x) 1 L x ∧
      (∀ᶠ y in 𝓝 x, riemannianExp I M x (L y) = y) ∧
      ∀ u : TangentSpace I x, ∀ᶠ t : ℝ in 𝓝 0, L (riemannianExp I M x (t • u)) = t • u := by
  let _ : RB := ⟨g.toRiemannianMetric⟩
  have h := isLocalDiffeomorphAt_riemannianExp_of_prodMk (zero_mem_expDomain x)
    (isLocalDiffeomorphAt_prodMk_proj_riemannianExp_zeroSection («I» := I) x)
  refine ⟨h.localInverse, ?_, ?_, fun u ↦ ?_⟩
  · simpa using h.contMDiffAt_localInverse.of_le (show (1 : ℕ∞ω) ≤ (∞ : ℕ∞ω) by simp)
  · simpa only [riemannianExp_zero] using! h.localInverse_eventuallyEq_right
  · have ht : Tendsto (fun t : ℝ ↦ t • u) (𝓝 0) (𝓝 0) := by
      simpa using! (continuous_id.smul (continuous_const (y := u))).tendsto (0 : ℝ)
    exact ht.eventually h.localInverse_eventuallyEq_left

/- In normal coordinates the central geodesic is exactly linear in its time. -/
omit [Fact (finrank ℝ B = 2)] in
private theorem in_coordinates (x : M) (u : TangentSpace I x) :
    letI : RB := ⟨g.toRiemannianMetric⟩
    ∀ hu : ‖u‖ = 1, let a : S := ⟨⟨x,u⟩, hu⟩
    ∀ L : M → TangentSpace I x, ContMDiffAt I 𝓘(ℝ, TangentSpace I x) 1 L x →
      (∀ᶠ t : ℝ in 𝓝 0, L (riemannianExp I M x (t • u)) = t • u) →
      ∃ (e : S → V) (Y : V × ℝ → TangentSpace I x), ContinuousAt e a ∧
        ContDiffAt ℝ 1 Y (e a,0) ∧ (∀ᶠ z in 𝓝 a, ∀ t : ℝ, Y (e z,t) = L (p (Φ t z))) ∧
        ∀ᶠ t : ℝ in 𝓝 0, Y (e a,t) = t • u := by
  let _ : RB := ⟨g.toRiemannianMetric⟩
  intro hu
  let a : S := ⟨⟨x,u⟩,hu⟩
  intro _ L hL hrad
  obtain ⟨e,F,he,hF,hEq⟩ := endpoint_chart g a
  refine ⟨e,L ∘ F,he,?_,hEq.mono (fun z hz t ↦ congrArg L (hz t)),?_⟩
  · have h0 : F (e a,0) = x := by rw [hEq.self_of_nhds, Flow.map_zero_apply]; rfl
    exact contMDiffAt_iff_contDiffAt.mp (hL.comp_of_eq hF h0)
  · filter_upwards [hrad] with t ht
    rw [Function.comp_apply, hEq.self_of_nhds]
    rw [riemannianExp_smul] at ht
    have h := congrArg (fun q : TM ↦ q.proj) (UnitTangent.velocity_lift («I» := I) a t)
    exact (congrArg L h).trans ht

private theorem near_meeting (a b : S) (he : p a = p b) (hs : 0 < √(1 - sDot g a b ^ 2)) :
    ∃ τ : S × S → R², Tendsto τ (𝓝 (a,b)) (𝓝 0) ∧
      ∀ᶠ q in 𝓝 (a,b), p (Φ (τ q).1 q.1) = p (Φ (τ q).2 q.2) := by
  let _ : RB := ⟨g.toRiemannianMetric⟩
  rcases a with ⟨⟨x,u⟩,hu⟩
  rcases b with ⟨⟨y,v⟩,hv⟩
  change x = y at he
  subst y
  simp only [sDot] at hs
  change 0 < √(1 - ⟪u,v⟫ ^ 2) at hs
  let a : S := ⟨⟨x,u⟩,hu⟩
  let b : S := ⟨⟨x,v⟩,hv⟩
  obtain ⟨L,hL,hr,hl⟩ := normal_coordinates g x
  obtain ⟨e,Y,he,hY,heY,hy⟩ := in_coordinates g x u hu L hL (hl u)
  obtain ⟨f,Z,hf,hZ,hfZ,hz⟩ := in_coordinates g x v hv L hL (hl v)
  let c := (e a,f b)
  let D (r : (V × V) × R²) := Y (r.1.1,r.2.1) - Z (r.1.2,r.2.2)
  have hd : ContDiffAt ℝ 1 D (c,0) :=
    (hY.comp (c,0) (contDiffAt_fst.fst.prodMk contDiffAt_snd.fst)).sub
      (hZ.comp (c,0) (contDiffAt_fst.snd.prodMk contDiffAt_snd.snd))
  have hlin : ∀ᶠ t : R² in 𝓝 0, D (c,t) = t.1 • u - t.2 • v := by
    filter_upwards [(continuous_fst.tendsto (0 : R²)).eventually hy,
      (continuous_snd.tendsto (0 : R²)).eventually hz] with t ht ht'
    exact congrArg₂ (· - ·) ht ht'
  have hdim : finrank ℝ (TangentSpace I x) = 2 := Fact.out («p» := finrank ℝ B = 2)
  obtain ⟨τ,hτ,hdτ⟩ := solve_times hdim u v hu hv hs c D hd hlin
  let C (q : S × S) := (e q.1,f q.2)
  have hC : Tendsto C (𝓝 (a,b)) (𝓝 c) :=
    (he.tendsto.comp (continuous_fst.tendsto (a,b))).prodMk_nhds
      (hf.tendsto.comp (continuous_snd.tendsto (a,b)))
  let t := τ ∘ C
  have ht : Tendsto t (𝓝 (a,b)) (𝓝 0) := hτ.comp hC
  have h₁ : Tendsto (fun q ↦ p (Φ (t q).1 q.1)) (𝓝 (a,b)) (𝓝 x) := by
    have h := ((p).continuous.comp (Φ).cont').tendsto (0,a)
    simp only [Function.comp_apply,Function.uncurry_apply_pair,Flow.map_zero_apply] at h
    exact h.comp (ht.fst_nhds.prodMk_nhds (continuous_fst.tendsto (a,b)))
  have h₂ : Tendsto (fun q ↦ p (Φ (t q).2 q.2)) (𝓝 (a,b)) (𝓝 x) := by
    have h := ((p).continuous.comp (Φ).cont').tendsto (0,b)
    simp only [Function.comp_apply,Function.uncurry_apply_pair,Flow.map_zero_apply] at h
    exact h.comp (ht.snd_nhds.prodMk_nhds (continuous_snd.tendsto (a,b)))
  refine ⟨t,ht,?_⟩
  filter_upwards [hC.eventually hdτ, (continuous_fst.tendsto (a,b)).eventually heY,
    (continuous_snd.tendsto (a,b)).eventually hfZ,h₁.eventually hr,h₂.eventually hr]
    with q hq hq₁ hq₂ h₁' h₂'
  have eq : Y (e q.1,(t q).1) = Z (f q.2,(t q).2) := sub_eq_zero.mp hq
  rw [hq₁,hq₂] at eq
  exact h₁'.symm.trans ((congrArg (riemannianExp I M x) eq).trans h₂')

-- Same-base continuity, as in the local Jacobian argument.
omit [Fact (finrank ℝ B = 2)] [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
private theorem sDot_cont :
    ContinuousOn (fun q : S × S ↦ sDot g q.1 q.2) {q | p q.1 = p q.2} := by
  let _ : RB := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  rw [continuousOn_iff_continuous_domRestrict]
  let X := {q : S × S // p q.1 = p q.2}
  let b (q : X) := q.val.1.val.proj
  let v (q : X) : TangentSpace I (b q) :=
    (show q.val.2.val.proj = b q from q.property.symm) ▸ q.val.2.val.snd
  have he (q : X) : (⟨b q, v q⟩ : TM) = q.val.2.val := by
    rcases q with ⟨⟨⟨⟨x,u⟩,hu⟩,⟨⟨y,w⟩,hw⟩⟩,h⟩
    change x = y at h
    subst y
    rfl
  have h1 : Continuous (fun q : X ↦ q.val.1.val) := by fun_prop
  have h2 : Continuous (fun q : X ↦ (⟨b q, v q⟩ : TM)) := by
    simp_rw [he]
    fun_prop
  have hc := Continuous.inner_bundle (b := b) (v := fun q ↦ q.val.1.val.snd) (w := v) h1 h2
  refine hc.congr fun q ↦ ?_
  change _ = sDot g q.val.1 q.val.2
  rw [sDot, dite_eq_left (show q.val.1.val.proj = q.val.2.val.proj from q.property)]
  rfl

private def meetings (s : ℝ) := {q : S × S | {t : R² | t ∈ Ioo 0 s ×ˢ Ioo 0 s ∧
    p (Φ t.1 q.1) = p (Φ t.2 q.2) ∧ 0 < √(1 - sDot g (Φ t.1 q.1) (Φ t.2 q.2) ^ 2)}.Nonempty}

private theorem open_meetings (s : ℝ) : IsOpen (meetings g s) := by
  rw [isOpen_iff_mem_nhds]
  rintro ⟨z,w⟩ ⟨⟨a,b⟩,ht,he,hs⟩
  let A := Φ a z
  let B' := Φ b w
  obtain ⟨τ,hτ,hm⟩ := near_meeting g A B' he hs
  let C (q : S × S) := (Φ a q.1,Φ b q.2)
  have hC : Tendsto C (𝓝 (z,w)) (𝓝 (A,B')) :=
    (((Φ).continuous_toFun a).comp continuous_fst).prodMk
      (((Φ).continuous_toFun b).comp continuous_snd) |>.tendsto (z,w)
  let t := τ ∘ C
  have h : Tendsto t (𝓝 (z,w)) (𝓝 0) := hτ.comp hC
  have htime : Tendsto (fun q ↦ t q + (a,b)) (𝓝 (z,w)) (𝓝 (a,b)) := by
    simpa only [zero_add] using h.add (tendsto_const_nhds (x := (a,b)))
  let U (q : S × S) := Φ (t q).1 (C q).1
  let W (q : S × S) := Φ (t q).2 (C q).2
  have hU : Tendsto U (𝓝 (z,w)) (𝓝 A) := by
    simpa only [Prod.fst_zero,Flow.map_zero_apply] using!
      (((Φ).continuous continuous_fst continuous_snd).tendsto (0,A)).comp
        (h.fst_nhds.prodMk_nhds hC.fst_nhds)
  have hW : Tendsto W (𝓝 (z,w)) (𝓝 B') := by
    simpa only [Prod.snd_zero,Flow.map_zero_apply] using!
      (((Φ).continuous continuous_fst continuous_snd).tendsto (0,B')).comp
        (h.snd_nhds.prodMk_nhds hC.snd_nhds)
  have hd : Tendsto (fun q ↦ sDot g (U q) (W q)) (𝓝 (z,w)) (𝓝 (sDot g A B')) :=
    (sDot_cont g (A,B') he).tendsto.comp
      (tendsto_nhdsWithin_iff.mpr ⟨hU.prodMk_nhds hW,hC.eventually hm⟩)
  have hpos := ((tendsto_const_nhds (x := (1 : ℝ))).sub (hd.pow 2)).sqrt
  filter_upwards [htime.eventually ((isOpen_Ioo.prod isOpen_Ioo).mem_nhds ht),
    hC.eventually hm,hpos.eventually (lt_mem_nhds hs)] with q hq heq hsq
  refine ⟨t q + (a,b),hq,?_⟩
  simp only [Prod.fst_add,Prod.snd_add,Flow.map_add]
  exact ⟨heq,hsq⟩

end Persistence

local notation "A₀" => (area g : Measure M)

/-- Fatou and independent time shifts bound the short-crossing mass by `s²` times the lower
limit of the spatial kernel integrals. -/
theorem crossingFatou (χ : surfaceEuler B M < 0) (hg : NoConjugatePoints g)
    (ν : FiniteMeasure S) (_hr : ν.toMeasure.map (reversal g) = ν.toMeasure)
    (hi : ∀ t : ℝ, ν.toMeasure.map (Φ t) = ν.toMeasure)
    (_hm : ν.toMeasure.map p = A₀) (s : ℝ) (T : M → S → S) :
    let dot (z w : S) : ℝ :=
      if h : z.val.proj = w.val.proj then
        g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0
    let sine (z w : S) := √(1 - dot z w ^ 2)
    let Short (s : ℝ) := 0 < s ∧ ∃ r : ℝ, r > 3 * s ∧ ∀ z w : S, p z = p w →
      ∀ a : ℝ, a ∈ Ioo 0 r → ∀ b : ℝ, b ∈ Ioo 0 r → p (Φ a z) = p (Φ b w) → z = w ∧ a = b
    let hits (s : ℝ) (z w : S) := {t : ℝ × ℝ | t ∈ Ioo 0 s ×ˢ Ioo 0 s ∧
      p (Φ t.1 z) = p (Φ t.2 w) ∧ 0 < sine (Φ t.1 z) (Φ t.2 w)}
    let d (x y : M) := sInf {t : ℝ | 0 ≤ t ∧ ∃ z : S, p z = x ∧ p (Φ t z) = y}
    let Transport (T : M → S → S) :=
      Measurable (Function.uncurry T) ∧ ∃ r : ℝ, r > (0 : ℝ) ∧ ∀ w : S, ∀ x : M, d (p w) x < r →
        (p w = x → T x w = w) ∧ (p w ≠ x →
          ∃ (z : S) (v : ℝ → S), p z = p w ∧ p (Φ (d (p w) x) z) = x ∧
            v 0 = w ∧ v (d (p w) x) = T x w ∧ Continuous v ∧
            ∀ t : ℝ, p (v t) = p (Φ t z) ∧ dot (v t) (Φ t z) = dot w z)
    let ball (ε : ℝ) (x y : M) := if d x y < ε then 1 / (π * ε ^ 2) else 0
    let kernel (T : M → S → S) (ε : ℝ) (z w : S) :=
      ball ε (p z) (p w) * sine z (T (p z) w)
    let crossing := (ν.toMeasure.prod ν.toMeasure) {q : S × S | (hits s q.1 q.2).Nonempty}
    Short s → Transport T →
      crossing ≤ ENNReal.ofReal (s ^ 2) * liminf (fun ε ↦
        ENNReal.ofReal (∫ z, ∫ w, kernel T ε z w ∂ν.toMeasure ∂ν.toMeasure)) (𝓝[>] 0) := by
  intro dot sine Short hits d Transport ball kernel crossing hs hT
  exact integrate_crossings ν.toMeasure (Φ) s (Φ).cont'.measurable hi hs.1
    (meetings g s) (open_meetings g s).measurableSet (weight g T) (weight_spec g T hT.1)
    (fun q ↦ GrassmannianYangyang.crossingJacobian g χ hg s T q.1 q.2 hs hT)

end GrassmannianYangyang.Provider
