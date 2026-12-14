module

public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Provider.Paper.MixedIntersectionBound.DeckFreeness
import GrassmannianEquidistribution.Paper.Definitions.Geometry.Geodesic
import GrassmannianYangyang.Library.Jacobi.ClosedGeodesics
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import TauCeti.Geometry.Manifold.ContMDiff.Sqrt
import TauCeti.Topology.VectorBundle.Smul

/-!
# Target-arclength reparametrization and local normal frames for mixed crossings

Reparametrizes a lifted `g`-geodesic globally by `h`-arclength, constructs a countable cover
by open intervals carrying continuous `h`-unit normal frames, and provides the 2D unit-circle
angle witness for non-collinear unit tangent vectors.
-/

@[expose] public noncomputable section

open Bundle Classical Filter MeasureTheory Module Set TauCeti TauCeti.Manifold
open scoped ContDiff ENNReal Manifold RealInnerProductSpace Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider.MixedIntersectionBound

/-- In a 2D real inner product space, any unit vector not equal to `± u` has a polar angle
`θ ∈ (0, 2π) \ {π}` in any orthonormal basis `(u, n)`. -/
theorem exists_angle_of_not_collinear {V : Type*} [NormedAddCommGroup V]
    [InnerProductSpace ℝ V] [FiniteDimensional ℝ V] (hdim : finrank ℝ V = 2)
    {u n w : V} (hu : ⟪u, u⟫ = 1) (hn : ⟪n, n⟫ = 1) (hun : ⟪u, n⟫ = 0)
    (hw : ⟪w, w⟫ = 1) (hwu : w ≠ u) (hwneg : w ≠ -u) :
    ∃ θ ∈ Ioo (0 : ℝ) (2 * Real.pi), θ ≠ Real.pi ∧ w = Real.cos θ • u + Real.sin θ • n := by
  have hnu : ⟪n, u⟫ = 0 := by rw [real_inner_comm, hun]
  let α : ℝ := ⟪u, w⟫
  let β : ℝ := ⟪n, w⟫
  let r : V := w - α • u - β • n
  have hru : ⟪u, r⟫ = 0 := by
    simp only [r, α, β, inner_sub_right, inner_smul_right, hu, hun]; ring
  have hrn : ⟪n, r⟫ = 0 := by
    simp only [r, α, β, inner_sub_right, inner_smul_right, hn, hnu]; ring
  have hr0 : r = 0 := by
    by_contra hrne
    let e : V := ‖r‖⁻¹ • r
    have he : ⟪e, e⟫ = 1 := by
      rw [show e = ‖r‖⁻¹ • r from rfl, real_inner_smul_left, real_inner_smul_right,
        real_inner_self_eq_norm_sq]
      field_simp [norm_ne_zero_iff.mpr hrne]
    have hue : ⟪u, e⟫ = 0 := by simp [e, inner_smul_right, hru]
    have hne : ⟪n, e⟫ = 0 := by simp [e, inner_smul_right, hrn]
    have heu : ⟪e, u⟫ = 0 := by rw [real_inner_comm, hue]
    have hen : ⟪e, n⟫ = 0 := by rw [real_inner_comm, hne]
    have horth : Orthonormal ℝ ![u, n, e] := by
      rw [orthonormal_iff_ite]
      intro i j
      fin_cases i <;> fin_cases j <;>
        first | exact hu | exact hn | exact he | exact hun | exact hnu |
          exact hue | exact hne | exact heu | exact hen
    have hle := horth.linearIndependent.fintype_card_le_finrank
    simp [hdim] at hle
  have hw_eq : w = α • u + β • n := by
    have h1 : w - (α • u + β • n) = 0 := by rw [← sub_sub]; exact hr0
    exact sub_eq_zero.mp h1
  have hsq : α ^ 2 + β ^ 2 = 1 := by
    have h := hw
    rw [hw_eq, inner_add_left, inner_add_right, inner_add_right] at h
    simp only [real_inner_smul_left, real_inner_smul_right, hu, hn, hun, hnu] at h
    linarith
  have hβ_ne : β ≠ 0 := by
    intro hβ0
    rw [hβ0, zero_pow two_ne_zero, add_zero, sq_eq_one_iff] at hsq
    rcases hsq with h1 | hm1
    · exact hwu (by rw [hw_eq, h1, hβ0, one_smul, zero_smul, add_zero])
    · exact hwneg (by rw [hw_eq, hm1, hβ0, neg_one_smul, zero_smul, add_zero])
  have hα_lt : α < 1 := by nlinarith [sq_pos_of_ne_zero hβ_ne]
  have hα_gt : -1 < α := by nlinarith [sq_pos_of_ne_zero hβ_ne]
  have hcos : Real.cos (Real.arccos α) = α := Real.cos_arccos hα_gt.le hα_lt.le
  have hsin : Real.sin (Real.arccos α) = |β| := by
    rw [Real.sin_arccos, show 1 - α ^ 2 = β ^ 2 by linarith, Real.sqrt_sq_eq_abs]
  have hpos_arc : 0 < Real.arccos α := Real.arccos_pos.mpr hα_lt
  have hlt_pi : Real.arccos α < Real.pi := Real.arccos_lt_pi.mpr hα_gt
  rcases lt_or_gt_of_ne hβ_ne with hβ_neg | hβ_pos
  · refine ⟨2 * Real.pi - Real.arccos α, ⟨by linarith, by linarith⟩, by linarith, ?_⟩
    rw [Real.cos_two_pi_sub, Real.sin_two_pi_sub, hcos, hsin, abs_of_neg hβ_neg, neg_neg, hw_eq]
  · refine ⟨Real.arccos α, ⟨hpos_arc, by linarith⟩, hlt_pi.ne, ?_⟩
    rw [hcos, hsin, abs_of_pos hβ_pos, hw_eq]

private theorem exists_nonzero_orthogonal
    {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
    (hdim : finrank ℝ V = 2) (u : V) (hu : u ≠ 0) :
    ∃ n : V, n ≠ 0 ∧ ⟪u, n⟫ = 0 := by
  have hlt : finrank ℝ (Submodule.span ℝ ({u} : Set V)) < finrank ℝ V := by
    rw [hdim]
    exact (finrank_span_singleton hu).trans_lt (by norm_num)
  have hne : (Submodule.span ℝ ({u} : Set V))ᗮ ≠ ⊥ := by
    intro hbot
    have hadd := Submodule.finrank_add_finrank_orthogonal (Submodule.span ℝ ({u} : Set V))
    rw [hbot, finrank_bot, add_zero] at hadd
    omega
  obtain ⟨n, hn_mem, hn_ne⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hne
  exact ⟨n, hn_ne, by
    rw [real_inner_comm]
    exact (Submodule.mem_orthogonal' _ _).mp hn_mem u (Submodule.mem_span_singleton_self u)⟩

private theorem norm_normalize_of_pos
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (h : SmoothMetric B M) (x : M) (v : TangentSpace 𝓘(ℝ, B) x)
    (hp : 0 < h.inner x v v) :
    letI : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨h.toRiemannianMetric⟩
    ‖(Real.sqrt (h.inner x v v))⁻¹ • v‖ = 1 := by
  let _ : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨h.toRiemannianMetric⟩
  rw [h.unit_iff ⟨x, (Real.sqrt (h.inner x v v))⁻¹ • v⟩]
  change h.inner x ((Real.sqrt (h.inner x v v))⁻¹ • v) ((Real.sqrt (h.inner x v v))⁻¹ • v) = 1
  rw [h.fiber_square_smul, inv_pow, Real.sq_sqrt hp.le, inv_mul_cancel₀ hp.ne']

private theorem exists_local_unit_normal_at
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (h : SmoothMetric B M) (x : ℝ → M) (hx : Continuous x)
    (u : ℝ → UnitSphere h) (hu : Continuous u) (hux : ∀ s, (u s).val.proj = x s) (s₀ : ℝ) :
    ∃ (a b : ℝ) (normal : ℝ → UnitSphere h),
      s₀ ∈ Ioo a b ∧ ContinuousOn normal (Ioo a b) ∧
      ∀ s ∈ Ioo a b, (normal s).val.proj = x s ∧
        h.inner (x s) (u s).val.snd (normal s).val.snd = 0 := by
  let IB := 𝓘(ℝ, B)
  let _ : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨h.toRiemannianMetric⟩
  have _ := h.continuous_metric
  let e := trivializationAt B (TangentSpace IB) (x s₀)
  have hx₀ : x s₀ ∈ e.baseSet := FiberBundle.mem_baseSet_trivializationAt' (x s₀)
  let U : Set ℝ := x ⁻¹' e.baseSet
  have hU_open : IsOpen U := e.open_baseSet.preimage hx
  obtain ⟨n₀, hn₀_ne, hn₀_orth⟩ := exists_nonzero_orthogonal (V := TangentSpace IB (x s₀))
    (Fact.out : finrank ℝ B = 2)
    (u s₀).val.snd (h.unit_ne_zero (u s₀))
  let w₀ : B := (e ⟨x s₀, n₀⟩).2
  let w_raw (s : ℝ) : TangentSpace IB (x s) := e.symm (x s) w₀
  have hmaps_base (f : ℝ → B) : MapsTo (fun s : ℝ ↦ (x s, f s)) U (e.baseSet ×ˢ univ) :=
    fun s hs ↦ ⟨hs, mem_univ _⟩
  have hsymm_cont (f : ℝ → B) (hf : ContinuousOn f U) :
      ContinuousOn (fun s ↦ TotalSpace.mk' B (x s) (e.symm (x s) (f s))) U :=
    e.continuousOn_symm.comp (hx.continuousOn.prodMk hf) (hmaps_base f)
  have hw_cont : ContinuousOn (fun s ↦ TotalSpace.mk' B (x s) (w_raw s)) U :=
    hsymm_cont (fun _ ↦ w₀) continuousOn_const
  let uvec (s : ℝ) : TangentSpace IB (x s) := (u s).val.snd
  have hu_val_eq (s : ℝ) : (TotalSpace.mk' B (x s) (uvec s) : TangentBundle IB M) = (u s).val :=
    TotalSpace.ext (hux s).symm HEq.rfl
  have hu_cont : ContinuousOn (fun s ↦ (TotalSpace.mk' B (x s) (uvec s) : TangentBundle IB M)) U :=
    (continuous_subtypeVal.comp hu).continuousOn.congr fun s _ ↦ hu_val_eq s
  let u_coord (s : ℝ) : B := (e (u s).val).2
  have hu_coord_cont : ContinuousOn u_coord U :=
    continuous_snd.comp_continuousOn
      (e.continuousOn.comp (continuous_subtypeVal.comp hu).continuousOn fun s hs ↦ by
        change (u s).val ∈ e.source; rw [e.source_eq]
        exact show (u s).val.proj ∈ e.baseSet by rw [hux s]; exact hs)
  let coef (s : ℝ) : ℝ := h.inner (x s) (w_raw s) (uvec s)
  have hcoef_cont : ContinuousOn coef U := hw_cont.inner_bundle hu_cont
  let n_coord (s : ℝ) : B := w₀ - coef s • u_coord s
  let n_raw (s : ℝ) : TangentSpace IB (x s) := e.symm (x s) (n_coord s)
  have hn_raw_cont : ContinuousOn (fun s ↦ TotalSpace.mk' B (x s) (n_raw s)) U :=
    hsymm_cont n_coord (continuousOn_const.sub (hcoef_cont.smul hu_coord_cont))
  have hn_raw_eq (s : ℝ) (hs : s ∈ U) : n_raw s = w_raw s - coef s • uvec s := by
    have hu_rec : e.symm (x s) (u_coord s) = uvec s := by
      have h1 := e.symm_apply_apply_mk hs (uvec s)
      simpa only [u_coord, hu_val_eq] using h1
    dsimp only [n_raw, w_raw, n_coord]
    rw [← e.symmL_apply (R := ℝ) hs, map_sub, map_smul, e.symmL_apply (R := ℝ) hs,
      e.symmL_apply (R := ℝ) hs, hu_rec]
  have hn_norm_cont : ContinuousOn (fun s ↦ h.inner (x s) (n_raw s) (n_raw s)) U :=
    hn_raw_cont.inner_bundle hn_raw_cont
  have hw_s₀ : w_raw s₀ = n₀ := e.symm_apply_apply_mk hx₀ n₀
  have hcoef_s₀ : coef s₀ = 0 := by
    change ⟪w_raw s₀, uvec s₀⟫ = 0
    rw [hw_s₀, real_inner_comm]
    exact hn₀_orth
  have hn_s₀_pos : 0 < h.inner (x s₀) (n_raw s₀) (n_raw s₀) := by
    rw [hn_raw_eq s₀ hx₀, hw_s₀, hcoef_s₀, zero_smul, sub_zero]
    exact h.pos (x s₀) n₀ hn₀_ne
  obtain ⟨δ, hδ, hball_sub⟩ := Metric.isOpen_iff.mp
    (hn_norm_cont.isOpen_inter_preimage hU_open isOpen_Ioi) s₀ ⟨hx₀, hn_s₀_pos⟩
  have hIoo_sub : Ioo (s₀ - δ) (s₀ + δ) ⊆
      U ∩ {s | 0 < h.inner (x s) (n_raw s) (n_raw s)} := fun s hs ↦
    hball_sub (by
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      exact ⟨by linarith [hs.1], by linarith [hs.2]⟩)
  let scale (s : ℝ) : ℝ := (Real.sqrt (h.inner (x s) (n_raw s) (n_raw s)))⁻¹
  let n_unit (s : ℝ) : TangentSpace IB (x s) := scale s • n_raw s
  have hn_unit_prop (s : ℝ) (hs : s ∈ Ioo (s₀ - δ) (s₀ + δ)) : ‖n_unit s‖ = 1 :=
    norm_normalize_of_pos h (x s) (n_raw s) (hIoo_sub hs).2
  let normal (s : ℝ) : UnitSphere h :=
    if hs : s ∈ Ioo (s₀ - δ) (s₀ + δ) then ⟨⟨x s, n_unit s⟩, hn_unit_prop s hs⟩ else u s
  refine ⟨s₀ - δ, s₀ + δ, normal, ⟨by linarith, by linarith⟩, ?_, ?_⟩
  · have hscale_cont : ContinuousOn scale (Ioo (s₀ - δ) (s₀ + δ)) :=
      ((hn_norm_cont.mono (hIoo_sub.trans inter_subset_left)).sqrt).inv₀
        fun s hs ↦ (Real.sqrt_pos.mpr (hIoo_sub hs).2).ne'
    have hval_cont : ContinuousOn (fun s ↦ TotalSpace.mk' B (x s) (n_unit s))
        (Ioo (s₀ - δ) (s₀ + δ)) :=
      (TauCeti.VectorBundle.continuous_smul ℝ B (TangentSpace IB : M → Type _)).comp_continuousOn
        (hscale_cont.prodMk (hn_raw_cont.mono (hIoo_sub.trans inter_subset_left)))
    have hval' : ContinuousOn (fun s ↦ (normal s).val) (Ioo (s₀ - δ) (s₀ + δ)) :=
      hval_cont.congr fun s hs ↦ by dsimp only [normal]; rw [dite_eq_left hs]
    exact continuousOn_iff_continuous_domRestrict.mpr
      ((continuousOn_iff_continuous_domRestrict.mp hval').subtype_mk _)
  · intro s hs
    have hne : normal s = ⟨⟨x s, n_unit s⟩, hn_unit_prop s hs⟩ := dite_eq_left hs
    have hu_inner : h.inner (x s) (u s).val.snd (u s).val.snd = 1 := by
      have h1 := h.unit_inner (u s)
      rwa [hux s] at h1
    refine ⟨by simp [hne], ?_⟩
    rw [hne]
    change ⟪uvec s, scale s • n_raw s⟫ = 0
    rw [hn_raw_eq s (hIoo_sub hs).1, inner_smul_right, inner_sub_right, inner_smul_right]
    have hwu : ⟪uvec s, w_raw s⟫ = coef s := real_inner_comm _ _
    have huu : ⟪uvec s, uvec s⟫ = 1 := hu_inner
    rw [hwu, huu, mul_one, sub_self, mul_zero]

/-- Cover `ℝ` by countably many open intervals carrying continuous `h`-unit normal frames along
a continuous `h`-unit tangent section. -/
theorem exists_local_unit_normal_cover
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (h : SmoothMetric B M) (x : ℝ → M) (hx : Continuous x)
    (u : ℝ → UnitSphere h) (hu : Continuous u) (hux : ∀ s, (u s).val.proj = x s) :
    ∃ (a b : ℕ → ℝ) (normal : ℕ → ℝ → UnitSphere h),
      (⋃ n : ℕ, Ioo (a n) (b n)) = univ ∧
      ∀ n : ℕ, ContinuousOn (normal n) (Ioo (a n) (b n)) ∧
        ∀ s ∈ Ioo (a n) (b n), (normal n s).val.proj = x s ∧
          h.inner (x s) (u s).val.snd (normal n s).val.snd = 0 := by
  choose a₀ b₀ norm₀ hmem hcont horth using
    fun s₀ : ℝ ↦ exists_local_unit_normal_at h x hx u hu hux s₀
  obtain ⟨S, hSc, hSunion⟩ := TopologicalSpace.isOpen_iUnion_countable
    (fun s₀ : ℝ ↦ Ioo (a₀ s₀) (b₀ s₀)) (fun _ ↦ isOpen_Ioo)
  have hS_ne : S.Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty.mp hemp, biUnion_empty] at hSunion
    have h0 : (0 : ℝ) ∈ ⋃ s₀ : ℝ, Ioo (a₀ s₀) (b₀ s₀) := mem_iUnion.mpr ⟨0, hmem 0⟩
    rw [← hSunion] at h0
    exact h0
  obtain ⟨seq, hseq⟩ := hSc.exists_eq_range hS_ne
  refine ⟨fun n ↦ a₀ (seq n), fun n ↦ b₀ (seq n), fun n ↦ norm₀ (seq n), ?_,
    fun n ↦ ⟨hcont (seq n), horth (seq n)⟩⟩
  ext t
  simp only [mem_iUnion, mem_univ, iff_true]
  have ht : t ∈ ⋃ s₀ ∈ S, Ioo (a₀ s₀) (b₀ s₀) := by
    rw [hSunion]
    exact mem_iUnion.mpr ⟨t, hmem t⟩
  obtain ⟨s₀, hs₀S, hts⟩ := mem_iUnion₂.mp ht
  rw [hseq] at hs₀S
  obtain ⟨n, rfl⟩ := hs₀S
  exact ⟨n, hts⟩

private theorem contDiff_symm_of_hasDerivAt_pos {σ τ speed : ℝ → ℝ}
    (hright : Function.RightInverse τ σ)
    (hτ_cont : Continuous τ) (hσ : ∀ s, HasDerivAt σ (speed s) s)
    (hspeed_sm : ContDiff ℝ ∞ speed) (hspeed_pos : ∀ s, 0 < speed s) :
    ContDiff ℝ ∞ τ ∧ ∀ u, HasDerivAt τ (speed (τ u))⁻¹ u := by
  have hτ_deriv (u : ℝ) : HasDerivAt τ (speed (τ u))⁻¹ u :=
    HasDerivAt.of_local_left_inverse hτ_cont.continuousAt
      (by simpa only [hright u] using hσ (τ u)) (hspeed_pos (τ u)).ne'
      (Eventually.of_forall hright)
  have hderiv : deriv τ = fun u ↦ (speed (τ u))⁻¹ := funext fun u ↦ (hτ_deriv u).deriv
  have hdiff : Differentiable ℝ τ := fun u ↦ (hτ_deriv u).differentiableAt
  refine ⟨contDiff_infty.mpr fun k ↦ ?_, hτ_deriv⟩
  induction k with
  | zero => exact contDiff_zero.mpr hτ_cont
  | succ k ih =>
    rw [Nat.cast_succ, contDiff_succ_iff_deriv]
    refine ⟨hdiff, by simp, ?_⟩
    rw [hderiv]
    exact ((hspeed_sm.of_le (by exact_mod_cast le_top)).comp ih).inv
      fun u ↦ (hspeed_pos (τ u)).ne'

private theorem integral_homeo_of_pos_bound {speed : ℝ → ℝ} (hspeed_cont : Continuous speed)
    {m₀ : ℝ} (hm₀_pos : 0 < m₀) (hm₀_le : ∀ s, m₀ ≤ speed s) :
    let σ : ℝ → ℝ := fun s ↦ ∫ r in (0 : ℝ)..s, speed r
    ∃ eσ : ℝ ≃ₜ ℝ, (∀ s, eσ s = σ s) ∧ StrictMono σ ∧ ∀ s, HasDerivAt σ (speed s) s := by
  intro σ
  have hσ_deriv (s : ℝ) : HasDerivAt σ (speed s) s :=
    intervalIntegral.integral_hasDerivAt_right
      (hspeed_cont.intervalIntegrable (μ := volume) 0 s)
      (hspeed_cont.stronglyMeasurableAtFilter volume (𝓝 s)) hspeed_cont.continuousAt
  have hσ_strict : StrictMono σ := strictMono_of_deriv_pos fun s ↦ by
    rw [(hσ_deriv s).deriv]; exact hm₀_pos.trans_le (hm₀_le s)
  have hσ_top : Tendsto σ atTop atTop := by
    refine tendsto_atTop_mono' atTop ?_ (tendsto_id.const_mul_atTop hm₀_pos)
    filter_upwards [eventually_ge_atTop (0 : ℝ)] with s hs
    have hle := intervalIntegral.integral_mono_on hs
      (continuous_const.intervalIntegrable (μ := volume) 0 s)
      (hspeed_cont.intervalIntegrable (μ := volume) 0 s) (fun r _ ↦ hm₀_le r)
    simpa only [intervalIntegral.integral_const, sub_zero, smul_eq_mul, mul_comm, id_eq] using hle
  have hσ_bot : Tendsto σ atBot atBot := by
    refine tendsto_atBot_mono' atBot ?_ (tendsto_id.const_mul_atBot hm₀_pos)
    filter_upwards [eventually_le_atBot (0 : ℝ)] with s hs
    have hle := intervalIntegral.integral_mono_on hs
      (continuous_const.intervalIntegrable (μ := volume) s 0)
      (hspeed_cont.intervalIntegrable (μ := volume) s 0) (fun r _ ↦ hm₀_le r)
    have hneg : σ s = -(∫ r in s..0, speed r) := intervalIntegral.integral_symm s 0
    rw [intervalIntegral.integral_const, smul_eq_mul] at hle
    dsimp only [id_eq]; linarith
  have hσ_cont : Continuous σ := continuous_iff_continuousAt.mpr fun s ↦ (hσ_deriv s).continuousAt
  have hσ_surj : Function.Surjective σ := by
    intro y
    obtain ⟨a, ha⟩ := ((hσ_bot.eventually (eventually_le_atBot y)).and
      (eventually_le_atBot (0 : ℝ))).exists
    obtain ⟨b, hb⟩ := ((hσ_top.eventually (eventually_ge_atTop y)).and
      (eventually_ge_atTop (0 : ℝ))).exists
    obtain ⟨s, _, hs⟩ := intermediate_value_Icc (ha.2.trans hb.2) hσ_cont.continuousOn ⟨ha.1, hb.1⟩
    exact ⟨s, hs⟩
  exact ⟨(StrictMono.orderIsoOfSurjective σ hσ_strict hσ_surj).toHomeomorph,
    fun _ ↦ rfl, hσ_strict, hσ_deriv⟩

/-- Global `h`-arclength reparametrization of a lifted `g`-geodesic `c` on the Poincaré disk. -/
theorem exists_arclength_reparametrization
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g h : SmoothMetric B M) [CompactSpace (UnitSphere g)] (p : C(Disk, M))
    (c : C(ℝ, Disk)) (v : UnitSphere g)
    (hc : ∀ s : ℝ, p (c s) = baseProjection g (geodesicFlow g s v)) :
    let speed : ℝ → ℝ := fun s ↦ Real.sqrt
      (h.inner (geodesicFlow g s v).val.proj (geodesicFlow g s v).val.snd
        (geodesicFlow g s v).val.snd)
    let σ : ℝ → ℝ := fun s ↦ ∫ r in (0 : ℝ)..s, speed r
    ∃ (eσ : ℝ ≃ₜ ℝ) (arc : C(ℝ, Disk)) (tangent : ℝ → UnitSphere h),
      (∀ s, eσ s = σ s) ∧ StrictMono σ ∧ (∀ s, HasDerivAt σ (speed s) s) ∧
      (∀ u, arc u = c (eσ.symm u)) ∧
      ContMDiff 𝓘(ℝ) 𝓘(ℝ, B) ∞ (p ∘ arc) ∧
      Continuous tangent ∧
      (∀ u, tangent u = radial g h (geodesicFlow g (eσ.symm u) v)) ∧
      (∀ u, (tangent u).val = tangentMap 𝓘(ℝ) 𝓘(ℝ, B) (p ∘ arc) ⟨u, 1⟩) := by
  let IB := 𝓘(ℝ, B)
  intro speed σ
  have hflow_sm : ContMDiff 𝓘(ℝ) IB.tangent ∞ (fun s : ℝ ↦ (geodesicFlow g s v).val) := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    have hl := GrassmannianEquidistribution.UnitTangent.smooth_sprayFlow (I := IB) (M := M)
    exact hl.comp (contMDiff_id.prodMk contMDiff_const)
  have hinner_pos (s : ℝ) :
      0 < h.inner (geodesicFlow g s v).val.proj (geodesicFlow g s v).val.snd
        (geodesicFlow g s v).val.snd :=
    h.pos _ _ (g.unit_ne_zero (geodesicFlow g s v))
  have hspeed_pos (s : ℝ) : 0 < speed s := Real.sqrt_pos.mpr (hinner_pos s)
  have hspeed_sm : ContDiff ℝ ∞ speed := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨h.toRiemannianMetric⟩
    have hin : ContMDiff 𝓘(ℝ) 𝓘(ℝ) ∞ (fun s : ℝ ↦
        inner ℝ (geodesicFlow g s v).val.snd (geodesicFlow g s v).val.snd) :=
      ContMDiff.inner_bundle (IB := IB) (IM := 𝓘(ℝ)) (F := B)
        (E := fun x : M ↦ TangentSpace IB x) (b := fun s ↦ (geodesicFlow g s v).val.proj)
        hflow_sm hflow_sm
    have hin' : ContDiff ℝ ∞ (fun s : ℝ ↦
        h.inner (geodesicFlow g s v).val.proj (geodesicFlow g s v).val.snd
          (geodesicFlow g s v).val.snd) := contMDiff_iff_contDiff.mp hin
    exact contDiff_infty.mpr fun k ↦
      (hin'.of_le (by exact_mod_cast le_top)).sqrt fun s ↦ (hinner_pos s).ne'
  obtain ⟨m₀, hm₀_pos, hm₀_le⟩ : ∃ m₀ : ℝ, 0 < m₀ ∧ ∀ s : ℝ, m₀ ≤ speed s := by
    let spSphere (z : UnitSphere g) : ℝ := Real.sqrt (h.inner z.val.proj z.val.snd z.val.snd)
    have hsp_cont : Continuous spSphere := by
      let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨h.toRiemannianMetric⟩
      have _ := h.continuous_metric
      exact (continuous_subtypeVal.inner_bundle continuous_subtypeVal).sqrt
    obtain ⟨z₀, _, hz₀_min⟩ := isCompact_univ.exists_isMinOn ⟨v, mem_univ v⟩ hsp_cont.continuousOn
    exact ⟨spSphere z₀, Real.sqrt_pos.mpr (h.pos _ _ (g.unit_ne_zero z₀)),
      fun s ↦ hz₀_min (mem_univ (geodesicFlow g s v))⟩
  obtain ⟨eσ, heσ, hσ_strict, hσ_deriv⟩ :=
    integral_homeo_of_pos_bound hspeed_sm.continuous hm₀_pos hm₀_le
  obtain ⟨hτ_sm, hτ_deriv⟩ := contDiff_symm_of_hasDerivAt_pos eσ.apply_symm_apply
    eσ.symm.continuous (fun s ↦ (hσ_deriv s).congr_of_eventuallyEq (Eventually.of_forall heσ))
    hspeed_sm hspeed_pos
  let arc : C(ℝ, Disk) := ⟨fun u ↦ c (eσ.symm u), c.continuous.comp eσ.symm.continuous⟩
  let γ_g : ℝ → M := fun s ↦ baseProjection g (geodesicFlow g s v)
  have hγ_sm : ContMDiff 𝓘(ℝ) IB ∞ γ_g :=
    (contMDiff_proj (fun x : M ↦ TangentSpace IB x)).comp hflow_sm
  have harc_eq : (p ∘ arc) = γ_g ∘ eσ.symm := funext fun u ↦ hc (eσ.symm u)
  let tangent : ℝ → UnitSphere h := fun u ↦ radial g h (geodesicFlow g (eσ.symm u) v)
  refine ⟨eσ, arc, tangent, heσ, hσ_strict, hσ_deriv, fun _ ↦ rfl,
    harc_eq ▸ hγ_sm.comp hτ_sm.contMDiff,
    (radial g h).continuous.comp
      (((geodesicFlow g).continuous continuous_id continuous_const).comp eσ.symm.continuous),
    fun _ ↦ rfl, fun u ↦ ?_⟩
  have hvel : (geodesicFlow g (eσ.symm u) v).val =
      TotalSpace.mk' B (γ_g (eσ.symm u)) (curveVelocity IB γ_g (eσ.symm u)) :=
    Library.Jacobi.flow_is_velocity g v (eσ.symm u)
  rw [harc_eq]
  have hchain : mfderiv 𝓘(ℝ) IB (γ_g ∘ eσ.symm) u 1 =
      (speed (eσ.symm u))⁻¹ • curveVelocity IB γ_g (eσ.symm u) := by
    rw [mfderiv_comp u (hγ_sm.mdifferentiable (by simp) (eσ.symm u))
      (hτ_sm.contMDiff.mdifferentiable (by simp) u)]
    simp only [ContinuousLinearMap.comp_apply]
    have hd : mfderiv 𝓘(ℝ) 𝓘(ℝ) eσ.symm u (1 : TangentSpace 𝓘(ℝ) u) =
        (speed (eσ.symm u))⁻¹ • (1 : TangentSpace 𝓘(ℝ) (eσ.symm u)) := by
      rw [mfderiv_eq_fderiv, (hτ_deriv u).hasFDerivAt.fderiv]
      change (NormedSpace.fromTangentSpace (eσ.symm u)).symm
          (1 * (speed (eσ.symm u))⁻¹) =
        (speed (eσ.symm u))⁻¹ • (NormedSpace.fromTangentSpace (eσ.symm u)).symm 1
      rw [one_mul, ← map_smul, smul_eq_mul, mul_one]
    rw [hd, map_smul, curveVelocity_apply]
    rfl
  change TotalSpace.mk' B (geodesicFlow g (eσ.symm u) v).val.proj
      ((speed (eσ.symm u))⁻¹ • (geodesicFlow g (eσ.symm u) v).val.snd) =
    TotalSpace.mk' B (γ_g (eσ.symm u)) (mfderiv 𝓘(ℝ) IB (γ_g ∘ eσ.symm) u 1)
  rw [hchain]
  exact congrArg (fun z : TangentBundle IB M ↦
    TotalSpace.mk' B z.proj ((speed (eσ.symm u))⁻¹ • z.snd)) hvel

end GrassmannianYangyang.Provider.MixedIntersectionBound
