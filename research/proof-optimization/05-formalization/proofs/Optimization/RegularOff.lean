module
import all Grassmannian.Geometry.Surface.ImmersedZero
public import Optimization.NullHits
import Mathlib.Geometry.Manifold.BumpFunction

/-!
# A regular zero isolating a piece of a periodic curve off K
Adapted from Geometry.Surface.ImmersedZero. Intersect the trace with
the complement of K *before* the finite closed cover argument. This
allows a single clean patch disjoint from K without requiring the
entire trace or its self-intersections to be disjoint from K.
-/

@[expose] public noncomputable section
open Manifold Filter Set Module
open scoped ContDiff Manifold Topology
namespace Grassmannian.Optimization.Away
variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
local notation "IB" => 𝓘(ℝ, B)
local notation "IR" => 𝓘(ℝ)

/-- A local equation can be supported where it vanishes on every branch of the trace. -/
private theorem localize_off [T2Space M] {x : M} {C W : Set M} (hW : IsOpen W)
    (hx : x ∈ W) {f : M → ℝ} (hf : ContMDiffOn IB IR ∞ f W)
    (hzero : ∀ y ∈ C ∩ W, f y = 0) (hreg : mfderiv IB IR f x ≠ 0) :
    ∃ F : C^∞⟮IB, M; IR, ℝ⟯, (∀ y ∈ C, F y = 0) ∧ mfderiv IB IR F x ≠ 0 ∧ tsupport F ⊆ W := by
  obtain ⟨b, -, hb⟩ := (SmoothBumpFunction.nhds_basis_tsupport (I := IB) x).mem_iff.mp
    (hW.mem_nhds hx)
  let F := fun y ↦ b y • f y
  have hF : ContMDiff IB IR ∞ F := by
    apply contMDiff_of_tsupport
    intro y hy
    have hy' : y ∈ W := hb (tsupport_smul_subset_left b f hy)
    exact b.contMDiffAt.smul (hf.contMDiffAt (hW.mem_nhds hy'))
  refine ⟨⟨F, hF⟩, ?_, ?_,(tsupport_smul_subset_left b f).trans hb⟩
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
theorem exists_regular_off [Fact (finrank ℝ B = 2)] [T2Space M]
    {γ : ℝ → M} {T : ℝ} {K : Set M} (hk : IsClosed K)
    (haway : ∃ t, γ t ∉ K) (hT : 0 < T) (hper : Function.Periodic γ T)
    (hγ : ContMDiff IR IB ∞ γ) (hv : ∀ t, mfderiv IR IB γ t (1 : ℝ) ≠ 0) :
    ∃ f : C^∞⟮IB, M; IR, ℝ⟯, (∀ t, f (γ t) = 0) ∧
      (∀ᶠ x in 𝓝ˢ K, f x = 0) ∧ ∃ t ∈ Ioo 0 T, mfderiv IB IR f (γ t) ≠ 0 := by
  choose V f ho hf ha using fun t ↦ regular_arc hγ (hv t)
  choose r hr hball using fun t ↦ Metric.mem_nhds_iff.mp (ha t)
  let A := fun t ↦ γ '' Metric.closedBall t (r t / 2)
  have hA (t : ℝ) : IsClosed (A t) :=
    ((isCompact_closedBall _ _).image hγ.continuous).isClosed
  have htrace : γ '' Icc 0 T = range γ := by simpa using hper.image_Icc hT 0
  obtain ⟨s, hs⟩ := isCompact_Icc.elim_finite_subcover (s := Icc 0 T)
    (fun t ↦ Metric.ball t (r t / 2)) (fun _ ↦ Metric.isOpen_ball)
    (fun t _ ↦ mem_iUnion.mpr ⟨t, Metric.mem_ball_self (half_pos (hr t))⟩)
  have hcover : ∀ x ∈ (range γ ∩ Kᶜ) ∩ univ, ∃ i ∈ s, x ∈ A i := by
    rintro x ⟨⟨hx,-⟩, -⟩
    obtain ⟨t, ht, rfl⟩ := htrace.symm ▸ hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hs ht)
    obtain ⟨his, hti⟩ := mem_iUnion.mp hi
    exact ⟨i, his, t, Metric.ball_subset_closedBall hti, rfl⟩
  obtain ⟨u,hu⟩ := haway
  obtain ⟨i, V', hV', ⟨x, ⟨hx,hK⟩, hxV⟩, hsub⟩ := open_piece (C := range γ ∩ Kᶜ) hA isOpen_univ
    ⟨γ u, ⟨mem_range_self _,hu⟩, mem_univ _⟩ s hcover
  let W := V' ∩ Kᶜ
  have hxW : x ∈ W := ⟨hxV,hK⟩
  have hW : IsOpen W := hV'.inter hk.isOpen_compl
  have hpiece (y : M) (hy : y ∈ range γ ∩ W) :
      y ∈ V i ∧ f i y = 0 ∧ mfderiv IB IR (f i) y ≠ 0 := by
    obtain ⟨u, hu, rfl⟩ := hsub ⟨⟨hy.1,hy.2.2⟩,hy.2.1⟩
    exact hball i (Metric.closedBall_subset_ball (half_lt_self (hr i)) hu)
  -- An open patch meeting the trace also meets the image of the open parameter interval.
  obtain ⟨u, hu, rfl⟩ := htrace.symm ▸ hx
  rw [← closure_Ioo hT.ne] at hu
  obtain ⟨t, htW, ht⟩ := mem_closure_iff.mp hu (γ ⁻¹' W) (hW.preimage hγ.continuous) hxW
  have ht' := hpiece (γ t) ⟨mem_range_self _, htW⟩
  obtain ⟨F, hF, hreg, hsup⟩ := localize_off (C := range γ) (hW.inter (ho i)) ⟨htW, ht'.1⟩
    ((hf i).mono inter_subset_right) (fun y hy ↦ (hpiece y ⟨hy.1, hy.2.1⟩).2.1) ht'.2.2
  refine ⟨F, fun u ↦ hF _ (mem_range_self _), ?_, t, ht, hreg⟩
  have hK' : K ⊆ (tsupport F)ᶜ := fun x hx h ↦ (hsup h).1.2 hx
  filter_upwards [(isClosed_tsupport F).isOpen_compl.mem_nhdsSet.mpr hK'] with x hx
  by_contra h
  exact hx (subset_tsupport F h)

end Grassmannian.Optimization.Away

