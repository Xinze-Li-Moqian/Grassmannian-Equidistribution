module

public import Mathlib.Geometry.Manifold.ContMDiffMap
public import Mathlib.Geometry.Manifold.MFDeriv.Basic
import TauCeti.Geometry.Manifold.Immersion.Differential
import Mathlib.Geometry.Manifold.BumpFunction
import Mathlib.Algebra.Field.Periodic
import Mathlib.Analysis.Normed.Module.HahnBanach

/-!
# A smooth function vanishing along a periodic immersion

Immersion charts cut out small arcs as regular level sets. A finite closed cover of the
trace by such arcs has a member containing a relatively open piece of the trace. Thus a
cutoff can isolate that piece, even if the parametrization retraces it several times.
-/

@[expose] public noncomputable section

open Manifold Filter Set Module
open scoped ContDiff Manifold Topology

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)
local notation "IR" => 𝓘(ℝ)

omit [FiniteDimensional ℝ B] [IsManifold 𝓘(ℝ, B) ∞ M] in
private theorem scalar_chart_regular (e : OpenPartialHomeomorph M B)
    (he : e ∈ IsManifold.maximalAtlas IB ∞ M) (p : B →L[ℝ] ℝ) (hp : p ≠ 0)
    {x : M} (hx : x ∈ e.source) :
    mfderiv IB IR (p ∘ e) x ≠ 0 := by
  have heq : (p ∘ e) ∘ e.symm =ᶠ[𝓝 (e x)] p := by
    filter_upwards [e.open_target.mem_nhds (e.map_source hx)] with y hy
    exact congrArg p (e.right_inv hy)
  have h₁ := (contMDiffAt_symm_of_mem_maximalAtlas he (e.map_source hx)).mdifferentiableAt
    (by simp)
  have h₂ : MDifferentiableAt IB IR (p ∘ e) (e.symm (e x)) := by
    rw [e.left_inv hx]
    exact (p.contMDiff.contMDiffAt.comp _ (contMDiffAt_of_mem_maximalAtlas he hx)).mdifferentiableAt
      (by simp)
  intro h
  have hh := heq.symm.mfderiv_eq (I := IB) (I' := IR)
  rw [mfderiv_comp _ h₂ h₁] at hh
  have hz : mfderiv IB IR (p ∘ e) (e.symm (e x)) = 0 := by rwa [e.left_inv hx]
  rw [hz, ContinuousLinearMap.zero_comp, ContinuousLinearMap.comp_zero,
    mfderiv_eq_fderiv, p.fderiv] at hh
  exact hp hh

private theorem regular_arc [Fact (finrank ℝ B = 2)] {γ : ℝ → M}
    (hγ : ContMDiff IR IB ∞ γ) {t : ℝ} (hv : mfderiv IR IB γ t (1 : ℝ) ≠ 0) :
    ∃ (V : Set M) (f : M → ℝ), IsOpen V ∧ ContMDiffOn IB IR ∞ f V ∧
      ∀ᶠ s in 𝓝 t, γ s ∈ V ∧ f (γ s) = 0 ∧ mfderiv IB IR f (γ s) ≠ 0 := by
  have h : IsImmersionAt IR IB ∞ γ t := by
    apply (hγ.contMDiffOn.isImmersionAt_iff_injective_mfderiv isOpen_univ
      (mem_univ t) (by simp)).mpr
    let D : ℝ →L[ℝ] TangentSpace IB (γ t) := mfderiv IR IB γ t
    change Function.Injective (D.toLinearMap)
    apply LinearMap.ker_eq_bot.mp
    apply LinearMap.ker_eq_bot'.mpr
    intro x hx
    change D x = 0 at hx
    have hzero : (x : ℝ) • D 1 = 0 := by
      rw [← map_smul]
      simpa using hx
    exact (smul_eq_zero.mp hzero).resolve_right hv
  have : FiniteDimensional ℝ (ℝ × h.complement) :=
    FiniteDimensional.of_injective h.equiv.toLinearEquiv.toLinearMap h.equiv.injective
  have : FiniteDimensional ℝ h.complement :=
    FiniteDimensional.of_injective (LinearMap.inr ℝ ℝ h.complement) LinearMap.inr_injective
  have hd := h.equiv.toLinearEquiv.finrank_eq
  rw [finrank_prod, finrank_self, Fact.out (p := finrank ℝ B = 2)] at hd
  obtain ⟨w, hw⟩ := (finrank_pos_iff_exists_ne_zero (R := ℝ) (M := h.complement)).mp (by omega)
  obtain ⟨ℓ, -, hℓ⟩ := exists_dual_vector ℝ w (norm_ne_zero_iff.mpr hw)
  let p : B →L[ℝ] ℝ := ℓ.comp
    ((ContinuousLinearMap.snd ℝ ℝ h.complement).comp h.equiv.symm.toContinuousLinearMap)
  have hp : p ≠ 0 := by
    intro hp
    have hz : p (h.equiv (0, w)) = 0 := by rw [hp]; rfl
    apply norm_ne_zero_iff.mpr hw
    simpa [p, hℓ] using hz
  refine ⟨h.codChart.source, p ∘ h.codChart, h.codChart.open_source,
    p.contMDiff.comp_contMDiffOn (contMDiffOn_of_mem_maximalAtlas h.codChart_mem_maximalAtlas),
    ?_⟩
  filter_upwards [h.domChart.open_source.mem_nhds h.mem_domChart_source] with s hs
  have hmem : γ s ∈ h.codChart.source := h.source_subset_preimage_source hs
  refine ⟨hmem, ?_, scalar_chart_regular _ h.codChart_mem_maximalAtlas p hp hmem⟩
  have heq := h.writtenInCharts
  rw [OpenPartialHomeomorph.extend_modelWithCornersSelf,
    OpenPartialHomeomorph.extend_modelWithCornersSelf] at heq
  have hs' := heq (show h.domChart s ∈ h.domChart.target from h.domChart.map_source hs)
  change h.codChart (γ (h.domChart.symm (h.domChart s))) =
    h.equiv (h.domChart s, 0) at hs'
  rw [h.domChart.left_inv hs] at hs'
  simp [p, hs']

/-- A member of a finite closed cover contains a relatively open piece. -/
private theorem open_piece {X ι : Type*} [TopologicalSpace X] {A : ι → Set X}
    (hA : ∀ i, IsClosed (A i)) {C U : Set X} (hU : IsOpen U) (hCU : (C ∩ U).Nonempty)
    (s : Finset ι) (hs : ∀ x ∈ C ∩ U, ∃ i ∈ s, x ∈ A i) :
    ∃ (i : ι) (W : Set X), IsOpen W ∧ (C ∩ W).Nonempty ∧ C ∩ W ⊆ A i := by
  classical
  induction s using Finset.induction_on generalizing U with
  | empty =>
    obtain ⟨x, hx⟩ := hCU
    simpa using hs x hx
  | @insert i s _ ih =>
    by_cases hi : C ∩ U ⊆ A i
    · exact ⟨i, U, hU, hCU, hi⟩
    obtain ⟨x, ⟨hx, hxU⟩, hxi⟩ := not_subset.mp hi
    apply ih (hU.sdiff (hA i)) ⟨x, hx, hxU, hxi⟩
    rintro y ⟨hy, hyU, hyi⟩
    obtain ⟨j, hj, hyj⟩ := hs y ⟨hy, hyU⟩
    exact ⟨j, (Finset.mem_insert.mp hj).resolve_left (by rintro rfl; exact hyi hyj), hyj⟩

/-- A local equation can be supported where it vanishes on every branch of the trace. -/
private theorem localize_equation [T2Space M] {x : M} {C W : Set M} (hW : IsOpen W)
    (hx : x ∈ W) {f : M → ℝ} (hf : ContMDiffOn IB IR ∞ f W)
    (hzero : ∀ y ∈ C ∩ W, f y = 0) (hreg : mfderiv IB IR f x ≠ 0) :
    ∃ F : C^∞⟮IB, M; IR, ℝ⟯, (∀ y ∈ C, F y = 0) ∧ mfderiv IB IR F x ≠ 0 := by
  obtain ⟨b, -, hb⟩ := (SmoothBumpFunction.nhds_basis_tsupport (I := IB) x).mem_iff.mp
    (hW.mem_nhds hx)
  let F := fun y ↦ b y • f y
  have hF : ContMDiff IB IR ∞ F := by
    apply contMDiff_of_tsupport
    intro y hy
    have hy' : y ∈ W := hb (tsupport_smul_subset_left b f hy)
    exact b.contMDiffAt.smul (hf.contMDiffAt (hW.mem_nhds hy'))
  refine ⟨⟨F, hF⟩, ?_, ?_⟩
  · intro y hy
    change b y • f y = 0
    by_cases h : b y = 0
    · rw [h, zero_smul]
    · rw [hzero y ⟨hy, hb (subset_tsupport _ h)⟩, smul_zero]
  · have heq : f =ᶠ[𝓝 x] F := by
      filter_upwards [b.eventuallyEq_one] with y hy
      change b y = 1 at hy
      simp [F, hy]
    change mfderiv IB IR F x ≠ 0
    intro h
    apply hreg
    rw [heq.mfderiv_eq, h, ContinuousLinearMap.comp_zero]

/-- A periodic smooth immersion in a surface lies in the zero set of a smooth function
whose differential is nonzero at some point with parameter strictly between the endpoints
of the period. No assumption on self-intersections or minimality of the period is needed. -/
theorem exists_regular_zero_on_periodic_curve [Fact (finrank ℝ B = 2)] [T2Space M]
    {γ : ℝ → M} {T : ℝ} (hT : 0 < T) (hper : Function.Periodic γ T)
    (hγ : ContMDiff IR IB ∞ γ) (hv : ∀ t, mfderiv IR IB γ t (1 : ℝ) ≠ 0) :
    ∃ f : C^∞⟮IB, M; IR, ℝ⟯, (∀ t, f (γ t) = 0) ∧
      ∃ t ∈ Ioo 0 T, mfderiv IB IR f (γ t) ≠ 0 := by
  choose V f ho hf ha using fun t ↦ regular_arc hγ (hv t)
  choose r hr hball using fun t ↦ Metric.mem_nhds_iff.mp (ha t)
  let A := fun t ↦ γ '' Metric.closedBall t (r t / 2)
  have hA (t : ℝ) : IsClosed (A t) :=
    ((isCompact_closedBall _ _).image hγ.continuous).isClosed
  have htrace : γ '' Icc 0 T = range γ := by simpa using hper.image_Icc hT 0
  obtain ⟨s, hs⟩ := isCompact_Icc.elim_finite_subcover (s := Icc 0 T)
    (fun t ↦ Metric.ball t (r t / 2)) (fun _ ↦ Metric.isOpen_ball)
    (fun t _ ↦ mem_iUnion.mpr ⟨t, Metric.mem_ball_self (half_pos (hr t))⟩)
  have hcover : ∀ x ∈ range γ ∩ univ, ∃ i ∈ s, x ∈ A i := by
    rintro x ⟨hx, -⟩
    obtain ⟨t, ht, rfl⟩ := htrace.symm ▸ hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hs ht)
    obtain ⟨his, hti⟩ := mem_iUnion.mp hi
    exact ⟨i, his, t, Metric.ball_subset_closedBall hti, rfl⟩
  obtain ⟨i, W, hW, ⟨x, hx, hxW⟩, hsub⟩ := open_piece hA isOpen_univ
    ⟨γ 0, mem_range_self _, mem_univ _⟩ s hcover
  have hpiece (y : M) (hy : y ∈ range γ ∩ W) :
      y ∈ V i ∧ f i y = 0 ∧ mfderiv IB IR (f i) y ≠ 0 := by
    obtain ⟨u, hu, rfl⟩ := hsub hy
    exact hball i (Metric.closedBall_subset_ball (half_lt_self (hr i)) hu)
  -- An open patch meeting the trace also meets the image of the open parameter interval.
  obtain ⟨u, hu, rfl⟩ := htrace.symm ▸ hx
  rw [← closure_Ioo hT.ne] at hu
  obtain ⟨t, htW, ht⟩ := mem_closure_iff.mp hu (γ ⁻¹' W) (hW.preimage hγ.continuous) hxW
  have ht' := hpiece (γ t) ⟨mem_range_self _, htW⟩
  obtain ⟨F, hF, hreg⟩ := localize_equation (C := range γ) (hW.inter (ho i)) ⟨htW, ht'.1⟩
    ((hf i).mono inter_subset_right) (fun y hy ↦ (hpiece y ⟨hy.1, hy.2.1⟩).2.1) ht'.2.2
  exact ⟨F, fun u ↦ hF _ (mem_range_self _), t, ht, hreg⟩

end Grassmannian
