module

public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.Geometry.Manifold.Riemannian.Distance
public import TauCeti.Geometry.Manifold.Riemannian.Distance.Length
public import TauCeti.Geometry.Manifold.Riemannian.Geodesic.HopfRinow
public import TauCeti.Geometry.Manifold.Riemannian.Geodesic.InjectivityRadius.Basic
public import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Exponential.VariableBase
public import TauCeti.Geometry.Manifold.VectorBundle.GramSchmidt

/-!
# Tangent-bundle frame rotations and normal-domain helpers

Reusable surface geometry helpers for constructing continuous local orthonormal frame rotations,
positive injectivity-radius normal domains, and short-segment transport witnesses on closed
Riemannian surfaces.
-/

@[expose] public noncomputable section

open Bundle Classical Filter MeasureTheory Module Set TauCeti TauCeti.Manifold
open scoped ContDiff ENNReal Manifold RealInnerProductSpace TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Library.Angular

universe u v

section Basic

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)

/-- Fibrewise inner product on `UnitSphere g`, zero across distinct basepoints. -/
def lbDot (g : SmoothMetric B M) (z w : UnitSphere g) : ℝ :=
  if h : z.val.proj = w.val.proj then g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0

/-- Minimal geodesic travel time between two points on `M`. -/
def lbDist (g : SmoothMetric B M) (x y : M) : ℝ :=
  sInf {t : ℝ | 0 ≤ t ∧ ∃ z : UnitSphere g,
    baseProjection g z = x ∧ baseProjection g (geodesicFlow g t z) = y}

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Piecewise gluing of a function continuous on an open set with a measurable function. -/
lemma measurable_piecewise_open_continuousOn {α β : Type*} [TopologicalSpace α]
    [MeasurableSpace α] [BorelSpace α] [TopologicalSpace β] [MeasurableSpace β] [BorelSpace β]
    {O : Set α} (hO : IsOpen O) {f h : α → β} (hf : ContinuousOn f O) (hh : Measurable h) :
    Measurable (O.piecewise f h) := by
  refine measurable_of_isOpen fun s hs ↦ ?_
  have hpre : O.piecewise f h ⁻¹' s = (O ∩ f ⁻¹' s) ∪ (Oᶜ ∩ h ⁻¹' s) := by
    ext x; by_cases hx : x ∈ O <;> simp [Set.piecewise, hx]
  rw [hpre]
  exact ((hf.isOpen_inter_preimage hO hs).measurableSet).union
    (hO.measurableSet.compl.inter (hh hs.measurableSet))

omit [MeasurableSpace M] [BorelSpace M] in
/-- On a closed connected Riemannian surface, minimal geodesic time equals `dist`. -/
lemma lbDist_eq_dist (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    letI := g.continuous_metric
    letI : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
    ∀ x y : M, lbDist g x y = dist x y := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
  have _ : CompleteSpace M := completeSpace_iff_isComplete_univ.mpr isCompact_univ.isComplete
  have hdim : finrank ℝ B = 2 := Fact.out
  intro x y
  let Sset : Set ℝ := {t : ℝ | 0 ≤ t ∧ ∃ z : UnitSphere g,
    baseProjection g z = x ∧ baseProjection g (geodesicFlow g t z) = y}
  have hmem : dist x y ∈ Sset := by
    refine ⟨dist_nonneg, ?_⟩
    by_cases hxy : x = y
    · subst hxy
      have hnt : Nontrivial (TangentSpace IB x) :=
        Module.nontrivial_of_finrank_pos (by change 0 < finrank ℝ B; omega)
      obtain ⟨v, hv⟩ := exists_ne (0 : TangentSpace IB x)
      refine ⟨⟨TotalSpace.mk' B x (‖v‖⁻¹ • v), by
        rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr hv)]⟩, rfl, ?_⟩
      rw [dist_self, Flow.map_zero_apply]; rfl
    · have hexp_univ : expDomain IB M x = univ :=
        ((tfae_expDomain_eq_univ (I := IB) x).out 3 1).mp ‹CompleteSpace M›
      obtain ⟨v, hv_exp, hv_norm⟩ :=
        exists_riemannianExp_eq_and_norm_eq_dist (I := IB) (M := M) hexp_univ y
      have hv0 : v ≠ 0 := fun h0 ↦ by
        rw [h0, norm_zero] at hv_norm; exact hxy (dist_eq_zero.mp hv_norm.symm)
      let u : TangentSpace IB x := ‖v‖⁻¹ • v
      refine ⟨⟨TotalSpace.mk' B x u, by
        rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr hv0)]⟩, rfl, ?_⟩
      change (GrassmannianEquidistribution.UnitTangent.flow IB M (dist x y) _).val.proj = y
      rw [GrassmannianEquidistribution.UnitTangent.velocity_lift]
      change maximalGeodesic IB M x u (dist x y) = y
      rw [← riemannianExp_smul (I := IB) x u (dist x y), ← hv_norm,
        show ‖v‖ • u = v by
          dsimp only [u]
          rw [smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.mpr hv0), one_smul],
        hv_exp]
  apply le_antisymm (csInf_le ⟨0, fun t (ht : t ∈ Sset) ↦ ht.1⟩ hmem)
  refine le_csInf ⟨dist x y, hmem⟩ ?_
  rintro t ⟨ht0, z, hzx, hzy⟩
  let γ : ℝ → M := fun s ↦ baseProjection g (geodesicFlow g s z)
  have hgeo := GrassmannianEquidistribution.UnitTangent.geodesic (I := IB) (M := M) z
  have hsmooth : ContMDiffOn 𝓘(ℝ) IB 1 γ (Icc 0 t) :=
    (hgeo.isGeodesicCurveOn.contMDiffOn.mono (subset_univ _)).of_le (by simp)
  have hγ0 : γ 0 = x := by dsimp only [γ]; rw [Flow.map_zero_apply]; exact hzx
  have hspeed : ∀ s ∈ Ioo 0 t, ‖curveVelocity IB γ s‖ = 1 := fun s _ ↦ by
    have hv := GrassmannianEquidistribution.UnitTangent.velocity_lift (I := IB) z s
    have hγeq : γ = fun r ↦ maximalGeodesic IB M z.val.proj z.val.snd r := funext fun r ↦ by
      change (GrassmannianEquidistribution.UnitTangent.flow IB M r z).val.proj = _
      rw [GrassmannianEquidistribution.UnitTangent.velocity_lift]
    rw [hγeq]
    exact (congrArg (fun q : TangentBundle IB M ↦ ‖q.snd‖) hv.symm).trans
      (GrassmannianEquidistribution.UnitTangent.flow IB M s z).property
  have hlen : Manifold.pathELength IB γ 0 t = ENNReal.ofReal (t - 0) :=
    TauCeti.Manifold.pathELength_eq_of_norm_curveVelocity_eq_one hspeed
  have hle := TauCeti.IsRiemannianManifold.dist_le_toReal_pathELength IB
    hsmooth hγ0 hzy ht0 (by rw [hlen]; exact ENNReal.ofReal_ne_top)
  simpa only [hlen, sub_zero, ENNReal.toReal_ofReal ht0] using hle

omit [MeasurableSpace M] [BorelSpace M] in
/-- Unit-speed geodesic flow is 1-Lipschitz in time for `dist`. -/
lemma dist_geodesicFlow_le (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    letI := g.continuous_metric
    letI : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
    ∀ (z : UnitSphere g) (t₁ t₂ : ℝ),
      dist (baseProjection g (geodesicFlow g t₁ z)) (baseProjection g (geodesicFlow g t₂ z)) ≤
        |t₁ - t₂| := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
  have hd := lbDist_eq_dist g
  intro z t₁ t₂
  suffices hle : ∀ (w : UnitSphere g) (a b : ℝ), a ≤ b →
      dist (baseProjection g (geodesicFlow g a w))
        (baseProjection g (geodesicFlow g b w)) ≤ b - a by
    rcases le_total t₁ t₂ with h | h
    · rw [abs_of_nonpos (sub_nonpos.mpr h), neg_sub]; exact hle z t₁ t₂ h
    · rw [dist_comm, abs_of_nonneg (sub_nonneg.mpr h)]; exact hle z t₂ t₁ h
  intro w a b hab
  rw [← hd]
  refine csInf_le ⟨0, fun t ht ↦ ht.1⟩ ⟨sub_nonneg.mpr hab, geodesicFlow g a w, rfl, ?_⟩
  change baseProjection g (geodesicFlow g (b - a) (geodesicFlow g a w)) =
    baseProjection g (geodesicFlow g b w)
  rw [← Flow.map_add, sub_add_cancel]

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] in
/-- Positive uniform normal-domain radius on a closed connected surface. -/
lemma exists_injRadius_pos (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    letI := g.continuous_metric
    letI : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
    ∃ r₀ : ℝ, 0 < r₀ ∧ ∀ q : M, IsNormalDomain IB M q (Metric.ball 0 r₀) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
  have _ : CompleteSpace M := completeSpace_iff_isComplete_univ.mpr isCompact_univ.isComplete
  have hinj_pos : 0 < injectivityRadius IB M := injectivityRadius_pos (I := IB) (M := M)
  obtain ⟨r₀, hr₀_pos, hr₀_lt⟩ :
      ∃ r₀ : ℝ, 0 < r₀ ∧ ENNReal.ofReal r₀ < injectivityRadius IB M := by
    by_cases htop : injectivityRadius IB M = ⊤
    · exact ⟨1, one_pos, by rw [htop]; exact ENNReal.ofReal_lt_top⟩
    · have hpos : 0 < (injectivityRadius IB M).toReal := ENNReal.toReal_pos hinj_pos.ne' htop
      refine ⟨(injectivityRadius IB M).toReal / 2, half_pos hpos, ?_⟩
      calc ENNReal.ofReal ((injectivityRadius IB M).toReal / 2)
          < ENNReal.ofReal (injectivityRadius IB M).toReal :=
            (ENNReal.ofReal_lt_ofReal_iff hpos).mpr (half_lt_self hpos)
        _ = injectivityRadius IB M := ENNReal.ofReal_toReal htop
  refine ⟨r₀, hr₀_pos, fun q ↦ isNormalDomain_ball_of_lt_injectivityRadiusAt hr₀_pos ?_⟩
  exact hr₀_lt.trans_le (injectivityRadius_le (I := IB) q)

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] in
/-- A uniform normal-domain radius yields a `Short` step size `s = r₀ / 4`. -/
lemma exists_short_from_normal (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    letI := g.continuous_metric
    letI : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
    ∀ r₀ : ℝ, 0 < r₀ → (∀ q : M, IsNormalDomain IB M q (Metric.ball 0 r₀)) →
      let s := r₀ / 4
      0 < s ∧ ∃ r : ℝ, r > 3 * s ∧ ∀ z w : UnitSphere g,
        baseProjection g z = baseProjection g w →
        ∀ a ∈ Ioo 0 r, ∀ b ∈ Ioo 0 r,
          baseProjection g (geodesicFlow g a z) = baseProjection g (geodesicFlow g b w) →
          z = w ∧ a = b := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
  intro r₀ hr₀ hnorm
  refine ⟨by linarith, r₀, by linarith, fun z w hzw a ha b hb hproj ↦ ?_⟩
  have hzeq : z.val.proj = w.val.proj := hzw
  have h1 : riemannianExp IB M z.val.proj (a • z.val.snd) =
      baseProjection g (geodesicFlow g a z) := by
    rw [riemannianExp_smul]
    change maximalGeodesic IB M z.val.proj z.val.snd a =
      (GrassmannianEquidistribution.UnitTangent.flow IB M a z).val.proj
    rw [GrassmannianEquidistribution.UnitTangent.velocity_lift]
  have h2 : riemannianExp IB M w.val.proj (b • w.val.snd) =
      baseProjection g (geodesicFlow g b w) := by
    rw [riemannianExp_smul]
    change maximalGeodesic IB M w.val.proj w.val.snd b =
      (GrassmannianEquidistribution.UnitTangent.flow IB M b w).val.proj
    rw [GrassmannianEquidistribution.UnitTangent.velocity_lift]
  have hnz : ‖z.val.snd‖ = 1 := z.property
  have hnw : ‖w.val.snd‖ = 1 := w.property
  cases z with | mk zv zp =>
  cases w with | mk wv wp =>
  cases zv with | mk zx zt =>
  cases wv with | mk wx wt =>
  dsimp only at hzeq h1 h2 hnz hnw hproj
  subst hzeq
  have ha_mem : a • zt ∈ Metric.ball (0 : TangentSpace IB zx) r₀ := by
    rw [Metric.mem_ball, dist_zero_right, norm_smul, Real.norm_of_nonneg ha.1.le, hnz, mul_one]
    exact ha.2
  have hb_mem : b • wt ∈ Metric.ball (0 : TangentSpace IB zx) r₀ := by
    rw [Metric.mem_ball, dist_zero_right, norm_smul, Real.norm_of_nonneg hb.1.le, hnw, mul_one]
    exact hb.2
  have hsmul : a • zt = b • wt := (hnorm zx).injOn ha_mem hb_mem (h1.trans (hproj.trans h2.symm))
  have hab : a = b := by
    have hn := congrArg norm hsmul
    rw [norm_smul, norm_smul, Real.norm_of_nonneg ha.1.le, Real.norm_of_nonneg hb.1.le,
      hnz, hnw, mul_one, mul_one] at hn
    exact hn
  subst hab
  have htv : zt = wt := smul_right_injective _ ha.1.ne' hsmul
  subst htv
  exact ⟨rfl, rfl⟩

end Basic

section TangentGeometry

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] in
/-- Continuity and inverse properties of the local logarithm map on normal balls. -/
lemma continuousAt_inv_exp (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    letI := g.continuous_metric
    letI : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
    haveI : Nonempty (TangentBundle IB M) := ⟨TotalSpace.mk' B (Classical.arbitrary M) 0⟩
    ∀ r₀ : ℝ, 0 < r₀ → (∀ q : M, IsNormalDomain IB M q (Metric.ball 0 r₀)) →
      let Ω : Set (TangentBundle IB M) := {u | ‖u.snd‖ < r₀}
      let E : TangentBundle IB M → M × M := fun u ↦ (u.proj, riemannianExp IB M u.proj u.snd)
      let L : M × M → TangentBundle IB M := Function.invFunOn E Ω
      ∀ q x : M, dist q x < r₀ →
        L (q, x) ∈ Ω ∧ (L (q, x)).proj = q ∧
          riemannianExp IB M (L (q, x)).proj (L (q, x)).snd = x ∧
          ‖(L (q, x)).snd‖ = dist q x ∧ ContinuousAt L (q, x) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
  have _ : Nonempty (TangentBundle IB M) := ⟨TotalSpace.mk' B (Classical.arbitrary M) 0⟩
  have _ : CompleteSpace M := completeSpace_iff_isComplete_univ.mpr isCompact_univ.isComplete
  intro r₀ hr₀ hnorm Ω E L q x hqx
  have hsub : ∀ p ∈ (univ : Set M), Metric.ball 0 r₀ ⊆ expDomain IB M p :=
    fun p _ ↦ (hnorm p).subset_expDomain
  have hloc_exp : ∀ p ∈ (univ : Set M),
      IsLocalDiffeomorphOn 𝓘(ℝ, TangentSpace IB p) IB ∞ (riemannianExp IB M p) (Metric.ball 0 r₀) :=
    fun p _ ↦ (hnorm p).isLocalDiffeomorphOn
  have hinj_exp : ∀ p ∈ (univ : Set M), InjOn (riemannianExp IB M p) (Metric.ball 0 r₀) :=
    fun p _ ↦ (hnorm p).injOn
  have hΩ_eq : {u : TangentBundle IB M | u.proj ∈ (univ : Set M) ∧ ‖u.snd‖ < r₀} = Ω := by
    ext u; simp [Ω]
  have hE_loc : IsLocalHomeomorphOn E Ω := by
    rw [← hΩ_eq]
    exact (isLocalDiffeomorphOn_prodMk_proj_riemannianExp hsub hloc_exp).isLocalHomeomorphOn
  have hE_inj : InjOn E Ω := by
    rw [← hΩ_eq]
    exact injOn_prodMk_proj_riemannianExp hinj_exp
  have hexp_univ : expDomain IB M q = univ :=
    ((tfae_expDomain_eq_univ (I := IB) q).out 3 1).mp ‹CompleteSpace M›
  obtain ⟨v, hv_exp, hv_norm⟩ :=
    exists_riemannianExp_eq_and_norm_eq_dist (I := IB) (M := M) hexp_univ x
  let u₀ : TangentBundle IB M := TotalSpace.mk' B q v
  have hu₀_mem : u₀ ∈ Ω := by show ‖v‖ < r₀; rw [hv_norm]; exact hqx
  have hu₀_eq : E u₀ = (q, x) := Prod.ext rfl hv_exp
  have hL_u₀ : L (q, x) = u₀ := by
    have h1 : E (L (q, x)) = (q, x) := Function.invFunOn_eq ⟨u₀, hu₀_mem, hu₀_eq⟩
    have h2 : L (q, x) ∈ Ω := Function.invFunOn_mem ⟨u₀, hu₀_mem, hu₀_eq⟩
    exact hE_inj h2 hu₀_mem (h1.trans hu₀_eq.symm)
  have hΩ_open : IsOpen Ω :=
    isOpen_lt (TauCeti.continuous_norm_bundle B (fun x : M ↦ TangentSpace IB x)) continuous_const
  obtain ⟨e₀, he₀_mem, he₀_eq⟩ := hE_loc u₀ hu₀_mem
  have hqx_tgt : (q, x) ∈ e₀.target := by
    rw [← hu₀_eq, he₀_eq]; exact e₀.map_source he₀_mem
  have hU_open : IsOpen (e₀.target ∩ e₀.symm ⁻¹' Ω) :=
    e₀.continuousOn_symm.isOpen_inter_preimage e₀.open_target hΩ_open
  have hqx_U : (q, x) ∈ e₀.target ∩ e₀.symm ⁻¹' Ω :=
    ⟨hqx_tgt, by simpa [← hu₀_eq, he₀_eq, e₀.left_inv he₀_mem] using hu₀_mem⟩
  have hev : L =ᶠ[𝓝 (q, x)] e₀.symm := by
    filter_upwards [hU_open.mem_nhds hqx_U] with y ⟨hy_tgt, hy_Ω⟩
    have hEy : E (e₀.symm y) = y := by rw [he₀_eq, e₀.right_inv hy_tgt]
    exact hE_inj (Function.invFunOn_mem ⟨e₀.symm y, hy_Ω, hEy⟩) hy_Ω
      ((Function.invFunOn_eq ⟨e₀.symm y, hy_Ω, hEy⟩).trans hEy.symm)
  have hcont : ContinuousAt L (q, x) := (e₀.continuousAt_symm hqx_tgt).congr hev.symm
  refine ⟨by rw [hL_u₀]; exact hu₀_mem, by rw [hL_u₀], ?_, ?_, hcont⟩
  · rw [hL_u₀]; exact hv_exp
  · rw [hL_u₀]; exact hv_norm

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Normalization of nonzero tangent vectors is continuous on the tangent bundle. -/
lemma continuousAt_normalize_tangent (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    letI := g.continuous_metric
    ∀ u₀ : TangentBundle IB M, ‖u₀.snd‖ ≠ 0 →
      ContinuousAt (fun u : TangentBundle IB M ↦
        TotalSpace.mk' B u.proj (‖u.snd‖⁻¹ • u.snd)) u₀ := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  intro u₀ hu₀
  let φ := trivializationAt B (fun x : M ↦ TangentSpace IB x) u₀.proj
  have hmem : u₀ ∈ φ.source := FiberBundle.mem_trivializationAt_proj_source
  have hnorm_cont : Continuous (fun u : TangentBundle IB M ↦ ‖u.snd‖) :=
    TauCeti.continuous_norm_bundle B (fun x : M ↦ TangentSpace IB x)
  have hinv_cont : ContinuousAt (fun u : TangentBundle IB M ↦ ‖u.snd‖⁻¹) u₀ :=
    hnorm_cont.continuousAt.inv₀ hu₀
  let F : TangentBundle IB M → TangentBundle IB M :=
    fun u ↦ TotalSpace.mk' B u.proj (‖u.snd‖⁻¹ • u.snd)
  have hF_src : ∀ u ∈ φ.source, F u ∈ φ.source := fun u hu ↦ by
    rw [φ.mem_source] at hu ⊢; exact hu
  have htriv : ContinuousAt (fun u ↦ φ (F u)) u₀ := by
    have hφu : ContinuousAt (fun u ↦ φ u) u₀ :=
      φ.continuousOn.continuousAt (φ.open_source.mem_nhds hmem)
    have hcomp : ContinuousAt (fun u : TangentBundle IB M ↦
        (u.proj, ‖u.snd‖⁻¹ • (φ u).2)) u₀ :=
      (FiberBundle.continuous_proj B (fun x : M ↦ TangentSpace IB x)).continuousAt.prodMk
        (hinv_cont.smul hφu.snd)
    refine hcomp.congr ?_
    filter_upwards [φ.open_source.mem_nhds hmem] with u hu
    have hbu : u.proj ∈ φ.baseSet := φ.mem_source.mp hu
    refine Prod.ext (φ.coe_fst (hF_src u hu)).symm ?_
    show ‖u.snd‖⁻¹ • (φ u).2 = (φ (F u)).2
    have h1 : (φ u).2 = φ.linearMapAt ℝ u.proj u.snd :=
      (congrFun (φ.coe_linearMapAt_of_mem hbu) u.snd).symm
    have h2 : (φ (F u)).2 = φ.linearMapAt ℝ u.proj (‖u.snd‖⁻¹ • u.snd) :=
      (congrFun (φ.coe_linearMapAt_of_mem hbu) (‖u.snd‖⁻¹ • u.snd)).symm
    rw [h1, h2, map_smul]
  have htgt : φ (F u₀) ∈ φ.target := φ.map_source (hF_src u₀ hmem)
  have hsymm : ContinuousAt (fun u ↦ φ.toOpenPartialHomeomorph.symm (φ (F u))) u₀ :=
    ContinuousAt.comp (g := φ.toOpenPartialHomeomorph.symm) (f := fun u ↦ φ (F u))
      (φ.toOpenPartialHomeomorph.continuousOn_symm.continuousAt (φ.open_target.mem_nhds htgt))
      htriv
  refine hsymm.congr ?_
  filter_upwards [φ.open_source.mem_nhds hmem] with u hu
  exact φ.left_inv (hF_src u hu)

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Coordinate expansion and Parseval identity in a 2D orthonormal tangent frame. -/
lemma orth_basis_2d_coords (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ {x : M} (e f : TangentSpace IB x),
      Orthonormal ℝ (fun k : Fin 2 ↦ if k = 0 then e else f) →
      ∀ v : TangentSpace IB x,
        v = ⟪v, e⟫ • e + ⟪v, f⟫ • f ∧ ‖v‖ ^ 2 = ⟪v, e⟫ ^ 2 + ⟪v, f⟫ ^ 2 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro x e f horth v
  have hdim : finrank ℝ (TangentSpace IB x) = 2 := by
    change finrank ℝ B = 2; exact Fact.out
  have hcard : Fintype.card (Fin 2) = finrank ℝ (TangentSpace IB x) := by
    rw [Fintype.card_fin, hdim]
  let f0 : Fin 2 → TangentSpace IB x := fun k ↦ if k = 0 then e else f
  have hli : LinearIndependent ℝ f0 := horth.linearIndependent
  let b : Module.Basis (Fin 2) ℝ (TangentSpace IB x) :=
    basisOfLinearIndependentOfCardEqFinrank hli hcard
  have hb0 : b 0 = e := by simp [b, f0]
  have hb1 : b 1 = f := by simp [b, f0]
  have hv : v = b.repr v 0 • e + b.repr v 1 • f := by
    have hsum := (b.sum_repr v).symm
    rw [Fin.sum_univ_two, hb0, hb1] at hsum; exact hsum
  have he1 : ‖e‖ = 1 := by simpa using horth.1 0
  have hf1 : ‖f‖ = 1 := by simpa using horth.1 1
  have hef : ⟪e, f⟫ = 0 := by simpa using horth.2 (show (0 : Fin 2) ≠ 1 by decide)
  have hfe : ⟪f, e⟫ = 0 := by rw [real_inner_comm]; exact hef
  have hc0 : ⟪v, e⟫ = b.repr v 0 := by
    calc ⟪v, e⟫ = ⟪b.repr v 0 • e + b.repr v 1 • f, e⟫ := by rw [← hv]
      _ = b.repr v 0 * ⟪e, e⟫ + b.repr v 1 * ⟪f, e⟫ := by
        rw [inner_add_left, real_inner_smul_left, real_inner_smul_left]
      _ = b.repr v 0 := by rw [real_inner_self_eq_norm_sq, he1, one_pow, hfe]; ring
  have hc1 : ⟪v, f⟫ = b.repr v 1 := by
    calc ⟪v, f⟫ = ⟪b.repr v 0 • e + b.repr v 1 • f, f⟫ := by rw [← hv]
      _ = b.repr v 0 * ⟪e, f⟫ + b.repr v 1 * ⟪f, f⟫ := by
        rw [inner_add_left, real_inner_smul_left, real_inner_smul_left]
      _ = b.repr v 1 := by rw [real_inner_self_eq_norm_sq, hf1, one_pow, hef]; ring
  refine ⟨by rw [hc0, hc1]; exact hv, ?_⟩
  rw [hc0, hc1]
  conv_lhs => rw [hv]
  rw [norm_add_sq_real, norm_smul, norm_smul, he1, hf1, mul_one, mul_one,
    real_inner_smul_left, real_inner_smul_right, hef, mul_zero, mul_zero, mul_zero, add_zero,
    Real.norm_eq_abs, Real.norm_eq_abs, sq_abs, sq_abs]

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Casting the fibre of a tangent vector along a basepoint equality yields the same point. -/
lemma totalSpace_eq_of_proj {u₁ u₂ : TangentBundle IB M} (hp : u₁.proj = u₂.proj) :
    TotalSpace.mk' B u₁.proj (hp.symm ▸ u₂.snd) = u₂ := by
  cases u₁; cases u₂; dsimp only at hp ⊢; subst hp; rfl

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Continuity into `UnitSphere g` is equivalent to continuity into `TangentBundle`. -/
lemma continuousAt_unitSphere_iff (g : SmoothMetric B M)
    {α : Type*} [TopologicalSpace α] {f : α → UnitSphere g} {a₀ : α} :
    ContinuousAt f a₀ ↔ ContinuousAt (fun a ↦ (f a).val) a₀ :=
  (Topology.IsInducing.mk (f := (Subtype.val : UnitSphere g → TangentBundle IB M))
    rfl).continuousAt_iff

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Fibrewise linear combinations of continuous tangent-bundle maps are continuous. -/
lemma continuousAt_linear_comb_tangent (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    letI := g.continuous_metric
    ∀ {α : Type*} [TopologicalSpace α] {a₀ : α}
      {u₁ u₂ : α → TangentBundle IB M} {c₁ c₂ : α → ℝ},
      (hproj : ∀ a, (u₁ a).proj = (u₂ a).proj) →
      ContinuousAt u₁ a₀ → ContinuousAt u₂ a₀ →
      ContinuousAt c₁ a₀ → ContinuousAt c₂ a₀ →
      ContinuousAt (fun a ↦ TotalSpace.mk' B (u₁ a).proj
        (c₁ a • (u₁ a).snd + c₂ a • ((hproj a).symm ▸ (u₂ a).snd))) a₀ := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  intro α _ a₀ u₁ u₂ c₁ c₂ hproj hu₁ hu₂ hc₁ hc₂
  let φ := trivializationAt B (fun x : M ↦ TangentSpace IB x) (u₁ a₀).proj
  have hmem₁ : u₁ a₀ ∈ φ.source := FiberBundle.mem_trivializationAt_proj_source
  have hmem₂ : u₂ a₀ ∈ φ.source := by
    rw [φ.mem_source, ← hproj a₀]; exact φ.mem_source.mp hmem₁
  let F : α → TangentBundle IB M := fun a ↦ TotalSpace.mk' B (u₁ a).proj
    (c₁ a • (u₁ a).snd + c₂ a • ((hproj a).symm ▸ (u₂ a).snd))
  have htriv : ContinuousAt (fun a ↦ φ (F a)) a₀ := by
    have hφ₁ : ContinuousAt (fun a ↦ φ (u₁ a)) a₀ :=
      (φ.continuousOn.continuousAt (φ.open_source.mem_nhds hmem₁)).comp hu₁
    have hφ₂ : ContinuousAt (fun a ↦ φ (u₂ a)) a₀ :=
      (φ.continuousOn.continuousAt (φ.open_source.mem_nhds hmem₂)).comp hu₂
    have hcomp : ContinuousAt (fun a ↦
        ((u₁ a).proj, c₁ a • (φ (u₁ a)).2 + c₂ a • (φ (u₂ a)).2)) a₀ :=
      ((FiberBundle.continuous_proj B (fun x : M ↦ TangentSpace IB x)).continuousAt.comp hu₁).prodMk
        ((hc₁.smul hφ₁.snd).add (hc₂.smul hφ₂.snd))
    refine hcomp.congr ?_
    filter_upwards [hu₁.preimage_mem_nhds (φ.open_source.mem_nhds hmem₁)] with a ha
    have hba : (u₁ a).proj ∈ φ.baseSet := φ.mem_source.mp ha
    have hFa : F a ∈ φ.source := by rw [φ.mem_source]; exact hba
    refine Prod.ext (φ.coe_fst hFa).symm ?_
    show c₁ a • (φ (u₁ a)).2 + c₂ a • (φ (u₂ a)).2 = (φ (F a)).2
    have h1 : (φ (u₁ a)).2 = φ.linearMapAt ℝ (u₁ a).proj (u₁ a).snd :=
      (congrFun (φ.coe_linearMapAt_of_mem hba) (u₁ a).snd).symm
    have h2 : (φ (u₂ a)).2 = φ.linearMapAt ℝ (u₁ a).proj ((hproj a).symm ▸ (u₂ a).snd) := by
      have hmk : TotalSpace.mk' B (u₁ a).proj ((hproj a).symm ▸ (u₂ a).snd) = u₂ a :=
        totalSpace_eq_of_proj (hproj a)
      have hlin := (congrFun (φ.coe_linearMapAt_of_mem (R := ℝ) hba)
        ((hproj a).symm ▸ (u₂ a).snd)).symm
      exact (congrArg (fun q ↦ (φ q).2) hmk.symm).trans hlin
    have h3 : (φ (F a)).2 = φ.linearMapAt ℝ (u₁ a).proj
        (c₁ a • (u₁ a).snd + c₂ a • ((hproj a).symm ▸ (u₂ a).snd)) :=
      (congrFun (φ.coe_linearMapAt_of_mem hba) _).symm
    rw [h1, h2, h3, map_add, map_smul, map_smul]
  have hFa₀ : F a₀ ∈ φ.source := by rw [φ.mem_source]; exact φ.mem_source.mp hmem₁
  have hsymm : ContinuousAt (fun a ↦ φ.toOpenPartialHomeomorph.symm (φ (F a))) a₀ :=
    ContinuousAt.comp (g := φ.toOpenPartialHomeomorph.symm) (f := fun a ↦ φ (F a))
      (φ.toOpenPartialHomeomorph.continuousOn_symm.continuousAt
        (φ.open_target.mem_nhds (φ.map_source hFa₀))) htriv
  refine hsymm.congr ?_
  filter_upwards [hu₁.preimage_mem_nhds (φ.open_source.mem_nhds hmem₁)] with a ha
  exact φ.left_inv (by rw [φ.mem_source]; exact φ.mem_source.mp ha)

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Fibrewise inner product `lbDot` is continuous along pairs with matching basepoints. -/
lemma continuousAt_lbDot (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    letI := g.continuous_metric
    ∀ {α : Type*} [TopologicalSpace α] {a₀ : α} {u₁ u₂ : α → UnitSphere g},
      (hproj : ∀ a, (u₁ a).val.proj = (u₂ a).val.proj) →
      ContinuousAt u₁ a₀ → ContinuousAt u₂ a₀ →
      ContinuousAt (fun a ↦ lbDot g (u₁ a) (u₂ a)) a₀ := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  intro α _ a₀ u₁ u₂ hproj hu₁ hu₂
  have h1 : ContinuousAt (fun a ↦ (u₁ a).val) a₀ := continuous_subtypeVal.continuousAt.comp hu₁
  have h2 : ContinuousAt (fun a ↦ (u₂ a).val) a₀ := continuous_subtypeVal.continuousAt.comp hu₂
  have hinner := ContinuousAt.inner_bundle (x := a₀)
    (v := fun a ↦ (u₁ a).val.snd)
    (w := fun a ↦ (hproj a).symm ▸ (u₂ a).val.snd) h1 ?_
  · refine hinner.congr (Eventually.of_forall fun a ↦ ?_)
    unfold lbDot; simp only [hproj a, ↓reduceDIte]; rfl
  · refine h2.congr (Eventually.of_forall fun a ↦ ?_)
    exact (totalSpace_eq_of_proj (hproj a)).symm

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Two unit normals to a unit tangent vector in dimension 2 differ by `±1`. -/
lemma orth_unit_2d_sign (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ {z n₁ n₂ : UnitSphere g} (h1 : z.val.proj = n₁.val.proj) (h2 : z.val.proj = n₂.val.proj),
      lbDot g z n₁ = 0 → lbDot g z n₂ = 0 →
      (lbDot g n₁ n₂ = 1 ∨ lbDot g n₁ n₂ = -1) ∧
      ((h1.symm.trans h2).symm ▸ n₂.val.snd : TangentSpace IB n₁.val.proj) =
        lbDot g n₁ n₂ • n₁.val.snd := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro z n₁ n₂ h1 h2 ho1 ho2
  have hz_n : ‖z.val.snd‖ = 1 := z.property
  have hn1_n : ‖n₁.val.snd‖ = 1 := n₁.property
  have hn2_n : ‖n₂.val.snd‖ = 1 := n₂.property
  cases z with | mk zv zp =>
  cases n₁ with | mk n1v n1p =>
  cases n₂ with | mk n2v n2p =>
  cases zv with | mk zx zt =>
  cases n1v with | mk n1x n1t =>
  cases n2v with | mk n2x n2t =>
  dsimp only at h1 h2 ho1 ho2 hz_n hn1_n hn2_n
  subst h1; subst h2
  unfold lbDot at ho1 ho2 ⊢
  simp only [↓reduceDIte] at ho1 ho2 ⊢
  have horth : Orthonormal ℝ (fun k : Fin 2 ↦ if k = 0 then zt else n1t) := by
    rw [orthonormal_iff_ite]; intro i j
    fin_cases i <;> fin_cases j <;> simp only [↓reduceIte, Fin.isValue, Fin.zero_eta,
      Fin.mk_one, Fin.one_eq_zero_iff, Nat.reduceEqDiff, Fin.reduceEq]
    · rw [real_inner_self_eq_norm_sq, hz_n, one_pow]
    · exact ho1
    · rw [real_inner_comm]; exact ho1
    · rw [real_inner_self_eq_norm_sq, hn1_n, one_pow]
  obtain ⟨hrep, hnsq⟩ := orth_basis_2d_coords g zt n1t horth n2t
  have ho2' : ⟪n2t, zt⟫ = 0 := by rw [real_inner_comm]; exact ho2
  rw [ho2', zero_smul, zero_add] at hrep
  rw [ho2', zero_pow two_ne_zero, zero_add, hn2_n, one_pow] at hnsq
  have hcomm : ⟪n2t, n1t⟫ = ⟪n1t, n2t⟫ := real_inner_comm n1t n2t
  have hsq : ⟪n1t, n2t⟫ ^ 2 = 1 := by rw [← hcomm]; exact hnsq.symm
  exact ⟨sq_eq_one_iff.mp hsq, by change n2t = ⟪n1t, n2t⟫ • n1t; rw [← hcomm]; exact hrep⟩

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Sum of squares of coordinates of a unit vector in an orthonormal tangent pair. -/
lemma pair_sq_eq_one (g : SmoothMetric B M)
    {w z n : UnitSphere g} (h1 : w.val.proj = z.val.proj) (h2 : z.val.proj = n.val.proj)
    (ho : lbDot g z n = 0) :
    lbDot g w z ^ 2 + lbDot g w n ^ 2 = 1 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  cases w with | mk wv wp =>
  cases z with | mk zv zp =>
  cases n with | mk nv np =>
  cases wv with | mk wx wt =>
  cases zv with | mk zx zt =>
  cases nv with | mk nx nt =>
  dsimp only at h1 h2 ho ⊢
  subst h1; subst h2
  unfold lbDot at ho ⊢; simp only [↓reduceDIte] at ho ⊢
  have horth : Orthonormal ℝ (fun k : Fin 2 ↦ if k = 0 then zt else nt) := by
    rw [orthonormal_iff_ite]; intro i j
    fin_cases i <;> fin_cases j <;> simp only [↓reduceIte, Fin.isValue, Fin.zero_eta,
      Fin.mk_one, Fin.one_eq_zero_iff, Nat.reduceEqDiff, Fin.reduceEq]
    · rw [real_inner_self_eq_norm_sq, zp, one_pow]
    · exact ho
    · rw [real_inner_comm]; exact ho
    · rw [real_inner_self_eq_norm_sq, np, one_pow]
  have hsq := (orth_basis_2d_coords g zt nt horth wt).2
  rw [wp, one_pow] at hsq; exact hsq.symm

end TangentGeometry

section RotAndScale

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
/-- Local `π/2`-rotation of a unit tangent vector using an orthonormal frame on `U`. -/
def rotUnit (g : SmoothMetric B M) (U : Set M)
    (u : Fin 2 → Π x : M, TangentSpace IB x)
    (horth : letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      ∀ x ∈ U, Orthonormal ℝ (fun k : Fin 2 ↦ u k x)) (z : UnitSphere g) :
    UnitSphere g :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  if hz : z.val.proj ∈ U then
    ⟨TotalSpace.mk' B z.val.proj
      ((-⟪z.val.snd, u 1 z.val.proj⟫) • u 0 z.val.proj +
        (⟪z.val.snd, u 0 z.val.proj⟫) • u 1 z.val.proj), by
      have ho : Orthonormal ℝ
          (fun k : Fin 2 ↦ if k = 0 then u 0 z.val.proj else u 1 z.val.proj) := by
        convert horth z.val.proj hz using 1; ext k; fin_cases k <;> rfl
      have hn0 : ‖u 0 z.val.proj‖ = 1 := (horth z.val.proj hz).1 0
      have hn1 : ‖u 1 z.val.proj‖ = 1 := (horth z.val.proj hz).1 1
      have h01 : ⟪u 0 z.val.proj, u 1 z.val.proj⟫ = 0 := (horth z.val.proj hz).2 (by decide)
      have hsq : ‖(-⟪z.val.snd, u 1 z.val.proj⟫) • u 0 z.val.proj +
          (⟪z.val.snd, u 0 z.val.proj⟫) • u 1 z.val.proj‖ ^ 2 = 1 := by
        rw [norm_add_sq_real, norm_smul, norm_smul, hn0, hn1, mul_one, mul_one,
          inner_smul_left, inner_smul_right, h01, mul_zero, mul_zero, mul_zero, add_zero,
          Real.norm_eq_abs, Real.norm_eq_abs, sq_abs, sq_abs, neg_sq]
        have h2 := (orth_basis_2d_coords g (u 0 z.val.proj) (u 1 z.val.proj) ho z.val.snd).2
        have hz1 : ‖z.val.snd‖ = 1 := z.property
        rw [hz1, one_pow] at h2; linarith
      nlinarith [norm_nonneg ((-⟪z.val.snd, u 1 z.val.proj⟫) • u 0 z.val.proj +
        (⟪z.val.snd, u 0 z.val.proj⟫) • u 1 z.val.proj)]⟩
  else z

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- On `U`, `rotUnit` preserves basepoints and is orthogonal to the input vector. -/
lemma rotUnit_props (g : SmoothMetric B M) (U : Set M)
    (u : Fin 2 → Π x : M, TangentSpace IB x)
    (horth : letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      ∀ x ∈ U, Orthonormal ℝ (fun k : Fin 2 ↦ u k x))
    (z : UnitSphere g) (hz : z.val.proj ∈ U) :
    (rotUnit g U u horth z).val.proj = z.val.proj ∧
      lbDot g z (rotUnit g U u horth z) = 0 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hval : (rotUnit g U u horth z).val = TotalSpace.mk' B z.val.proj
      ((-⟪z.val.snd, u 1 z.val.proj⟫) • u 0 z.val.proj +
        (⟪z.val.snd, u 0 z.val.proj⟫) • u 1 z.val.proj) := by
    simp only [rotUnit, hz, ↓reduceDIte]
  refine ⟨by rw [hval], ?_⟩
  generalize hr : rotUnit g U u horth z = r at hval ⊢
  cases r with | mk rv rp =>
  dsimp only at hval ⊢; subst hval
  unfold lbDot; simp only [↓reduceDIte]
  change ⟪z.val.snd, (-⟪z.val.snd, u 1 z.val.proj⟫) • u 0 z.val.proj +
    (⟪z.val.snd, u 0 z.val.proj⟫) • u 1 z.val.proj⟫ = 0
  rw [inner_add_right, inner_smul_right, inner_smul_right]; ring

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- `rotUnit` is continuous at points over an open local orthonormal frame domain. -/
lemma continuousAt_rotUnit (g : SmoothMetric B M) (U : Set M) (hU : IsOpen U)
    (u : Fin 2 → Π x : M, TangentSpace IB x)
    (hframe : IsLocalFrameOn IB B ∞ u U)
    (horth : letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      ∀ x ∈ U, Orthonormal ℝ (fun k : Fin 2 ↦ u k x))
    {z₀ : UnitSphere g} (hz₀ : z₀.val.proj ∈ U) :
    ContinuousAt (rotUnit g U u horth) z₀ := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  have hu0 : ContinuousAt (fun z : UnitSphere g ↦
      TotalSpace.mk' B z.val.proj (u 0 z.val.proj)) z₀ :=
    ContinuousAt.comp (g := fun x : M ↦ TotalSpace.mk' B x (u 0 x))
      (f := fun z : UnitSphere g ↦ z.val.proj)
      ((hframe.contMDiffOn 0).continuousOn.continuousAt (hU.mem_nhds hz₀))
      (baseProjection g).continuous.continuousAt
  have hu1 : ContinuousAt (fun z : UnitSphere g ↦
      TotalSpace.mk' B z.val.proj (u 1 z.val.proj)) z₀ :=
    ContinuousAt.comp (g := fun x : M ↦ TotalSpace.mk' B x (u 1 x))
      (f := fun z : UnitSphere g ↦ z.val.proj)
      ((hframe.contMDiffOn 1).continuousOn.continuousAt (hU.mem_nhds hz₀))
      (baseProjection g).continuous.continuousAt
  have hc0 : ContinuousAt (fun z : UnitSphere g ↦ ⟪z.val.snd, u 0 z.val.proj⟫) z₀ :=
    ContinuousAt.inner_bundle (x := z₀) (v := fun z : UnitSphere g ↦ z.val.snd)
      (w := fun z : UnitSphere g ↦ u 0 z.val.proj) continuous_subtypeVal.continuousAt hu0
  have hc1 : ContinuousAt (fun z : UnitSphere g ↦ -⟪z.val.snd, u 1 z.val.proj⟫) z₀ :=
    (ContinuousAt.inner_bundle (x := z₀) (v := fun z : UnitSphere g ↦ z.val.snd)
      (w := fun z : UnitSphere g ↦ u 1 z.val.proj) continuous_subtypeVal.continuousAt hu1).neg
  have hval : ContinuousAt (fun z : UnitSphere g ↦ (rotUnit g U u horth z).val) z₀ := by
    have hlc := continuousAt_linear_comb_tangent g (a₀ := z₀)
      (u₁ := fun z : UnitSphere g ↦ TotalSpace.mk' B z.val.proj (u 0 z.val.proj))
      (u₂ := fun z : UnitSphere g ↦ TotalSpace.mk' B z.val.proj (u 1 z.val.proj))
      (c₁ := fun z : UnitSphere g ↦ -⟪z.val.snd, u 1 z.val.proj⟫)
      (c₂ := fun z : UnitSphere g ↦ ⟪z.val.snd, u 0 z.val.proj⟫)
      (fun _ ↦ rfl) hu0 hu1 hc1 hc0
    refine hlc.congr ?_
    filter_upwards [(hU.preimage (baseProjection g).continuous).mem_nhds hz₀] with z hz
    have hzm : z.val.proj ∈ U := hz
    simp [rotUnit, hzm]
  exact (continuousAt_unitSphere_iff g).mpr hval

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Sign scaling (`σ = ±1`) of a unit tangent vector. -/
def scaleUnit (g : SmoothMetric B M) (σ : ℝ) (hσ : σ = 1 ∨ σ = -1)
    (z : UnitSphere g) : UnitSphere g :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  ⟨TotalSpace.mk' B z.val.proj (σ • z.val.snd), by
    change ‖σ • z.val.snd‖ = 1
    rw [norm_smul, Real.norm_eq_abs, show |σ| = 1 by rcases hσ with rfl | rfl <;> norm_num,
      one_mul]
    exact z.property⟩

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Sign scaling preserves basepoints and scales `lbDot` by `σ`. -/
lemma scaleUnit_props (g : SmoothMetric B M) (σ : ℝ) (hσ : σ = 1 ∨ σ = -1)
    (z : UnitSphere g) :
    (scaleUnit g σ hσ z).val.proj = z.val.proj ∧
      ∀ w : UnitSphere g, lbDot g w (scaleUnit g σ hσ z) = σ * lbDot g w z := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  refine ⟨rfl, fun w ↦ ?_⟩
  unfold lbDot
  by_cases h : w.val.proj = z.val.proj
  · simp only [scaleUnit, h, ↓reduceDIte]
    cases w with | mk wv wp =>
    cases z with | mk zv zp =>
    cases wv with | mk wx wt =>
    cases zv with | mk zx zt =>
    dsimp only at h ⊢; subst h
    exact inner_smul_right wt zt σ
  · simp only [scaleUnit, h, ↓reduceDIte, mul_zero]

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Sign scaling preserves continuity into `UnitSphere g`. -/
lemma continuousAt_scaleUnit (g : SmoothMetric B M) (σ : ℝ) (hσ : σ = 1 ∨ σ = -1)
    {α : Type*} [TopologicalSpace α] {a₀ : α} {f : α → UnitSphere g} (hf : ContinuousAt f a₀) :
    ContinuousAt (fun a ↦ scaleUnit g σ hσ (f a)) a₀ := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  have hlc := continuousAt_linear_comb_tangent g (a₀ := a₀)
    (u₁ := fun a ↦ (f a).val) (u₂ := fun a ↦ (f a).val)
    (c₁ := fun _ ↦ σ) (c₂ := fun _ ↦ (0 : ℝ)) (fun _ ↦ rfl)
    (continuous_subtypeVal.continuousAt.comp hf)
    (continuous_subtypeVal.continuousAt.comp hf) continuousAt_const continuousAt_const
  refine (continuousAt_unitSphere_iff g).mpr
    (hlc.congr (Eventually.of_forall fun a ↦ ?_))
  change TotalSpace.mk' B (f a).val.proj (σ • (f a).val.snd + (0 : ℝ) • (f a).val.snd) =
    TotalSpace.mk' B (f a).val.proj (σ • (f a).val.snd)
  rw [zero_smul, add_zero]

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Two unit normals at a common vector agree after scaling by their inner product. -/
lemma scaleUnit_eq_of_orth_sign (g : SmoothMetric B M)
    {z n₁ n₂ : UnitSphere g} (h1 : z.val.proj = n₁.val.proj) (h2 : z.val.proj = n₂.val.proj)
    (ho1 : lbDot g z n₁ = 0) (ho2 : lbDot g z n₂ = 0)
    (σ₁ : ℝ) (hσ₁ : σ₁ = 1 ∨ σ₁ = -1) :
    let s := lbDot g n₁ n₂
    have hs : s = 1 ∨ s = -1 := (orth_unit_2d_sign g h1 h2 ho1 ho2).1
    have hσ₂ : σ₁ * s = 1 ∨ σ₁ * s = -1 := by
      rcases hσ₁ with rfl | rfl <;> rcases hs with h | h <;> simp [h]
    scaleUnit g σ₁ hσ₁ n₁ = scaleUnit g (σ₁ * s) hσ₂ n₂ := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro s hs hσ₂
  have hvec := (orth_unit_2d_sign g h1 h2 ho1 ho2).2
  apply Subtype.ext
  cases z with | mk zv zp =>
  cases n₁ with | mk n1v n1p =>
  cases n₂ with | mk n2v n2p =>
  cases zv with | mk zx zt =>
  cases n1v with | mk n1x n1t =>
  cases n2v with | mk n2x n2t =>
  dsimp only at h1 h2 hvec ⊢
  subst h1; subst h2
  have hss : s * s = 1 := by rcases hs with h | h <;> simp [h]
  change TotalSpace.mk' B zx (σ₁ • n1t) = TotalSpace.mk' B zx ((σ₁ * s) • n2t)
  congr 1
  change n2t = s • n1t at hvec
  rw [hvec, smul_smul, mul_assoc, hss, mul_one]

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Unit linear combination `c • u + s • n` of an orthonormal tangent pair. -/
def linCombUnit (g : SmoothMetric B M) (u n : UnitSphere g)
    (hproj : u.val.proj = n.val.proj) (horth : lbDot g u n = 0)
    (c s : ℝ) (hcs : c ^ 2 + s ^ 2 = 1) : UnitSphere g :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  ⟨TotalSpace.mk' B u.val.proj (c • u.val.snd + s • (hproj.symm ▸ n.val.snd)), by
    have hnu : ‖u.val.snd‖ = 1 := u.property
    have hnn : ‖(hproj.symm ▸ n.val.snd : TangentSpace IB u.val.proj)‖ = 1 := by
      cases u with | mk uv up =>
      cases n with | mk nv np =>
      cases uv with | mk ux ut =>
      cases nv with | mk nx nt =>
      dsimp only at hproj ⊢; subst hproj; exact np
    have hun : ⟪u.val.snd, (hproj.symm ▸ n.val.snd : TangentSpace IB u.val.proj)⟫ = 0 := by
      unfold lbDot at horth; simp only [hproj, ↓reduceDIte] at horth; exact horth
    have hsq : ‖c • u.val.snd + s • (hproj.symm ▸ n.val.snd : TangentSpace IB u.val.proj)‖ ^ 2 =
        1 := by
      rw [norm_add_sq_real, norm_smul, norm_smul, hnu, hnn, mul_one, mul_one,
        inner_smul_left, inner_smul_right, hun, mul_zero, mul_zero, mul_zero, add_zero,
        Real.norm_eq_abs, Real.norm_eq_abs, sq_abs, sq_abs]
      exact hcs
    nlinarith [norm_nonneg (c • u.val.snd +
      s • (hproj.symm ▸ n.val.snd : TangentSpace IB u.val.proj))]⟩

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Expanding a unit vector in an orthonormal tangent pair recovers the vector. -/
lemma linCombUnit_self_eq (g : SmoothMetric B M)
    {w z n : UnitSphere g} (h1 : w.val.proj = z.val.proj) (h2 : z.val.proj = n.val.proj)
    (ho : lbDot g z n = 0) :
    linCombUnit g z n h2 ho (lbDot g w z) (lbDot g w n) (pair_sq_eq_one g h1 h2 ho) = w := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  apply Subtype.ext
  cases w with | mk wv wp =>
  cases z with | mk zv zp =>
  cases n with | mk nv np =>
  cases wv with | mk wx wt =>
  cases zv with | mk zx zt =>
  cases nv with | mk nx nt =>
  dsimp only [linCombUnit] at h1 h2 ho ⊢
  subst h1; subst h2
  unfold lbDot at ho ⊢; simp only [↓reduceDIte] at ho ⊢
  have horth : Orthonormal ℝ (fun k : Fin 2 ↦ if k = 0 then zt else nt) := by
    rw [orthonormal_iff_ite]; intro i j
    fin_cases i <;> fin_cases j <;> simp only [↓reduceIte, Fin.isValue, Fin.zero_eta,
      Fin.mk_one, Fin.one_eq_zero_iff, Nat.reduceEqDiff, Fin.reduceEq]
    · rw [real_inner_self_eq_norm_sq, zp, one_pow]
    · exact ho
    · rw [real_inner_comm]; exact ho
    · rw [real_inner_self_eq_norm_sq, np, one_pow]
  congr 1
  exact (orth_basis_2d_coords g zt nt horth wt).1.symm

end RotAndScale

section CoverAndGrid

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)

omit [MeasurableSpace M] [BorelSpace M] in
/-- Finite open cover with smooth orthonormal frames and uniform Lebesgue ball radius. -/
lemma exists_open_frame_cover (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    letI := g.continuous_metric
    letI : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
    ∀ r₀ : ℝ, 0 < r₀ →
      ∃ (n : ℕ) (U V : Fin n → Set M) (u : Fin n → Fin 2 → Π x : M, TangentSpace IB x)
        (r_cov : ℝ), 0 < r_cov ∧ r_cov ≤ r₀ ∧
        (∀ x : M, ∃ i : Fin n, x ∈ V i) ∧
        ∀ i : Fin n, IsOpen (U i) ∧ IsOpen (V i) ∧
          IsLocalFrameOn IB B ∞ (u i) (U i) ∧
          (∀ x ∈ U i, Orthonormal ℝ (fun k : Fin 2 ↦ u i k x)) ∧
          ∀ y ∈ V i, Metric.ball y r_cov ⊆ U i := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
  intro r₀ hr₀
  have hloc : ∀ x₀ : M, ∃ U : Set M, IsOpen U ∧ x₀ ∈ U ∧
      ∃ u : Fin 2 → Π x : M, TangentSpace IB x,
        IsLocalFrameOn IB B ∞ u U ∧ ∀ x ∈ U, Orthonormal ℝ (fun k ↦ u k x) := by
    intro x₀
    obtain ⟨U, hU, hx₀, v, hv_frame, hv_orth⟩ :=
      TauCeti.exists_isLocalFrameOn_orthonormal (I := IB) (F := B)
        (V := fun x : M ↦ TangentSpace IB x) (n := ∞) x₀
    let eFin : Fin 2 ≃ Fin (finrank ℝ B) := finCongr (Fact.out (p := finrank ℝ B = 2)).symm
    refine ⟨U, hU, hx₀, fun k x ↦ v (eFin k) x, ?_, fun x hx ↦ (hv_orth x hx).comp _ eFin.injective⟩
    refine ⟨fun hx ↦ (hv_frame.linearIndependent hx).comp _ eFin.injective, fun {x} hx ↦ ?_,
      fun k ↦ hv_frame.contMDiffOn (eFin k)⟩
    have hrange : Set.range (fun k : Fin 2 ↦ v (eFin k) x) = Set.range (fun j ↦ v j x) := by
      ext y; simp only [Set.mem_range]
      exact ⟨fun ⟨k, hk⟩ ↦ ⟨eFin k, hk⟩, fun ⟨j, hj⟩ ↦ ⟨eFin.symm j, by simpa using hj⟩⟩
    rw [hrange]; exact hv_frame.generating hx
  choose U₀ hU₀_open hx₀_mem u₀ hu₀_frame hu₀_orth using hloc
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover U₀ hU₀_open
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx₀_mem x⟩)
  let eIdx : Fin t.card ≃ t := t.equivFin.symm
  let U : Fin t.card → Set M := fun i ↦ U₀ (eIdx i).1
  let u : Fin t.card → Fin 2 → Π x : M, TangentSpace IB x := fun i ↦ u₀ (eIdx i).1
  have hU_open : ∀ i, IsOpen (U i) := fun i ↦ hU₀_open (eIdx i).1
  have hcover : (univ : Set M) ⊆ ⋃ i : Fin t.card, U i := by
    intro x hx
    obtain ⟨y, hy⟩ := mem_iUnion.mp (ht hx)
    obtain ⟨hy_t, hxy⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨eIdx.symm ⟨y, hy_t⟩, by simpa [U] using hxy⟩
  obtain ⟨c, hc_pos, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ hU_open hcover
  let r_cov : ℝ := min (c / 2) r₀
  have hr_cov_pos : 0 < r_cov := lt_min (half_pos hc_pos) hr₀
  let V : Fin t.card → Set M :=
    fun i ↦ if (U i)ᶜ = ∅ then univ else {y : M | r_cov < Metric.infDist y (U i)ᶜ}
  refine ⟨t.card, U, V, u, r_cov, hr_cov_pos, min_le_right _ _, fun x ↦ ?_, fun i ↦ ?_⟩
  · obtain ⟨i, hi⟩ := hleb x (mem_univ x)
    refine ⟨i, ?_⟩
    dsimp only [V]
    split_ifs with hne
    · exact mem_univ x
    · have hle : c ≤ Metric.infDist x (U i)ᶜ :=
        (Metric.le_infDist (Set.ne_empty_iff_nonempty.mp hne)).mpr fun q hq ↦ by
          by_contra hlt; push Not at hlt
          exact hq (hi (by simpa [Metric.mem_ball, dist_comm] using hlt))
      exact ((min_le_left _ _).trans_lt (half_lt_self hc_pos)).trans_le hle
  · refine ⟨hU_open i, ?_, hu₀_frame (eIdx i).1, hu₀_orth (eIdx i).1, fun y hy q hq ↦ ?_⟩
    · dsimp only [V]; split_ifs
      · exact isOpen_univ
      · exact isOpen_lt continuous_const (Metric.continuous_infDist_pt _)
    · dsimp only [V] at hy
      split_ifs at hy with hne
      · have hUuniv : U i = univ := compl_empty_iff.mp hne
        rw [hUuniv]; exact mem_univ q
      · by_contra hqU
        have hy' : r_cov < Metric.infDist y (U i)ᶜ := hy
        have hle : Metric.infDist y (U i)ᶜ ≤ dist y q := Metric.infDist_le_dist_of_mem hqU
        have hlt : dist y q < r_cov := by simpa [Metric.mem_ball, dist_comm] using hq
        linarith

omit [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
/-- A continuous unit normal agreeing with `rotUnit` at `0` agrees on `[0, L]`. -/
lemma normal_agree_on_Icc (g : SmoothMetric B M) (U : Set M) (hU : IsOpen U)
    (u : Fin 2 → Π x : M, TangentSpace IB x) (hframe : IsLocalFrameOn IB B ∞ u U)
    (horth : letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      ∀ x ∈ U, Orthonormal ℝ (fun k : Fin 2 ↦ u k x))
    (z : UnitSphere g) (N : ℝ → UnitSphere g) (hN_cont : Continuous N)
    (hN_proj : ∀ t : ℝ, (N t).val.proj = (geodesicFlow g t z).val.proj)
    (hN_orth : ∀ t : ℝ, lbDot g (geodesicFlow g t z) (N t) = 0)
    (hN_0 : N 0 = rotUnit g U u horth z) (L : ℝ) (hL0 : 0 ≤ L)
    (hU_L : ∀ t ∈ Icc 0 L, (geodesicFlow g t z).val.proj ∈ U) :
    N L = rotUnit g U u horth (geodesicFlow g L z) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  have hΦ_cont : Continuous (fun t : ℝ ↦ geodesicFlow g t z) :=
    (GrassmannianEquidistribution.UnitTangent.flow IB M).continuous continuous_id continuous_const
  let r0 : ℝ → UnitSphere g := fun t ↦ rotUnit g U u horth (geodesicFlow g t z)
  let f : ℝ → ℝ := fun t ↦ lbDot g (r0 t) (N t)
  have hUopen : IsOpen ((fun s ↦ (geodesicFlow g s z).val.proj) ⁻¹' U) :=
    hU.preimage ((baseProjection g).continuous.comp hΦ_cont)
  have hf_cont : ContinuousOn f (Icc 0 L) := fun t ht ↦ by
    have hr0_cont : ContinuousAt r0 t :=
      ContinuousAt.comp (g := rotUnit g U u horth) (f := fun s ↦ geodesicFlow g s z)
        (continuousAt_rotUnit g U hU u hframe horth (hU_L t ht)) hΦ_cont.continuousAt
    have hinner := ContinuousAt.inner_bundle (x := t)
      (v := fun s ↦ (r0 s).val.snd)
      (w := fun s ↦ if h : (r0 s).val.proj = (N s).val.proj then h.symm ▸ (N s).val.snd else 0)
      (continuous_subtypeVal.continuousAt.comp hr0_cont)
      ((continuous_subtypeVal.continuousAt.comp hN_cont.continuousAt).congr (by
        filter_upwards [hUopen.mem_nhds (hU_L t ht)] with s hs
        have hps : (r0 s).val.proj = (N s).val.proj :=
          (rotUnit_props g U u horth (geodesicFlow g s z) hs).1.trans (hN_proj s).symm
        simp only [hps, ↓reduceDIte]
        exact (totalSpace_eq_of_proj hps).symm))
    exact (hinner.congr (by
      filter_upwards [hUopen.mem_nhds (hU_L t ht)] with s hs
      have hps : (r0 s).val.proj = (N s).val.proj :=
        (rotUnit_props g U u horth (geodesicFlow g s z) hs).1.trans (hN_proj s).symm
      dsimp only [f]; unfold lbDot; simp only [hps, ↓reduceDIte]; rfl)).continuousWithinAt
  have hf_pm : ∀ t ∈ Icc 0 L, f t = 1 ∨ f t = -1 := fun t ht ↦ by
    have hp1 := rotUnit_props g U u horth (geodesicFlow g t z) (hU_L t ht)
    exact (orth_unit_2d_sign g hp1.1.symm (hN_proj t).symm hp1.2 (hN_orth t)).1
  have hf0 : f 0 = 1 := by
    have h0 : N 0 = r0 0 := by simpa [r0, Flow.map_zero_apply] using hN_0
    dsimp only [f]; rw [h0]; unfold lbDot; simp only [↓reduceDIte]
    change ⟪(r0 0).val.snd, (r0 0).val.snd⟫ = 1
    rw [real_inner_self_eq_norm_sq, (r0 0).property, one_pow]
  have hfL : f L = 1 := by
    rcases hf_pm L ⟨hL0, le_rfl⟩ with h1 | hm1
    · exact h1
    · exfalso
      have h0_mem : (0 : ℝ) ∈ Icc (f L) (f 0) := ⟨by linarith, by linarith⟩
      obtain ⟨t, ht, hft⟩ := intermediate_value_Icc' hL0 hf_cont h0_mem
      rcases hf_pm t ht with h | h <;> linarith
  have hp1 := rotUnit_props g U u horth (geodesicFlow g L z) (hU_L L ⟨hL0, le_rfl⟩)
  have hsc := scaleUnit_eq_of_orth_sign g hp1.1.symm (hN_proj L).symm
    hp1.2 (hN_orth L) 1 (Or.inl rfl)
  have h1 : scaleUnit g 1 (Or.inl rfl) (r0 L) = r0 L := by apply Subtype.ext; simp [scaleUnit]
  have h2 : scaleUnit g (1 * lbDot g (r0 L) (N L))
      (by rw [show lbDot g (r0 L) (N L) = 1 from hfL, mul_one]; exact Or.inl rfl) (N L) = N L := by
    apply Subtype.ext; simp [scaleUnit, show lbDot g (r0 L) (N L) = 1 from hfL]
  exact h2.symm.trans (hsc.symm.trans h1)

end CoverAndGrid

end GrassmannianYangyang.Library.Angular
