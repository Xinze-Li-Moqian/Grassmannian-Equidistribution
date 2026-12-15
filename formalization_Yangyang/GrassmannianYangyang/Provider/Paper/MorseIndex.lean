module

public import GrassmannianPorted.Paper.External.MorseIndex
public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import GrassmannianYangyang.Library.Jacobi.NormalFrame
import Mathlib.Analysis.Calculus.BumpFunction.Basic
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import TauCeti.Analysis.Sobolev.W1p.VanishingBoundary
import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Conjugate.Basic
import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Existence
import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Tangential
import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Uniqueness
import TauCeti.Geometry.Manifold.VectorBundle.SectionAlongMap.Regularity

/-!
# Provider for `GE-X-morseIndex`

Proves the strict Dirichlet index criterion for a unit-speed geodesic segment on a
two-dimensional Riemannian manifold, in an arbitrary smooth parallel orthonormal frame
along the segment.

The parallel frame is rotated by a constant orthogonal matrix to the adapted frame
`(γ', E)`, reducing the two-component quadratic form `segmentIndex C V` to the scalar
Dirichlet form `dirichletIndex K` of the normal component. Introducing the normal
Jacobi field `J = j • E` with `J(a) = 0` and `D_t J(a) = E(a)`, interior conjugacy at
`c ∈ (a, b)` is equivalent to `j(c) = 0` with `j'(c) ≠ 0`. When `j(c) = 0`, the
truncated solution `u = j · 1_{[a, c]}` lies in `W^{1,2}_0(a, b)` with zero Dirichlet
energy and strictly positive pairing with a smooth bump supported near `c`, producing a
negative direction `H - r • U ∈ W^{1,2}_0(a, b)`. Conversely, when `j` has no zero on
`(a, b)`, the localized Riccati/Picone square identity shows nonnegativity on every
smooth compactly supported test `φ ∈ 𝓓((a, b), ℝ)`, hence on `W^{1,2}_0(a, b)`.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Filter MeasureTheory TopologicalSpace
  BoundedContinuousFunction CovariantDerivative
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology InnerProductSpace Distributions

open GrassmannianEquidistribution

namespace GrassmannianYangyang.Provider

universe u v

/-! ### Linear algebra in a two-dimensional inner product space -/

private theorem orthonormal_two_decomp {V : Type*} [NormedAddCommGroup V]
    [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
    (hdim : Module.finrank ℝ V = 2) {e : Fin 2 → V} (he : Orthonormal ℝ e) (x : V) :
    x = ⟪x, e 0⟫_ℝ • e 0 + ⟪x, e 1⟫_ℝ • e 1 := by
  have hspan : Submodule.span ℝ (Set.range e) = ⊤ :=
    Submodule.eq_top_of_finrank_eq (by
      rw [finrank_span_eq_card he.linearIndependent, Fintype.card_fin, hdim])
  have hx : x ∈ Submodule.span ℝ (Set.range e) := hspan ▸ Submodule.mem_top
  rw [Submodule.mem_span_range_iff_exists_fun] at hx
  obtain ⟨a, rfl⟩ := hx
  rw [Fin.sum_univ_two]
  have ho := orthonormal_iff_ite.mp he
  have h0 : ⟪a 0 • e 0 + a 1 • e 1, e 0⟫_ℝ = a 0 := by
    simp [inner_add_left, real_inner_smul_left, he.norm_eq_one, ho]
  have h1 : ⟪a 0 • e 0 + a 1 • e 1, e 1⟫_ℝ = a 1 := by
    simp [inner_add_left, real_inner_smul_left, he.norm_eq_one, ho]
  rw [h0, h1]

private theorem orthonormal_two_norm_sq {V : Type*} [NormedAddCommGroup V]
    [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
    (hdim : Module.finrank ℝ V = 2) {e : Fin 2 → V} (he : Orthonormal ℝ e) (x : V) :
    ‖x‖ ^ 2 = ⟪x, e 0⟫_ℝ ^ 2 + ⟪x, e 1⟫_ℝ ^ 2 := by
  rw [← real_inner_self_eq_norm_sq]
  conv_lhs => rw [orthonormal_two_decomp hdim he x]
  have ho := orthonormal_iff_ite.mp he
  simp only [inner_add_left, inner_add_right, real_inner_smul_left, real_inner_smul_right, ho,
    ↓reduceIte, Fin.zero_ne_one, (Fin.zero_ne_one).symm, mul_one, mul_zero, add_zero, zero_add]
  ring

/-! ### Rotating the two-component Sobolev index form -/

private theorem segmentIndex_eq_add_dirichletIndex {a b : ℝ} {C : Fin 2 → Fin 2 → ℝ →ᵇ ℝ}
    {K : ℝ →ᵇ ℝ} {c e : Fin 2 → ℝ}
    (hc : c 0 ^ 2 + c 1 ^ 2 = 1) (he0 : e 0 = -c 1) (he1 : e 1 = c 0)
    (hC : ∀ i j, ∀ t ∈ Icc a b, C i j t = e i * e j * K t)
    (V : Fin 2 → W1p0 volume (⟨Ioo a b, isOpen_Ioo⟩ : Opens ℝ) 2) :
    External.segmentIndex C V =
      ‖W1p.gradient (c 0 • V 0 + c 1 • V 1).val‖ ^ 2 +
        dirichletIndex K (e 0 • V 0 + e 1 • V 1).val := by
  let Ω : Opens ℝ := ⟨Ioo a b, isOpen_Ioo⟩
  let g0 := W1p.gradient (V 0).val
  let g1 := W1p.gradient (V 1).val
  have hgrad : ‖W1p.gradient (c 0 • V 0 + c 1 • V 1).val‖ ^ 2 +
      ‖W1p.gradient (e 0 • V 0 + e 1 • V 1).val‖ ^ 2 =
      ‖g0‖ ^ 2 + ‖g1‖ ^ 2 := by
    have h1 : W1p.gradient (c 0 • V 0 + c 1 • V 1).val = c 0 • g0 + c 1 • g1 := by
      change W1p.gradient (c 0 • (V 0).val + c 1 • (V 1).val) = _
      simp [g0, g1]
    have h2 : W1p.gradient (e 0 • V 0 + e 1 • V 1).val = (-c 1) • g0 + c 0 • g1 := by
      change W1p.gradient (e 0 • (V 0).val + e 1 • (V 1).val) = _
      simp [g0, g1, he0, he1]
    rw [h1, h2, ← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq,
      ← real_inner_self_eq_norm_sq g0, ← real_inner_self_eq_norm_sq g1]
    simp only [inner_add_left, inner_add_right, real_inner_smul_left, real_inner_smul_right,
      real_inner_comm g1 g0]
    linear_combination (⟪g0, g0⟫_ℝ + ⟪g1, g1⟫_ℝ) * hc
  have hmul (i j : Fin 2) (f : Lp ℝ 2 (volume.restrict (Ω : Set ℝ))) :
      mulLpL (volume.restrict (Ω : Set ℝ)) 2 (C i j) f =
        (e i * e j) • mulLpL (volume.restrict (Ω : Set ℝ)) 2 K f := by
    apply Lp.ext
    filter_upwards [coeFn_mulLpL (volume.restrict (Ω : Set ℝ)) 2 (C i j) f,
      coeFn_mulLpL (volume.restrict (Ω : Set ℝ)) 2 K f,
      Lp.coeFn_smul (e i * e j) (mulLpL (volume.restrict (Ω : Set ℝ)) 2 K f),
      ae_restrict_mem (μ := volume) measurableSet_Ioo] with t h1 h2 h3 ht
    rw [h1, h3, Pi.smul_apply, h2, hC i j t (Ioo_subset_Icc_self ht), smul_eq_mul]
    ring
  let v0 := W1p.value (V 0).val
  let v1 := W1p.value (V 1).val
  have hval : W1p.value (e 0 • V 0 + e 1 • V 1).val = e 0 • v0 + e 1 • v1 := by
    change W1p.value (e 0 • (V 0).val + e 1 • (V 1).val) = _
    simp [v0, v1]
  have hpot : ∑ i : Fin 2, ∑ j : Fin 2,
        ⟪mulLpL (volume.restrict (Ω : Set ℝ)) 2 (C i j) (W1p.value (V i).val),
          W1p.value (V j).val⟫_ℝ =
      ⟪mulLpL (volume.restrict (Ω : Set ℝ)) 2 K (W1p.value (e 0 • V 0 + e 1 • V 1).val),
        W1p.value (e 0 • V 0 + e 1 • V 1).val⟫_ℝ := by
    rw [hval, map_add, map_smul, map_smul]
    simp only [Fin.sum_univ_two, hmul, inner_add_left, inner_add_right, real_inner_smul_left,
      real_inner_smul_right, v0, v1]
    ring
  rw [External.segmentIndex, dirichletIndex, Fin.sum_univ_two]
  change ‖g0‖ ^ 2 + ‖g1‖ ^ 2 - _ = _
  rw [hpot]
  linarith [hgrad]

private theorem exists_segmentIndex_neg_iff {a b : ℝ} {C : Fin 2 → Fin 2 → ℝ →ᵇ ℝ}
    {K : ℝ →ᵇ ℝ} {c e : Fin 2 → ℝ}
    (hc : c 0 ^ 2 + c 1 ^ 2 = 1) (he0 : e 0 = -c 1) (he1 : e 1 = c 0)
    (hC : ∀ i j, ∀ t ∈ Icc a b, C i j t = e i * e j * K t) :
    (∃ V : Fin 2 → W1p0 volume (⟨Ioo a b, isOpen_Ioo⟩ : Opens ℝ) 2,
        External.segmentIndex C V < 0) ↔
      ∃ u : W1p0 volume (⟨Ioo a b, isOpen_Ioo⟩ : Opens ℝ) 2, dirichletIndex K u.val < 0 := by
  constructor
  · rintro ⟨V, hV⟩
    rw [segmentIndex_eq_add_dirichletIndex hc he0 he1 hC V] at hV
    exact ⟨e 0 • V 0 + e 1 • V 1, lt_of_le_of_lt (le_add_of_nonneg_left (sq_nonneg _)) hV⟩
  · rintro ⟨u, hu⟩
    refine ⟨![e 0 • u, e 1 • u], ?_⟩
    rw [segmentIndex_eq_add_dirichletIndex hc he0 he1 hC]
    have h0 : c 0 • (e 0 • u) + c 1 • (e 1 • u) = 0 := by
      rw [smul_smul, smul_smul, ← add_smul, he0, he1]
      have : c 0 * -c 1 + c 1 * c 0 = 0 := by ring
      rw [this, zero_smul]
    have h1 : e 0 • (e 0 • u) + e 1 • (e 1 • u) = u := by
      rw [smul_smul, smul_smul, ← add_smul, he0, he1]
      have : -c 1 * -c 1 + c 0 * c 0 = 1 := by linarith
      rw [this, one_smul]
    simpa [h0, h1] using hu

/-! ### Scalar Riccati/Picone nonnegativity without interior zeros -/

private theorem scalar_jacobi_square_pointwise {j j' K φ : ℝ → ℝ} {t : ℝ}
    (hjt : j t ≠ 0) (dj : HasDerivAt j (j' t) t)
    (dj' : HasDerivAt j' (-K t * j t) t) (dφ : HasDerivAt φ (deriv φ t) t) :
    (deriv φ t) ^ 2 - K t * φ t ^ 2 =
      deriv (fun s ↦ φ s ^ 2 * (j' s / j s)) t +
        j t ^ 2 * (deriv (fun s ↦ φ s / j s) t) ^ 2 := by
  rw [((dφ.fun_pow 2).fun_mul (dj'.fun_div dj hjt)).deriv, (dφ.fun_div dj hjt).deriv]
  norm_num
  field_simp
  ring

private theorem continuous_quotient_sq_term {a b : ℝ} {K j j' : ℝ → ℝ}
    (hj_ne : ∀ t ∈ Ioo a b, j t ≠ 0)
    (hj_deriv : ∀ t ∈ Ioo a b, HasDerivAt j (j' t) t)
    (hj_eq : ∀ t ∈ Ioo a b, HasDerivAt j' (-K t * j t) t)
    (φ : 𝓓((⟨Ioo a b, isOpen_Ioo⟩ : Opens ℝ), ℝ)) :
    Continuous (fun t ↦
      j t ^ 2 * (deriv (fun s ↦ if s ∈ Ioo a b then φ s / j s else 0) t) ^ 2) := by
  let q : ℝ → ℝ := fun s ↦ if s ∈ Ioo a b then φ s / j s else 0
  rw [continuous_iff_continuousAt]
  intro t
  by_cases ht : t ∈ Ioo a b
  · have hmem : Ioo a b ∈ 𝓝 t := isOpen_Ioo.mem_nhds ht
    have hq_eq : (fun s ↦ j s ^ 2 * (deriv q s) ^ 2) =ᶠ[𝓝 t]
        fun s ↦ (deriv φ s * j s - φ s * j' s) ^ 2 / j s ^ 2 := by
      filter_upwards [hmem] with s hs
      have hqeq : q =ᶠ[𝓝 s] fun r ↦ φ r / j r :=
        Filter.eventually_of_mem (isOpen_Ioo.mem_nhds hs) fun r hr ↦ ite_eq_left hr
      have dφs : HasDerivAt φ (deriv φ s) s :=
        (φ.contDiff.differentiable (by simp) s).hasDerivAt
      rw [hqeq.deriv_eq, (dφs.fun_div (hj_deriv s hs) (hj_ne s hs)).deriv]
      have hne := hj_ne s hs
      field_simp
    refine ContinuousAt.congr ?_ hq_eq.symm
    have hφ_c : ContinuousAt φ t := φ.contDiff.continuous.continuousAt
    have hdφ_c : ContinuousAt (deriv φ) t := (φ.contDiff.continuous_deriv (by simp)).continuousAt
    have hj_c : ContinuousAt j t := (hj_deriv t ht).continuousAt
    have hdj_c : ContinuousAt j' t := (hj_eq t ht).continuousAt
    exact (((hdφ_c.mul hj_c).sub (hφ_c.mul hdj_c)).pow 2).div (hj_c.pow 2)
      (pow_ne_zero 2 (hj_ne t ht))
  · have hφ0 : φ =ᶠ[𝓝 t] 0 :=
      notMem_tsupport_iff_eventuallyEq.mp fun h ↦ ht (φ.tsupport_subset h)
    have hzero : (fun s ↦ j s ^ 2 * (deriv q s) ^ 2) =ᶠ[𝓝 t] 0 := by
      obtain ⟨U, hUsub, hUopen, htU⟩ := eventually_nhds_iff.mp hφ0
      filter_upwards [hUopen.mem_nhds htU] with s hs
      have hqs : q =ᶠ[𝓝 s] 0 := Filter.eventually_of_mem (hUopen.mem_nhds hs) fun r hr ↦ by
        simp [q, hUsub r hr]
      have : deriv q s = 0 := by simpa using hqs.deriv_eq
      simp [this]
    exact continuousAt_const.congr hzero.symm

private theorem scalar_index_nonneg_of_ne_zero_Ioo {a b : ℝ} {K j j' : ℝ → ℝ}
    (hK : Continuous K)
    (hj_ne : ∀ t ∈ Ioo a b, j t ≠ 0)
    (hj_deriv : ∀ t ∈ Ioo a b, HasDerivAt j (j' t) t)
    (hj_eq : ∀ t ∈ Ioo a b, HasDerivAt j' (-K t * j t) t)
    (φ : 𝓓((⟨Ioo a b, isOpen_Ioo⟩ : Opens ℝ), ℝ)) :
    0 ≤ ∫ t : ℝ, (deriv φ t) ^ 2 - K t * φ t ^ 2 := by
  let F : ℝ → ℝ := fun t ↦ if t ∈ Ioo a b then φ t ^ 2 * (j' t / j t) else 0
  let q : ℝ → ℝ := fun t ↦ if t ∈ Ioo a b then φ t / j t else 0
  have hF_deriv (t : ℝ) : HasDerivAt F (deriv F t) t ∧
      (deriv φ t) ^ 2 - K t * φ t ^ 2 = deriv F t + j t ^ 2 * (deriv q t) ^ 2 := by
    by_cases ht : t ∈ Ioo a b
    · have hmem : Ioo a b ∈ 𝓝 t := isOpen_Ioo.mem_nhds ht
      have hFeq : F =ᶠ[𝓝 t] fun s ↦ φ s ^ 2 * (j' s / j s) :=
        Filter.eventually_of_mem hmem fun s hs ↦ ite_eq_left hs
      have hqeq : q =ᶠ[𝓝 t] fun s ↦ φ s / j s :=
        Filter.eventually_of_mem hmem fun s hs ↦ ite_eq_left hs
      have dφ : HasDerivAt φ (deriv φ t) t :=
        (φ.contDiff.differentiable (by simp) t).hasDerivAt
      have hF0' := (dφ.fun_pow 2).fun_mul ((hj_eq t ht).fun_div (hj_deriv t ht) (hj_ne t ht))
      have hF' : HasDerivAt F (deriv (fun s ↦ φ s ^ 2 * (j' s / j s)) t) t :=
        (hF0'.congr_deriv hF0'.deriv.symm).congr_of_eventuallyEq hFeq
      rw [hF'.deriv]
      refine ⟨hF', ?_⟩
      rw [hqeq.deriv_eq]
      exact scalar_jacobi_square_pointwise (hj_ne t ht) (hj_deriv t ht) (hj_eq t ht) dφ
    · have hφ0 : φ =ᶠ[𝓝 t] 0 :=
        notMem_tsupport_iff_eventuallyEq.mp fun h ↦ ht (φ.tsupport_subset h)
      have hF0 : F =ᶠ[𝓝 t] 0 := hφ0.mono fun s hs ↦ by
        simp only [F, Pi.zero_apply] at hs ⊢; split_ifs <;> simp [hs]
      have hq0 : q =ᶠ[𝓝 t] 0 := hφ0.mono fun s hs ↦ by
        simp only [q, Pi.zero_apply] at hs ⊢; split_ifs <;> simp [hs]
      have hdF : HasDerivAt F 0 t := (hasDerivAt_const t (0 : ℝ)).congr_of_eventuallyEq hF0
      rw [hdF.deriv]
      refine ⟨hdF, ?_⟩
      have hφt : φ t = 0 := hφ0.eq_of_nhds
      have hdφt : deriv φ t = 0 := by simpa using hφ0.deriv_eq
      have hdqt : deriv q t = 0 := by simpa using hq0.deriv_eq
      simp [hφt, hdφt, hdqt]
  have hF_supp : HasCompactSupport F :=
    φ.hasCompactSupport.mono' fun t ht ↦ subset_closure fun hφt ↦ ht (by simp [F, hφt])
  have hq_supp : HasCompactSupport q :=
    φ.hasCompactSupport.mono' fun t ht ↦ subset_closure fun hφt ↦ ht (by simp [q, hφt])
  have hF_cont : Continuous F := continuous_iff_continuousAt.mpr fun t ↦ (hF_deriv t).1.continuousAt
  have hdq_cont : Continuous (fun t ↦ j t ^ 2 * (deriv q t) ^ 2) :=
    continuous_quotient_sq_term hj_ne hj_deriv hj_eq φ
  have hdF_cont : Continuous (deriv F) := by
    have hcont_lhs : Continuous (fun t ↦ (deriv φ t) ^ 2 - K t * φ t ^ 2) :=
      ((φ.contDiff.continuous_deriv (by simp)).pow 2).sub (hK.mul (φ.contDiff.continuous.pow 2))
    have heq : deriv F = fun t ↦ ((deriv φ t) ^ 2 - K t * φ t ^ 2) -
        j t ^ 2 * (deriv q t) ^ 2 := funext fun t ↦ by linarith [(hF_deriv t).2]
    rw [heq]
    exact hcont_lhs.sub hdq_cont
  have hFi : Integrable (deriv F) := hdF_cont.integrable_of_hasCompactSupport hF_supp.deriv
  have hqi : Integrable (fun t ↦ j t ^ 2 * (deriv q t) ^ 2) :=
    hdq_cont.integrable_of_hasCompactSupport
      ((hq_supp.deriv.comp_left (g := fun x : ℝ ↦ x ^ 2) (by simp)).mul_left)
  have hzero : ∫ t : ℝ, deriv F t = 0 :=
    integral_eq_zero_of_hasDerivAt_of_integrable (fun t ↦ (hF_deriv t).1) hFi
      (hF_cont.integrable_of_hasCompactSupport hF_supp)
  have hsum : (∫ t : ℝ, (deriv φ t) ^ 2 - K t * φ t ^ 2) =
      ∫ t : ℝ, j t ^ 2 * (deriv q t) ^ 2 := by
    simp_rw [fun t ↦ (hF_deriv t).2]
    rw [integral_add hFi hqi, hzero, zero_add]
  rw [hsum]
  exact integral_nonneg fun _ ↦ mul_nonneg (sq_nonneg _) (sq_nonneg _)

/-! ### Negative scalar Dirichlet direction from an interior zero -/

private theorem continuous_truncated_jacobi {a c : ℝ} {j j' : ℝ → ℝ}
    (hj : ∀ t ∈ Icc a c, HasDerivAt j (j' t) t) (hja : j a = 0) (hjc : j c = 0) :
    Continuous (fun t ↦ if t ∈ Icc a c then j t else 0) := by
  rw [continuous_iff_continuousAt]
  intro t
  by_cases h1 : t < a
  · exact (continuousAt_const (y := (0 : ℝ))).congr
      (Filter.eventually_of_mem (isOpen_Iio.mem_nhds h1) fun s (hs : s < a) ↦ by
        simp [hs.not_ge])
  · by_cases h2 : c < t
    · exact (continuousAt_const (y := (0 : ℝ))).congr
        (Filter.eventually_of_mem (isOpen_Ioi.mem_nhds h2) fun s (hs : c < s) ↦ by
          simp [hs.not_ge])
    · push Not at h1 h2
      have hmem : t ∈ Icc a c := ⟨h1, h2⟩
      rw [Metric.continuousAt_iff]
      intro ε hε
      obtain ⟨δ, hδ, hδj⟩ := Metric.continuousAt_iff.mp (hj t hmem).continuousAt ε hε
      refine ⟨δ, hδ, fun s hs ↦ ?_⟩
      by_cases hs_mem : s ∈ Icc a c
      · rw [ite_eq_left hmem, ite_eq_left hs_mem]; exact hδj hs
      · rw [ite_eq_left hmem, ite_eq_right hs_mem, Real.dist_eq, zero_sub, abs_neg]
        rcases lt_or_ge s a with hsa | has
        · have hta : dist a t < δ := by
            rw [Real.dist_eq] at hs ⊢
            rw [abs_of_nonpos (sub_nonpos.2 h1)]
            rw [abs_of_nonpos (sub_nonpos.2 (hsa.le.trans h1))] at hs
            linarith
          simpa [hja, Real.dist_eq] using hδj hta
        · have hcs : c < s := by by_contra hsc; exact hs_mem ⟨has, not_lt.1 hsc⟩
          have htc : dist c t < δ := by
            rw [Real.dist_eq] at hs ⊢
            rw [abs_of_nonneg (sub_nonneg.2 h2)]
            rw [abs_of_nonneg (sub_nonneg.2 (h2.trans hcs.le))] at hs
            linarith
          simpa [hjc, Real.dist_eq] using hδj htc

private theorem restrict_Ioo_integral_eq_Icc {a c b : ℝ} (hac : a < c) (hcb : c < b)
    (f g : ℝ → ℝ) (hfg : ∀ t ∈ Ioo a c, f t = g t) (hf0 : ∀ t ∈ Ioo c b, f t = 0)
    (hg_int : IntervalIntegrable g volume a c) :
    ∫ t in Ioo a b, f t = ∫ t in a..c, g t := by
  rw [← MeasureTheory.integral_Ioc_eq_integral_Ioo,
    ← intervalIntegral.integral_of_le (hac.trans hcb).le]
  have hf_ac : IntervalIntegrable f volume a c :=
    hg_int.congr_uIoo fun t ht ↦ (hfg t (uIoo_of_le hac.le ▸ ht)).symm
  have hf_cb : IntervalIntegrable f volume c b :=
    (intervalIntegrable_const (c := (0 : ℝ))).congr_uIoo fun t ht ↦
      (hf0 t (uIoo_of_le hcb.le ▸ ht)).symm
  rw [← intervalIntegral.integral_add_adjacent_intervals hf_ac hf_cb]
  have h1 : ∫ t in a..c, f t = ∫ t in a..c, g t :=
    intervalIntegral.integral_congr_uIoo fun t ht ↦ hfg t (uIoo_of_le hac.le ▸ ht)
  have h2 : ∫ t in c..b, f t = 0 :=
    (intervalIntegral.integral_congr_uIoo fun t ht ↦ hf0 t (uIoo_of_le hcb.le ▸ ht)).trans
      intervalIntegral.integral_zero
  rw [h1, h2, add_zero]

private theorem truncated_jacobi_hasWeakFDerivOn {a c b : ℝ} (hac : a < c)
    {j j' : ℝ → ℝ} (hj : ∀ t ∈ Icc a c, HasDerivAt j (j' t) t)
    (hj'_cont : ContinuousOn j' (Icc a c)) (hja : j a = 0) (hjc : j c = 0) :
    HasWeakFDerivOn volume (⟨Ioo a b, isOpen_Ioo⟩ : Opens ℝ)
      (fun t ↦ if t ∈ Icc a c then j t else 0)
      (fun t ↦ innerSL ℝ (if t ∈ Icc a c then j' t else 0)) := by
  let Ω : Opens ℝ := ⟨Ioo a b, isOpen_Ioo⟩
  have : IsFiniteMeasure (volume.restrict (Ω : Set ℝ)) := ⟨by simp [Ω]⟩
  let u : ℝ → ℝ := fun t ↦ if t ∈ Icc a c then j t else 0
  let u' : ℝ → ℝ := fun t ↦ if t ∈ Icc a c then j' t else 0
  have hj_cont : ContinuousOn j (Icc a c) := fun t ht ↦ (hj t ht).continuousAt.continuousWithinAt
  have hu_memLp : MemLp u 2 (volume.restrict (Ω : Set ℝ)) :=
    (continuous_truncated_jacobi hj hja hjc).continuousOn.memLp_restrict_of_subset_isCompact
      isCompact_Icc measurableSet_Ioo Ioo_subset_Icc_self 2
  have hu'_memLp : MemLp u' 2 (volume.restrict (Ω : Set ℝ)) := by
    have hmeas : AEStronglyMeasurable u' (volume.restrict (Ω : Set ℝ)) := by
      have : u' = (Icc a c).indicator j' := funext fun t ↦ by simp [u', Set.indicator_apply]
      rw [this]
      exact ((aestronglyMeasurable_indicator_iff measurableSet_Icc).2
        (hj'_cont.aestronglyMeasurable measurableSet_Icc)).mono_measure Measure.restrict_le_self
    obtain ⟨M, hM⟩ := isCompact_Icc.exists_bound_of_continuousOn hj'_cont
    refine MemLp.of_bound hmeas (max M 0) (Filter.Eventually.of_forall fun t ↦ ?_)
    by_cases ht : t ∈ Icc a c
    · dsimp only [u']; rw [ite_eq_left ht]; exact (hM t ht).trans (le_max_left M 0)
    · dsimp only [u']; rw [ite_eq_right ht, norm_zero]; exact le_max_right M 0
  rw [hasWeakFDerivOn_iff]
  intro v
  rw [hasWeakLineDerivOn_iff_testFunction]
  have hu_int : IntegrableOn u (Ω : Set ℝ) volume := hu_memLp.integrable one_le_two
  have hu'_int : IntegrableOn (fun t ↦ (innerSL ℝ (u' t)) v) (Ω : Set ℝ) volume := by
    have h : IntegrableOn (fun t ↦ u' t * v) (Ω : Set ℝ) volume :=
      (hu'_memLp.integrable one_le_two).mul_const v
    simpa only [innerSL_apply_apply, Real.inner_apply, mul_comm] using h
  refine ⟨inferInstance, hu_int.locallyIntegrableOn, hu'_int.locallyIntegrableOn, fun φ ↦ ?_⟩
  have hld (t : ℝ) : lineDeriv ℝ (φ : ℝ → ℝ) t v = v * deriv φ t := by
    have h1 : HasDerivAt (fun s : ℝ ↦ t + s • v) v 0 := by
      simpa [smul_eq_mul] using ((hasDerivAt_id (0 : ℝ)).mul_const v).const_add t
    have h2 : HasDerivAt (φ : ℝ → ℝ) (deriv (φ : ℝ → ℝ) t) (t + (0 : ℝ) • v) := by
      simpa using (φ.contDiff.differentiable (by simp) t).hasDerivAt
    have hcomp : HasDerivAt (fun s : ℝ ↦ (φ : ℝ → ℝ) (t + s • v))
        (deriv (φ : ℝ → ℝ) t * v) 0 := h2.comp 0 h1
    rw [lineDeriv, hcomp.deriv, mul_comm]
  have hlhs : ∫ t, lineDeriv ℝ (φ : ℝ → ℝ) t v • u t = v * ∫ t in a..c, deriv φ t * j t := by
    have hsupp : ∀ t ∉ Icc a c, lineDeriv ℝ (φ : ℝ → ℝ) t v • u t = 0 := fun t ht ↦ by
      dsimp only [u]; rw [ite_eq_right ht, smul_zero]
    rw [← setIntegral_eq_integral_of_forall_compl_eq_zero hsupp,
      MeasureTheory.integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hac.le,
      ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun t ht ↦ ?_
    rw [uIcc_of_le hac.le] at ht
    rw [hld t, smul_eq_mul]
    dsimp only [u]; rw [ite_eq_left ht]; ring
  have hrhs : ∫ t, (φ : ℝ → ℝ) t • (innerSL ℝ (u' t)) v =
      v * ∫ t in a..c, (φ : ℝ → ℝ) t * j' t := by
    have hsupp : ∀ t ∉ Icc a c, (φ : ℝ → ℝ) t • (innerSL ℝ (u' t)) v = 0 := fun t ht ↦ by
      dsimp only [u']; rw [ite_eq_right ht]; simp
    rw [← setIntegral_eq_integral_of_forall_compl_eq_zero hsupp,
      MeasureTheory.integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hac.le,
      ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun t ht ↦ ?_
    rw [uIcc_of_le hac.le] at ht
    dsimp only [u']; rw [ite_eq_left ht]
    simp only [smul_eq_mul, innerSL_apply_apply, Real.inner_apply]; ring
  have hint1 : IntervalIntegrable (fun t ↦ deriv φ t * j t) volume a c :=
    ((φ.contDiff.continuous_deriv (by simp)).continuousOn.mul hj_cont).intervalIntegrable_of_Icc
      hac.le
  have hint2 : IntervalIntegrable (fun t ↦ (φ : ℝ → ℝ) t * j' t) volume a c :=
    (φ.contDiff.continuous.continuousOn.mul hj'_cont).intervalIntegrable_of_Icc hac.le
  have hibp : ∫ t in a..c, (deriv φ t * j t + (φ : ℝ → ℝ) t * j' t) = 0 := by
    have hderiv : ∀ t ∈ uIcc a c, HasDerivAt (fun s ↦ (φ : ℝ → ℝ) s * j s)
        (deriv φ t * j t + (φ : ℝ → ℝ) t * j' t) t := fun t ht ↦ by
      rw [uIcc_of_le hac.le] at ht
      exact ((φ.contDiff.differentiable (by simp) t).hasDerivAt).mul (hj t ht)
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv (hint1.add hint2), hja, hjc]
    ring
  rw [intervalIntegral.integral_add hint1 hint2] at hibp
  rw [hlhs, hrhs]
  linear_combination v * hibp

private theorem truncated_jacobi_w1p0_zero_energy {a c b : ℝ} (hac : a < c) (hcb : c < b)
    (K : ℝ →ᵇ ℝ) {j j' : ℝ → ℝ}
    (hj : ∀ t ∈ Icc a c, HasDerivAt j (j' t) t)
    (hj' : ∀ t ∈ Icc a c, HasDerivAt j' (-K t * j t) t)
    (hja : j a = 0) (hjc : j c = 0) :
    ∃ U ∈ w1p0Submodule volume (⟨Ioo a b, isOpen_Ioo⟩ : Opens ℝ) 2,
      W1p.value U =ᵐ[volume.restrict (Ioo a b)] (fun t ↦ if t ∈ Icc a c then j t else 0) ∧
      W1p.gradient U =ᵐ[volume.restrict (Ioo a b)] (fun t ↦ if t ∈ Icc a c then j' t else 0) ∧
      dirichletIndex K U = 0 := by
  let Ω : Opens ℝ := ⟨Ioo a b, isOpen_Ioo⟩
  have : IsFiniteMeasure (volume.restrict (Ω : Set ℝ)) := ⟨by simp [Ω]⟩
  let u : ℝ → ℝ := fun t ↦ if t ∈ Icc a c then j t else 0
  let u' : ℝ → ℝ := fun t ↦ if t ∈ Icc a c then j' t else 0
  have hj_cont : ContinuousOn j (Icc a c) := fun t ht ↦ (hj t ht).continuousAt.continuousWithinAt
  have hj'_cont : ContinuousOn j' (Icc a c) := fun t ht ↦ (hj' t ht).continuousAt.continuousWithinAt
  have hu_cont : Continuous u := continuous_truncated_jacobi hj hja hjc
  have hu_memLp : MemLp u 2 (volume.restrict (Ω : Set ℝ)) :=
    hu_cont.continuousOn.memLp_restrict_of_subset_isCompact isCompact_Icc measurableSet_Ioo
      Ioo_subset_Icc_self 2
  have hu'_memLp : MemLp u' 2 (volume.restrict (Ω : Set ℝ)) := by
    have hmeas : AEStronglyMeasurable u' (volume.restrict (Ω : Set ℝ)) := by
      have : u' = (Icc a c).indicator j' := funext fun t ↦ by simp [u', Set.indicator_apply]
      rw [this]
      exact ((aestronglyMeasurable_indicator_iff measurableSet_Icc).2
        (hj'_cont.aestronglyMeasurable measurableSet_Icc)).mono_measure Measure.restrict_le_self
    obtain ⟨M, hM⟩ := isCompact_Icc.exists_bound_of_continuousOn hj'_cont
    refine MemLp.of_bound hmeas (max M 0) (Filter.Eventually.of_forall fun t ↦ ?_)
    by_cases ht : t ∈ Icc a c
    · dsimp only [u']; rw [ite_eq_left ht]; exact (hM t ht).trans (le_max_left M 0)
    · dsimp only [u']; rw [ite_eq_right ht, norm_zero]; exact le_max_right M 0
  have hweak := truncated_jacobi_hasWeakFDerivOn (b := b) hac hj hj'_cont hja hjc
  let U : W1p volume Ω 2 :=
    W1p.mk (hu_memLp.toLp u) (hu'_memLp.toLp u')
      ((hweak.congr_ae hu_memLp.coeFn_toLp.symm).congr_ae_deriv
        (hu'_memLp.coeFn_toLp.mono fun t ht ↦ by dsimp only; rw [ht]))
  have hU_val : W1p.value U =ᵐ[volume.restrict (Ω : Set ℝ)] u := by
    simpa only [U, W1p.value_mk] using hu_memLp.coeFn_toLp
  have hU_grad : W1p.gradient U =ᵐ[volume.restrict (Ω : Set ℝ)] u' := by
    simpa only [U, W1p.gradient_mk] using hu'_memLp.coeFn_toLp
  have hU_mem : U ∈ w1p0Submodule volume Ω 2 := by
    refine W1p.mem_w1p0Submodule_of_continuousOn_closure (by norm_num)
      (by simpa [Ω] using Metric.isBounded_Ioo a b) hu_cont.continuousOn (fun t ht ↦ ?_) hU_val
    simp only [Ω, Opens.coe_mk, frontier_Ioo (hac.trans hcb), mem_insert_iff,
      mem_singleton_iff] at ht
    rcases ht with rfl | rfl
    · simp [u, hac.le, hja]
    · simp [u, hcb.not_ge]
  refine ⟨U, hU_mem, hU_val, hU_grad, ?_⟩
  rw [dirichletIndex, ← real_inner_self_eq_norm_sq, L2.inner_def, L2.inner_def,
    ← integral_sub (L2.integrable_inner (𝕜 := ℝ) (W1p.gradient U) (W1p.gradient U))
      (L2.integrable_inner (𝕜 := ℝ)
        (mulLpL (volume.restrict (Ω : Set ℝ)) 2 K (W1p.value U)) (W1p.value U))]
  have hcongr : ∫ t in (Ω : Set ℝ),
        (⟪W1p.gradient U t, W1p.gradient U t⟫_ℝ -
          ⟪mulLpL (volume.restrict (Ω : Set ℝ)) 2 K (W1p.value U) t, W1p.value U t⟫_ℝ) =
      ∫ t in Ioo a b, (u' t ^ 2 - K t * u t ^ 2) := by
    apply integral_congr_ae
    filter_upwards [hU_grad, hU_val,
      coeFn_mulLpL (volume.restrict (Ω : Set ℝ)) 2 K (W1p.value U)] with t h1 h2 h3
    rw [h1, h3, h2, real_inner_comm, Real.inner_apply, Real.inner_apply, smul_eq_mul]
    ring
  rw [hcongr]
  have hg_int : IntervalIntegrable (fun t ↦ j' t ^ 2 - K t * j t ^ 2) volume a c :=
    ((hj'_cont.pow 2).sub (K.continuous.continuousOn.mul (hj_cont.pow 2))).intervalIntegrable_of_Icc
      hac.le
  rw [restrict_Ioo_integral_eq_Icc hac hcb _ (fun t ↦ j' t ^ 2 - K t * j t ^ 2)
    (fun t ht ↦ by simp [u, u', ht.1.le, ht.2.le])
    (fun t ht ↦ by simp [u, u', ht.1.not_ge]) hg_int]
  have hderiv : ∀ t ∈ uIcc a c, HasDerivAt (fun s ↦ j s * j' s)
      (j' t ^ 2 - K t * j t ^ 2) t := fun t ht ↦ by
    rw [uIcc_of_le hac.le] at ht
    exact ((hj t ht).mul (hj' t ht)).congr_deriv (by ring)
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hg_int, hja, hjc]
  ring

private theorem exists_bump_test_at_point {a c b : ℝ} (hac : a < c) (hcb : c < b) (val : ℝ) :
    ∃ h : 𝓓((⟨Ioo a b, isOpen_Ioo⟩ : Opens ℝ), ℝ), h c = val ∧ h a = 0 := by
  let Ω : Opens ℝ := ⟨Ioo a b, isOpen_Ioo⟩
  let δ : ℝ := min (c - a) (b - c) / 2
  have hδ : 0 < δ := by
    have : 0 < min (c - a) (b - c) := lt_min (sub_pos.2 hac) (sub_pos.2 hcb)
    positivity
  let bump : ContDiffBump c := ⟨δ / 2, δ, by positivity, by linarith⟩
  have hsupp : tsupport (fun t ↦ val * bump t) ⊆ (Ω : Set ℝ) := by
    have h1 : tsupport (fun t ↦ val * bump t) ⊆ tsupport bump := tsupport_mul_subset_right
    have h2 : tsupport bump ⊆ Metric.closedBall c δ := by rw [bump.tsupport_eq]
    refine h1.trans (h2.trans fun t ht ↦ ?_)
    rw [Metric.mem_closedBall, Real.dist_eq] at ht
    have hca : δ ≤ (c - a) / 2 := by dsimp [δ]; linarith [min_le_left (c - a) (b - c)]
    have hbc : δ ≤ (b - c) / 2 := by dsimp [δ]; linarith [min_le_right (c - a) (b - c)]
    constructor <;> linarith [(abs_le.mp ht).1, (abs_le.mp ht).2]
  let h : 𝓓(Ω, ℝ) :=
    ⟨fun t ↦ val * bump t, contDiff_const.mul bump.contDiff, bump.hasCompactSupport.mul_left, hsupp⟩
  refine ⟨h, ?_, ?_⟩
  · change val * bump c = val
    rw [bump.one_of_mem_closedBall (Metric.mem_closedBall_self (by positivity)), mul_one]
  · exact (notMem_tsupport_iff_eventuallyEq.mp fun hm ↦
      (lt_irrefl a) (h.tsupport_subset hm).1).eq_of_nhds

private theorem scalar_dirichlet_neg_of_interior_zero {a c b : ℝ} (hac : a < c) (hcb : c < b)
    (K : ℝ →ᵇ ℝ) {j j' : ℝ → ℝ}
    (hj : ∀ t ∈ Icc a c, HasDerivAt j (j' t) t)
    (hj' : ∀ t ∈ Icc a c, HasDerivAt j' (-K t * j t) t)
    (hja : j a = 0) (hjc : j c = 0) (hj'c : j' c ≠ 0) :
    ∃ u : W1p0 volume (⟨Ioo a b, isOpen_Ioo⟩ : Opens ℝ) 2, dirichletIndex K u.val < 0 := by
  let Ω : Opens ℝ := ⟨Ioo a b, isOpen_Ioo⟩
  let u : ℝ → ℝ := fun t ↦ if t ∈ Icc a c then j t else 0
  let u' : ℝ → ℝ := fun t ↦ if t ∈ Icc a c then j' t else 0
  have hj_cont : ContinuousOn j (Icc a c) := fun t ht ↦ (hj t ht).continuousAt.continuousWithinAt
  have hj'_cont : ContinuousOn j' (Icc a c) := fun t ht ↦ (hj' t ht).continuousAt.continuousWithinAt
  obtain ⟨U, hU_mem, hU_val, hU_grad, hUU⟩ :=
    truncated_jacobi_w1p0_zero_energy hac hcb K hj hj' hja hjc
  obtain ⟨h, hhc, hha⟩ := exists_bump_test_at_point hac hcb (j' c)
  let H : W1p volume Ω 2 := W1p.ofTestFunctionₗ volume Ω 2 h
  have hH_mem : H ∈ w1p0Submodule volume Ω 2 := W1p.ofTestFunctionₗ_mem_w1p0Submodule h
  have hH_val : W1p.value H =ᵐ[volume.restrict (Ω : Set ℝ)] (h : ℝ → ℝ) :=
    W1p.value_ofTestFunctionₗ_ae h
  have hH_grad : W1p.gradient H =ᵐ[volume.restrict (Ω : Set ℝ)] deriv (h : ℝ → ℝ) := by
    simp only [H, W1p.gradient_ofTestFunctionₗ]
    filter_upwards [gradientTestFunctionLp_apply_ae (mu := volume) 2 h] with t ht
    exact ht.trans (gradient_eq_deriv' ..)
  let B_UH : ℝ := ⟪W1p.gradient U, W1p.gradient H⟫_ℝ -
    ⟪mulLpL (volume.restrict (Ω : Set ℝ)) 2 K (W1p.value U), W1p.value H⟫_ℝ
  have hUH : B_UH = j' c ^ 2 := by
    change ⟪W1p.gradient U, W1p.gradient H⟫_ℝ -
      ⟪mulLpL (volume.restrict (Ω : Set ℝ)) 2 K (W1p.value U), W1p.value H⟫_ℝ = _
    rw [L2.inner_def, L2.inner_def,
      ← integral_sub (L2.integrable_inner (𝕜 := ℝ) (W1p.gradient U) (W1p.gradient H))
        (L2.integrable_inner (𝕜 := ℝ)
          (mulLpL (volume.restrict (Ω : Set ℝ)) 2 K (W1p.value U)) (W1p.value H))]
    have hcongr : ∫ t in (Ω : Set ℝ),
          (⟪W1p.gradient U t, W1p.gradient H t⟫_ℝ -
            ⟪mulLpL (volume.restrict (Ω : Set ℝ)) 2 K (W1p.value U) t, W1p.value H t⟫_ℝ) =
        ∫ t in Ioo a b, (u' t * deriv h t - K t * u t * h t) := by
      apply integral_congr_ae
      filter_upwards [hU_grad, hH_grad, hU_val, hH_val,
        coeFn_mulLpL (volume.restrict (Ω : Set ℝ)) 2 K (W1p.value U)] with t h1 h2 h3 h4 h5
      rw [h1, h2, h5, h3, h4, Real.inner_apply, Real.inner_apply, smul_eq_mul]
    rw [hcongr]
    have hg_cont : ContinuousOn (fun t ↦ j' t * deriv h t - K t * j t * h t) (Icc a c) :=
      (hj'_cont.mul (h.contDiff.continuous_deriv (by simp)).continuousOn).sub
        ((K.continuous.continuousOn.mul hj_cont).mul h.contDiff.continuous.continuousOn)
    have hg_int : IntervalIntegrable (fun t ↦ j' t * deriv h t - K t * j t * h t) volume a c :=
      hg_cont.intervalIntegrable_of_Icc hac.le
    rw [restrict_Ioo_integral_eq_Icc hac hcb _ (fun t ↦ j' t * deriv h t - K t * j t * h t)
      (fun t ht ↦ by simp [u, u', ht.1.le, ht.2.le])
      (fun t ht ↦ by simp [u, u', ht.1.not_ge]) hg_int]
    have hderiv : ∀ t ∈ uIcc a c, HasDerivAt (fun s ↦ j' s * (h : ℝ → ℝ) s)
        (j' t * deriv h t - K t * j t * h t) t := fun t ht ↦ by
      rw [uIcc_of_le hac.le] at ht
      exact ((hj' t ht).mul (h.contDiff.differentiable (by simp) t).hasDerivAt).congr_deriv
        (by ring)
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hg_int, hhc, hha]
    ring
  have hpot_symm :
      ⟪mulLpL (volume.restrict (Ω : Set ℝ)) 2 K (W1p.value H), W1p.value U⟫_ℝ =
        ⟪mulLpL (volume.restrict (Ω : Set ℝ)) 2 K (W1p.value U), W1p.value H⟫_ℝ := by
    rw [L2.inner_def, L2.inner_def]
    apply integral_congr_ae
    filter_upwards [coeFn_mulLpL (volume.restrict (Ω : Set ℝ)) 2 K (W1p.value H),
      coeFn_mulLpL (volume.restrict (Ω : Set ℝ)) 2 K (W1p.value U)] with t h1 h2
    rw [h1, h2, Real.inner_apply, Real.inner_apply, smul_eq_mul, smul_eq_mul]
    ring
  let r : ℝ := (|dirichletIndex K H| + 1) / (j' c ^ 2)
  have hr : r * (j' c ^ 2) = |dirichletIndex K H| + 1 :=
    div_mul_cancel₀ _ (pow_ne_zero 2 hj'c)
  refine ⟨⟨H - r • U, (w1p0Submodule volume Ω 2).toSubmodule.sub_mem hH_mem
    ((w1p0Submodule volume Ω 2).toSubmodule.smul_mem r hU_mem)⟩, ?_⟩
  have hexpand : dirichletIndex K (H - r • U) =
      dirichletIndex K H - 2 * r * B_UH + r ^ 2 * dirichletIndex K U := by
    simp only [dirichletIndex, B_UH, map_sub, map_smul, ← real_inner_self_eq_norm_sq,
      inner_sub_left, inner_sub_right, real_inner_smul_left, real_inner_smul_right,
      real_inner_comm (W1p.gradient H) (W1p.gradient U), hpot_symm]
    ring
  rw [hexpand, hUU, hUH, mul_assoc, hr]
  linarith [le_abs_self (dirichletIndex K H), abs_nonneg (dirichletIndex K H)]

/-! ### Adapted parallel frame and normal Jacobi reduction on a surface -/

section SurfaceReduction

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)

private theorem rotated_frame_curvature (hd : Module.finrank ℝ B = 2) (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ {x : M} {v : TangentSpace IB x} {P : Fin 2 → TangentSpace IB x} {c e : Fin 2 → ℝ},
      c 0 ^ 2 + c 1 ^ 2 = 1 → e 0 = -c 1 → e 1 = c 0 →
      Orthonormal ℝ P → v = c 0 • P 0 + c 1 • P 1 →
      let E := e 0 • P 0 + e 1 • P 1
      Orthonormal ℝ ![v, E] ∧
        ∀ i j : Fin 2, ⟪(leviCivitaConnection IB M).curvatureTensor x (P i) v v, P j⟫_ℝ =
          e i * e j * (g.scalarCurvature x / 2) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro x v P c e hc_sq he0 he1 hP hv
  let E : TangentSpace IB x := e 0 • P 0 + e 1 • P 1
  have ho := orthonormal_iff_ite.mp hP
  have hE_orth : Orthonormal ℝ ![v, E] := by
    rw [orthonormal_iff_ite]
    intro i j
    match i, j with
    | 0, 0 =>
      simp only [Matrix.cons_val_zero, ↓reduceIte, hv, inner_add_left, inner_add_right,
        real_inner_smul_left, real_inner_smul_right, ho, Fin.zero_ne_one, (Fin.zero_ne_one).symm]
      linarith [hc_sq]
    | 0, 1 =>
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Fin.zero_ne_one, ↓reduceIte, hv, E,
        he0, he1, inner_add_left, inner_add_right, real_inner_smul_left, real_inner_smul_right,
        ho, (Fin.zero_ne_one).symm]; ring
    | 1, 0 =>
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, (Fin.zero_ne_one).symm, ↓reduceIte,
        hv, E, he0, he1, inner_add_left, inner_add_right, real_inner_smul_left,
        real_inner_smul_right, ho, Fin.zero_ne_one]; ring
    | 1, 1 =>
      simp only [Matrix.cons_val_one, Matrix.cons_val_zero, ↓reduceIte, E, he0, he1,
        inner_add_left, inner_add_right, real_inner_smul_left, real_inner_smul_right,
        ho, Fin.zero_ne_one, (Fin.zero_ne_one).symm]
      linarith [hc_sq]
  have hP_in_E (i : Fin 2) : P i = c i • v + e i • E := by
    rw [hv]
    match i with
    | 0 =>
      simp only [E, he0, he1, smul_add, smul_smul]
      calc P 0 = (1 : ℝ) • P 0 + (0 : ℝ) • P 1 := by simp
        _ = (c 0 * c 0 + -c 1 * -c 1) • P 0 + (c 0 * c 1 + -c 1 * c 0) • P 1 := by
            congr 1; · (congr 1; linarith)
            · (congr 1; ring)
        _ = _ := by module
    | 1 =>
      simp only [E, he0, he1, smul_add, smul_smul]
      calc P 1 = (0 : ℝ) • P 0 + (1 : ℝ) • P 1 := by simp
        _ = (c 1 * c 0 + c 0 * -c 1) • P 0 + (c 1 * c 1 + c 0 * c 0) • P 1 := by
            congr 1; · (congr 1; ring)
            · (congr 1; linarith)
        _ = _ := by module
  refine ⟨hE_orth, fun i j ↦ ?_⟩
  rw [hP_in_E i, hP_in_E j]
  have hmat := Library.Jacobi.normal_curvature_matrix hd g x ![v, E] hE_orth
  have h00 := (hmat 0 0).symm; have h01 := (hmat 0 1).symm
  have h10 := (hmat 1 0).symm; have h11 := (hmat 1 1).symm
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one] at h00 h01 h10 h11
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply,
    inner_add_left, inner_add_right, real_inner_smul_left, real_inner_smul_right,
    h00, h01, h10, h11]; ring

private theorem parallel_normal_frame_reduction (hd : Module.finrank ℝ B = 2)
    (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ {γ : ℝ → M}, IsGeodesicCurve IB γ → (∀ t, ‖curveVelocity IB γ t‖ = 1) →
    ∀ {a b : ℝ}, a < b →
    ∀ P : Fin 2 → ∀ t, TangentSpace IB (γ t),
      (∀ i, ∀ t ∈ Icc a b,
        ContMDiffAt 𝓘(ℝ) (IB).tangent ∞ (fun u ↦ TotalSpace.mk' B (γ u) (P i u)) t ∧
        alongCurve (leviCivitaConnection IB M) γ (P i) t = 0) →
      (∀ t ∈ Icc a b, Orthonormal ℝ (fun i ↦ P i t)) →
    ∀ C : Fin 2 → Fin 2 → ℝ →ᵇ ℝ,
      (∀ i j, ∀ t ∈ Icc a b,
        C i j t = ⟪(leviCivitaConnection IB M).curvatureTensor (γ t)
          (P i t) (curveVelocity IB γ t) (curveVelocity IB γ t), P j t⟫_ℝ) →
    ∃ (c e : Fin 2 → ℝ) (E : ∀ t, TangentSpace IB (γ t)) (K : ℝ →ᵇ ℝ),
      c 0 ^ 2 + c 1 ^ 2 = 1 ∧ e 0 = -c 1 ∧ e 1 = c 0 ∧
      (∀ t ∈ Icc a b, Orthonormal ℝ ![curveVelocity IB γ t, E t]) ∧
      (∀ t ∈ Icc a b, ContMDiffAt 𝓘(ℝ) (IB).tangent ∞ (fun u ↦ TotalSpace.mk' B (γ u) (E u)) t) ∧
      (∀ t ∈ Icc a b, alongCurve (leviCivitaConnection IB M) γ E t = 0) ∧
      (∀ t ∈ Icc a b, K t = g.scalarCurvature (γ t) / 2) ∧
      (∀ i j, ∀ t ∈ Icc a b, C i j t = e i * e j * K t) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro γ hγ hspeed a b hab P hP hP_orth C hC
  let c : Fin 2 → ℝ := fun i ↦ ⟪curveVelocity IB γ a, P i a⟫_ℝ
  let e : Fin 2 → ℝ := ![-c 1, c 0]
  let E : ∀ t, TangentSpace IB (γ t) := fun t ↦ e 0 • P 0 t + e 1 • P 1 t
  let K : ℝ →ᵇ ℝ := C 0 0 + C 1 1
  have hvel_smooth : ContMDiff 𝓘(ℝ) (IB).tangent ∞
      (fun u ↦ TotalSpace.mk' B (γ u) (curveVelocity IB γ u)) := by
    simpa only [show (fun u ↦ TotalSpace.mk' B (γ u) (curveVelocity IB γ u)) =
      curveVelocityLift IB γ from funext fun u ↦ (curveVelocityLift_apply γ u).symm]
      using hγ.contMDiff_infty.contMDiff_curveVelocityLift (m := ∞) (by simp)
  have hc_eq (i : Fin 2) (t : ℝ) (ht : t ∈ Icc a b) : ⟪curveVelocity IB γ t, P i t⟫_ℝ = c i := by
    symm
    exact (isMetricCompatible_leviCivitaConnection IB).inner_eq_of_alongCurve_eq_zero
      isPreconnected_Icc (fun r _ ↦ hγ.contMDiff_infty.mdifferentiable (by simp) r)
      (fun r _ ↦ differentiableAt_sectionCoord γ (curveVelocity IB γ)
        (hvel_smooth.mdifferentiable (by simp) r)
        (FiberBundle.mem_baseSet_trivializationAt B (TangentSpace IB) (γ r)))
      (fun r hr ↦ differentiableAt_sectionCoord γ (P i) ((hP i r hr).1.mdifferentiableAt (by simp))
        (FiberBundle.mem_baseSet_trivializationAt B (TangentSpace IB) (γ r)))
      (fun r _ ↦ by rw [← acceleration_def]; exact hγ.acceleration_eq_zero r)
      (fun r hr ↦ (hP i r hr).2) (left_mem_Icc.2 hab.le) ht
  have hdim_t (t : ℝ) : Module.finrank ℝ (TangentSpace IB (γ t)) = 2 :=
    (TauCeti.finrank_tangentSpace (γ t)).trans hd
  have hc_sq : c 0 ^ 2 + c 1 ^ 2 = 1 := by
    have hnorm := orthonormal_two_norm_sq (hdim_t a) (hP_orth a (left_mem_Icc.2 hab.le))
      (curveVelocity IB γ a)
    rw [hspeed a, one_pow] at hnorm
    exact hnorm.symm
  have hγ'_decomp (t : ℝ) (ht : t ∈ Icc a b) :
      curveVelocity IB γ t = c 0 • P 0 t + c 1 • P 1 t := by
    have := orthonormal_two_decomp (hdim_t t) (hP_orth t ht) (curveVelocity IB γ t)
    rwa [hc_eq 0 t ht, hc_eq 1 t ht] at this
  have hrot (t : ℝ) (ht : t ∈ Icc a b) :=
    rotated_frame_curvature hd g hc_sq (e := e) rfl rfl (hP_orth t ht) (hγ'_decomp t ht)
  have hC_scalar (i j : Fin 2) (t : ℝ) (ht : t ∈ Icc a b) :
      C i j t = e i * e j * (g.scalarCurvature (γ t) / 2) :=
    (hC i j t ht).trans ((hrot t ht).2 i j)
  have hK_eq (t : ℝ) (ht : t ∈ Icc a b) : K t = g.scalarCurvature (γ t) / 2 := by
    change C 0 0 t + C 1 1 t = _
    rw [hC_scalar 0 0 t ht, hC_scalar 1 1 t ht]
    simp only [e, Matrix.cons_val_zero, Matrix.cons_val_one]
    linear_combination (g.scalarCurvature (γ t) / 2) * hc_sq
  refine ⟨c, e, E, K, hc_sq, rfl, rfl, fun t ht ↦ (hrot t ht).1, fun t ht ↦ ?_, fun t ht ↦ ?_,
    hK_eq, fun i j t ht ↦ by rw [hC_scalar i j t ht, hK_eq t ht]⟩
  · exact ((contMDiffAt_const (c := e 0)).smul_totalSpace (hP 0 t ht).1).add_sectionAlong
      ((contMDiffAt_const (c := e 1)).smul_totalSpace (hP 1 t ht).1)
  · have hs0 : DifferentiableAt ℝ (sectionCoord ℝ (F := B) γ (fun u ↦ e 0 • P 0 u) (γ t)) t :=
      differentiableAt_sectionCoord γ (fun u ↦ e 0 • P 0 u)
        (((contMDiffAt_const (c := e 0)).smul_totalSpace (hP 0 t ht).1).mdifferentiableAt (by simp))
        (FiberBundle.mem_baseSet_trivializationAt B (TangentSpace IB) (γ t))
    have hs1 : DifferentiableAt ℝ (sectionCoord ℝ (F := B) γ (fun u ↦ e 1 • P 1 u) (γ t)) t :=
      differentiableAt_sectionCoord γ (fun u ↦ e 1 • P 1 u)
        (((contMDiffAt_const (c := e 1)).smul_totalSpace (hP 1 t ht).1).mdifferentiableAt (by simp))
        (FiberBundle.mem_baseSet_trivializationAt B (TangentSpace IB) (γ t))
    rw [alongCurve_add (leviCivitaConnection IB M) γ (fun u ↦ e 0 • P 0 u)
        (fun u ↦ e 1 • P 1 u) hs0 hs1, alongCurve_const_smul, alongCurve_const_smul,
      (hP 0 t ht).2, (hP 1 t ht).2, smul_zero, smul_zero, add_zero]

private theorem normal_jacobi_scalar_data (hd : Module.finrank ℝ B = 2) (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ {γ : ℝ → M}, IsGeodesicCurve IB γ → ∀ {a b : ℝ}, a < b →
    ∀ (E : ∀ t, TangentSpace IB (γ t)) (K : ℝ →ᵇ ℝ),
      (∀ t ∈ Icc a b, Orthonormal ℝ ![curveVelocity IB γ t, E t]) →
      (∀ t ∈ Icc a b, ContMDiffAt 𝓘(ℝ) (IB).tangent ∞ (fun u ↦ TotalSpace.mk' B (γ u) (E u)) t) →
      (∀ t ∈ Icc a b, alongCurve (leviCivitaConnection IB M) γ E t = 0) →
      (∀ t ∈ Icc a b, K t = g.scalarCurvature (γ t) / 2) →
    ∃ (J : ∀ t, TangentSpace IB (γ t)) (j j' : ℝ → ℝ),
      IsJacobiFieldOn IB γ J univ ∧ J a = 0 ∧
      alongCurve (leviCivitaConnection IB M) γ J a = E a ∧
      (∀ t ∈ Icc a b, J t = j t • E t) ∧
      (∀ t ∈ Icc a b, alongCurve (leviCivitaConnection IB M) γ J t = j' t • E t) ∧
      j a = 0 ∧
      (∀ t ∈ Icc a b, HasDerivAt j (j' t) t) ∧
      (∀ t ∈ Icc a b, HasDerivAt j' (-K t * j t) t) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro γ hγ a b hab E K hE_orth hE_smooth hE_par hK_eq
  have hdim_t (t : ℝ) : Module.finrank ℝ (TangentSpace IB (γ t)) = 2 :=
    (TauCeti.finrank_tangentSpace (γ t)).trans hd
  obtain ⟨J, hJ, hJa, hDJa⟩ :=
    (isGeodesicCurveOn_univ.mpr hγ).exists_isJacobiFieldOn isPreconnected_univ (mem_univ a)
      0 (E a)
  have hDJa' : alongCurve (leviCivitaConnection IB M) γ J a = E a := by
    simpa only [alongCurveWithin_univ] using hDJa
  have hE_ortho_a : ⟪E a, curveVelocity IB γ a⟫_ℝ = 0 := by
    simpa using orthonormal_iff_ite.mp (hE_orth a (left_mem_Icc.2 hab.le)) 1 0
  have hJ_normal (t : ℝ) : ⟪J t, curveVelocity IB γ t⟫_ℝ = 0 := by
    have h := (hJ.forall_inner_curveVelocityWithin_eq_zero_iff isPreconnected_univ (mem_univ a)).2
      ⟨by simp [hJa], by simpa [alongCurveWithin_univ, curveVelocityWithin_univ, hDJa'] using
        hE_ortho_a⟩ t (mem_univ t)
    simpa only [curveVelocityWithin_univ] using h
  have hDJ_normal (t : ℝ) :
      ⟪alongCurve (leviCivitaConnection IB M) γ J t, curveVelocity IB γ t⟫_ℝ = 0 := by
    have h := hJ.inner_alongCurveWithin_curveVelocityWithin_eq isPreconnected_univ (mem_univ a)
      (mem_univ t)
    simpa only [alongCurveWithin_univ, curveVelocityWithin_univ, hDJa', hE_ortho_a] using h.symm
  let j : ℝ → ℝ := fun t ↦ ⟪J t, E t⟫_ℝ
  let j' : ℝ → ℝ := fun t ↦ ⟪alongCurve (leviCivitaConnection IB M) γ J t, E t⟫_ℝ
  have hJ_decomp (t : ℝ) (ht : t ∈ Icc a b) : J t = j t • E t := by
    have h := orthonormal_two_decomp (hdim_t t) (hE_orth t ht) (J t)
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, hJ_normal t, zero_smul, zero_add] at h
    exact h
  have hDJ_decomp (t : ℝ) (ht : t ∈ Icc a b) :
      alongCurve (leviCivitaConnection IB M) γ J t = j' t • E t := by
    have h := orthonormal_two_decomp (hdim_t t) (hE_orth t ht)
      (alongCurve (leviCivitaConnection IB M) γ J t)
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, hDJ_normal t, zero_smul, zero_add] at h
    exact h
  refine ⟨J, j, j', hJ, hJa, hDJa', hJ_decomp, hDJ_decomp, by simp [j, hJa], fun t ht ↦ ?_,
    fun t ht ↦ ?_⟩
  · have hdJ := (isMetricCompatible_leviCivitaConnection IB).hasDerivAt_inner_alongCurve
      (hγ.contMDiff_infty.mdifferentiable (by simp) t)
      (by simpa [differentiableWithinAt_univ] using
        hJ.differentiableWithinAt_sectionCoord (mem_univ t))
      (differentiableAt_sectionCoord γ E ((hE_smooth t ht).mdifferentiableAt (by simp))
        (FiberBundle.mem_baseSet_trivializationAt B (TangentSpace IB) (γ t)))
    simpa [j, j', hE_par t ht] using hdJ
  · have hfun : alongCurveWithin (leviCivitaConnection IB M) γ J univ =
        alongCurve (leviCivitaConnection IB M) γ J :=
      funext fun r ↦ alongCurveWithin_univ _ γ J r
    have hsecDJ : DifferentiableAt ℝ
        (sectionCoord ℝ (F := B) γ (alongCurve (leviCivitaConnection IB M) γ J) (γ t)) t := by
      rw [← hfun]
      simpa [differentiableWithinAt_univ] using
        hJ.differentiableWithinAt_sectionCoord_alongCurveWithin (mem_univ t)
    have hdJ := (isMetricCompatible_leviCivitaConnection IB).hasDerivAt_inner_alongCurve
      (hγ.contMDiff_infty.mdifferentiable (by simp) t) hsecDJ
      (differentiableAt_sectionCoord γ E ((hE_smooth t ht).mdifferentiableAt (by simp))
        (FiberBundle.mem_baseSet_trivializationAt B (TangentSpace IB) (γ t)))
    have hD2 : alongCurve (leviCivitaConnection IB M) γ
        (alongCurve (leviCivitaConnection IB M) γ J) t =
        -(leviCivitaConnection IB M).curvatureTensor (γ t) (J t)
          (curveVelocity IB γ t) (curveVelocity IB γ t) := by
      simpa only [hfun, alongCurveWithin_univ, curveVelocityWithin_univ] using
        hJ.alongCurveWithin_alongCurveWithin_eq (mem_univ t)
    have hmat := Library.Jacobi.normal_curvature_matrix hd g (γ t)
      ![curveVelocity IB γ t, E t] (hE_orth t ht) 1 1
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one] at hmat
    have hval : ⟪alongCurve (leviCivitaConnection IB M) γ
        (alongCurve (leviCivitaConnection IB M) γ J) t, E t⟫_ℝ +
        ⟪alongCurve (leviCivitaConnection IB M) γ J t,
          alongCurve (leviCivitaConnection IB M) γ E t⟫_ℝ = -K t * j t := by
      rw [hD2, hE_par t ht, inner_zero_right, add_zero, hJ_decomp t ht]
      simp only [map_smul, LinearMap.smul_apply, inner_neg_left, real_inner_smul_left,
        ← hmat, ← hK_eq t ht]; ring
    exact hdJ.congr_deriv hval

private theorem interior_conjugate_gives_zero (hd : Module.finrank ℝ B = 2) (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ {γ : ℝ → M}, IsGeodesicCurve IB γ → ∀ {a b t : ℝ}, a < b → t ∈ Ioo a b →
    ∀ (E : ∀ r, TangentSpace IB (γ r)) (J : ∀ r, TangentSpace IB (γ r)) (j j' : ℝ → ℝ),
      (∀ r ∈ Icc a b, Orthonormal ℝ ![curveVelocity IB γ r, E r]) →
      IsJacobiFieldOn IB γ J univ → J a = 0 →
      alongCurve (leviCivitaConnection IB M) γ J a = E a →
      (∀ r ∈ Icc a b, J r = j r • E r) →
      (∀ r ∈ Icc a b, alongCurve (leviCivitaConnection IB M) γ J r = j' r • E r) →
      IsConjugateOn IB γ (Icc a t) a t → j t = 0 ∧ j' t ≠ 0 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro γ hγ a b t hab ht E J j j' hE_orth hJ hJa hDJa hJ_decomp hDJ_decomp hconj
  have hdim_a : Module.finrank ℝ (TangentSpace IB (γ a)) = 2 :=
    (TauCeti.finrank_tangentSpace (γ a)).trans hd
  have hEa_norm : ‖E a‖ = 1 := by simpa using (hE_orth a (left_mem_Icc.2 hab.le)).1 1
  have hEt_norm : ‖E t‖ = 1 := by simpa using (hE_orth t (Ioo_subset_Icc_self ht)).1 1
  obtain ⟨_, _, _, V, hV, hVa, hVt, s, hs, hVs⟩ := isConjugateOn_iff.mp hconj
  have hDV_ortho : ⟪alongCurveWithin (leviCivitaConnection IB M) γ V (Icc a t) a,
      curveVelocity IB γ a⟫_ℝ = 0 := by
    have haff := hV.inner_curveVelocityWithin_eq isPreconnected_Icc (left_mem_Icc.2 ht.1.le)
      (right_mem_Icc.2 ht.1.le)
    rw [hVa, hVt, inner_zero_left, inner_zero_left, zero_add] at haff
    have h0 : ⟪alongCurveWithin (leviCivitaConnection IB M) γ V (Icc a t) a,
        curveVelocityWithin IB γ (Icc a t) a⟫_ℝ = 0 :=
      (mul_eq_zero.1 haff.symm).resolve_left (sub_ne_zero.2 ht.1.ne')
    have hvel_eq : curveVelocityWithin IB γ (Icc a t) a = curveVelocity IB γ a := by
      rw [curveVelocityWithin_subset (subset_univ (Icc a t))
          ((uniqueDiffOn_Icc ht.1) a (left_mem_Icc.2 ht.1.le))
          (hγ.contMDiff_infty.mdifferentiable (by simp) a).mdifferentiableWithinAt,
        curveVelocityWithin_univ]
    rwa [hvel_eq] at h0
  let α : ℝ := ⟪alongCurveWithin (leviCivitaConnection IB M) γ V (Icc a t) a, E a⟫_ℝ
  have hDV_eq : alongCurveWithin (leviCivitaConnection IB M) γ V (Icc a t) a = α • E a := by
    have h := orthonormal_two_decomp hdim_a (hE_orth a (left_mem_Icc.2 hab.le))
      (alongCurveWithin (leviCivitaConnection IB M) γ V (Icc a t) a)
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, hDV_ortho, zero_smul, zero_add] at h
    exact h
  have hα_ne : α ≠ 0 := fun hα0 ↦ hVs
    (hV.eq_zero_of_eq_zero_of_alongCurveWithin_eq_zero isPreconnected_Icc
      (left_mem_Icc.2 ht.1.le) hVa (by rw [hDV_eq, hα0, zero_smul]) hs)
  have hV_eq_αJ (r : ℝ) (hr : r ∈ Icc a t) : V r = α • J r := by
    have hαJ : IsJacobiFieldOn IB γ (fun u ↦ α • J u) (Icc a t) :=
      (hJ.const_smul α).mono (uniqueDiffOn_Icc ht.1) (subset_univ _)
    have hDαJ : alongCurveWithin (leviCivitaConnection IB M) γ (fun u ↦ α • J u)
        (Icc a t) a = α • E a := by
      rw [alongCurveWithin_const_smul,
        alongCurveWithin_eq_alongCurve _ γ J ((uniqueDiffOn_Icc ht.1) a (left_mem_Icc.2 ht.1.le))
          (hγ.contMDiff_infty.mdifferentiable (by simp) a)
          (by simpa [differentiableWithinAt_univ] using
            hJ.differentiableWithinAt_sectionCoord (mem_univ a)),
        hDJa]
    exact hV.eq_of_eq_of_alongCurveWithin_eq hαJ isPreconnected_Icc (left_mem_Icc.2 ht.1.le)
      (by simp [hVa, hJa]) (by rw [hDV_eq, hDαJ]) hr
  have hJt : J t = 0 := by
    have := hV_eq_αJ t (right_mem_Icc.2 ht.1.le)
    rw [hVt] at this
    exact (smul_eq_zero.mp this.symm).resolve_left hα_ne
  refine ⟨?_, ?_⟩
  · have := hJ_decomp t (Ioo_subset_Icc_self ht)
    rw [hJt] at this
    exact (smul_eq_zero.mp this.symm).resolve_right (fun h ↦ by simp [h] at hEt_norm)
  · intro hj'0
    have hDJt : alongCurveWithin (leviCivitaConnection IB M) γ J univ t = 0 := by
      rw [alongCurveWithin_univ, hDJ_decomp t (Ioo_subset_Icc_self ht), hj'0, zero_smul]
    have hJzero : ∀ r ∈ (univ : Set ℝ), J r = 0 := fun r hr ↦
      hJ.eq_zero_of_eq_zero_of_alongCurveWithin_eq_zero isPreconnected_univ (mem_univ t)
        hJt hDJt hr
    have hDJ_zero : alongCurve (leviCivitaConnection IB M) γ J a = 0 := by
      rw [← alongCurveWithin_univ,
        alongCurveWithin_congr (leviCivitaConnection IB M) γ J (W := fun _ ↦ 0)
          (Filter.Eventually.of_forall fun r ↦ hJzero r (mem_univ r)) (hJzero a (mem_univ a)),
        alongCurveWithin_zero]
    rw [hDJa] at hDJ_zero
    simp [hDJ_zero] at hEa_norm

private theorem no_interior_conjugate_gives_ne_zero (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ {γ : ℝ → M}, IsGeodesicCurve IB γ → ∀ {a b : ℝ}, a < b →
    ∀ (E : ∀ r, TangentSpace IB (γ r)) (J : ∀ r, TangentSpace IB (γ r)) (j : ℝ → ℝ),
      (∀ r ∈ Icc a b, Orthonormal ℝ ![curveVelocity IB γ r, E r]) →
      IsJacobiFieldOn IB γ J univ → J a = 0 →
      alongCurve (leviCivitaConnection IB M) γ J a = E a →
      (∀ r ∈ Icc a b, J r = j r • E r) →
      (∀ t ∈ Ioo a b, ¬ IsConjugateOn IB γ (Icc a t) a t) →
      ∀ t ∈ Ioo a b, j t ≠ 0 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro γ hγ a b hab E J j hE_orth hJ hJa hDJa hJ_decomp hno
  have hEa_norm : ‖E a‖ = 1 := by simpa using (hE_orth a (left_mem_Icc.2 hab.le)).1 1
  intro t ht hjt
  have hJt : J t = 0 := by rw [hJ_decomp t (Ioo_subset_Icc_self ht), hjt, zero_smul]
  apply hno t ht
  refine isConjugateOn_iff.mpr ⟨left_mem_Icc.2 ht.1.le, right_mem_Icc.2 ht.1.le, ht.1.ne, J,
    hJ.mono (uniqueDiffOn_Icc ht.1) (subset_univ _), hJa, hJt, ?_⟩
  by_contra! hzero
  have hDJ_zero : alongCurveWithin (leviCivitaConnection IB M) γ J (Icc a t) a = 0 := by
    rw [alongCurveWithin_congr (leviCivitaConnection IB M) γ J (W := fun _ ↦ 0)
        (Filter.eventually_of_mem self_mem_nhdsWithin fun r hr ↦ hzero r hr)
        (hzero a (left_mem_Icc.2 ht.1.le)),
      alongCurveWithin_zero]
  have hDJ_eq : alongCurveWithin (leviCivitaConnection IB M) γ J (Icc a t) a =
      alongCurve (leviCivitaConnection IB M) γ J a :=
    alongCurveWithin_eq_alongCurve _ γ J
      ((uniqueDiffOn_Icc ht.1) a (left_mem_Icc.2 ht.1.le))
      (hγ.contMDiff_infty.mdifferentiable (by simp) a)
      (by simpa [differentiableWithinAt_univ] using
        hJ.differentiableWithinAt_sectionCoord (mem_univ a))
  have hEa0 : E a = 0 := by rw [← hDJa, ← hDJ_eq, hDJ_zero]
  simp [hEa0] at hEa_norm

end SurfaceReduction

/-! ### Main provider theorem -/

/-- Strict Dirichlet Morse index criterion for a unit-speed geodesic segment on a closed
connected smooth real surface, in any smooth parallel orthonormal frame along the segment. -/
theorem morseIndex
    (B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    (M : Type v) [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M] :
    GrassmannianEquidistribution.External.MorseIndex B M := by
  intro hd g γ hγ hspeed a b hab P hP hP_orth C hC
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  obtain ⟨c, e, E, K, hc_sq, he0, he1, hE_orth, hE_smooth, hE_par, hK_eq, hC_eq⟩ :=
    parallel_normal_frame_reduction hd g hγ hspeed hab P hP hP_orth C hC
  rw [exists_segmentIndex_neg_iff hc_sq he0 he1 hC_eq]
  obtain ⟨J, j, j', hJ, hJa, hDJa, hJ_decomp, hDJ_decomp, hja, hj_hasDeriv, hj'_hasDeriv⟩ :=
    normal_jacobi_scalar_data hd g hγ hab E K hE_orth hE_smooth hE_par hK_eq
  constructor
  · rintro ⟨t, ht, hconj⟩
    obtain ⟨hjt, hj't⟩ := interior_conjugate_gives_zero hd g hγ hab ht E J j j' hE_orth
      hJ hJa hDJa hJ_decomp hDJ_decomp hconj
    exact scalar_dirichlet_neg_of_interior_zero ht.1 ht.2 K
      (fun r hr ↦ hj_hasDeriv r (Icc_subset_Icc_right ht.2.le hr))
      (fun r hr ↦ hj'_hasDeriv r (Icc_subset_Icc_right ht.2.le hr)) hja hjt hj't
  · rw [dirichletIndex_neg_iff]
    rintro ⟨φ, hφ⟩
    by_contra hno
    push Not at hno
    have hj_ne := no_interior_conjugate_gives_ne_zero g hγ hab E J j hE_orth hJ hJa hDJa
      hJ_decomp hno
    exact hφ.not_ge (scalar_index_nonneg_of_ne_zero_Ioo K.continuous hj_ne
      (fun t ht ↦ hj_hasDeriv t (Ioo_subset_Icc_self ht))
      (fun t ht ↦ hj'_hasDeriv t (Ioo_subset_Icc_self ht)) φ)

end GrassmannianYangyang.Provider
