module

public import Grassmannian.Dynamics.Flow.TransverseSection
public import Mathlib.Analysis.Calculus.MeanValue
public import Mathlib.Analysis.Calculus.ContDiff.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.Analysis.Complex.Basic

/-! # Dense nondegenerate periodic points and local first integrals

The return germ may be chosen separately at each periodic point. The coordinates
are kept fixed near the center so the derivatives lie in a single normed space.
-/

@[expose] public noncomputable section

open Filter Set
open scoped Topology
namespace Grassmannian.PeriodicRigidity

variable {Y : Type*} [TopologicalSpace Y] {φ : Flow ℝ Y} {p : Y}
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- A nondegenerate fixed point of a local symmetry is a critical point.
No eigenvalue restriction other than exclusion of 1 is used. -/
theorem critical {P : E → E} {f : E → ℂ} {x : E}
    (hfix : P x = x) (hP : DifferentiableAt ℝ P x)
    (hnd : ∀ v, fderiv ℝ P x v = v → v = 0)
    (hf : DifferentiableAt ℝ f x) (hinv : f ∘ P =ᶠ[𝓝 x] f) :
    fderiv ℝ f x = 0 := by
  let A : E →ₗ[ℝ] E := (fderiv ℝ P x).toLinearMap - LinearMap.id
  have hinj : Function.Injective A := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro v hv
    exact hnd v (sub_eq_zero.mp (show fderiv ℝ P x v - v = 0 from hv))
  have heq := hinv.fderiv_eq (𝕜 := ℝ)
  rw [fderiv_comp x (hfix.symm ▸ hf : DifferentiableAt ℝ f (P x)) hP, hfix] at heq
  ext v
  obtain ⟨w, rfl⟩ := LinearMap.surjective_of_injective hinj v
  change fderiv ℝ f x (fderiv ℝ P x w - w) = 0
  rw [map_sub, sub_eq_zero]
  exact congrArg (fun L : E →L[ℝ] ℂ ↦ L w) heq

/-- On the section, one may choose a different return time at each periodic point. -/
def RegularReturns (e : FlowCoordinates φ p E) : Prop :=
  ∀ᶠ x in 𝓝 (0 : E), (∃ t : ℝ, 0 < t ∧ φ t (e.slice x) = e.slice x) →
    ∃ T : ℝ, 0 < T ∧ φ T (e.slice x) = e.slice x ∧
      DifferentiableAt ℝ (e.poincare T) x ∧
      ∀ v, fderiv ℝ (e.poincare T) x v = v → v = 0

/-- Density in the ambient flow box gives density on its transverse slice.
The invariant function may be defined arbitrarily away from the box. -/
theorem local_constancy_of_dense_set (e : FlowCoordinates φ p E) {K : Set Y} (hK : K ∈ 𝓝 p)
    {P : Set Y} (hd : K ⊆ closure P) (hinv : ∀ s : ℝ, ∀ y ∈ P, φ s y ∈ P)
    (hret : ∀ᶠ x in 𝓝 (0 : E), e.slice x ∈ P →
      ∃ T : ℝ, 0 < T ∧ φ T (e.slice x) = e.slice x ∧
        DifferentiableAt ℝ (e.poincare T) x ∧
        ∀ v, fderiv ℝ (e.poincare T) x v = v → v = 0) {u : Y → ℂ}
    (hf : ContDiffAt ℝ 1 (u ∘ e.slice) 0)
    (hu : ∀ y ∈ K, ∀ t, φ t y ∈ K → u (φ t y) = u y) :
    ∀ᶠ y in 𝓝 p, u y = u p := by
  let f := u ∘ e.slice
  let V := interior {z | φ (e.clock z) (e.slice (e.project z)) = z}
  have hV : V ∈ 𝓝 p := isOpen_interior.mem_nhds
    (mem_interior_iff_mem_nhds.mpr e.flow_slice)
  have box (z) (hz : z ∈ V) : φ (e.clock z) (e.slice (e.project z)) = z :=
    interior_subset hz
  have hnear : ∀ᶠ x in 𝓝 (0 : E), e.slice x ∈ interior K ∧
      e.slice x ∈ V ∧ ((0 : ℝ), x) ∈ e.toOpenPartialHomeomorph.target ∧
      e.project (e.slice x) = x ∧ ContDiffAt ℝ 1 f x ∧
      (e.slice x ∈ P →
        ∃ T : ℝ, 0 < T ∧ φ T (e.slice x) = e.slice x ∧
          DifferentiableAt ℝ (e.poincare T) x ∧
          ∀ v, fderiv ℝ (e.poincare T) x v = v → v = 0) := by
    have h0 : Tendsto (fun y : E ↦ ((0 : ℝ), y)) (𝓝 0) (𝓝 0) :=
      tendsto_const_nhds.prodMk_nhds tendsto_id
    filter_upwards [e.slice_tendsto (isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.mpr hK)),
      e.slice_tendsto hV, h0 (e.toOpenPartialHomeomorph.open_target.mem_nhds e.target_zero),
      e.project_slice, hf.eventually (by simp), hret] with x hx hv ht he hc h
    exact ⟨hx, hv, ht, he, hc, h⟩
  obtain ⟨r, hr, good⟩ := Metric.mem_nhds_iff.mp hnear
  let U := Metric.ball (0 : E) r
  have ho : IsOpen U := Metric.isOpen_ball
  have hs : ContDiffOn ℝ 1 f U :=
    fun x hx ↦ (good hx).2.2.2.2.1.contDiffWithinAt
  have hproj (x) (hx : x ∈ U) : Tendsto e.project (𝓝 (e.slice x)) (𝓝 x) := by
    have hh : ContinuousAt e.project (e.slice x) :=
      (e.toOpenPartialHomeomorph.continuousAt
        (e.toOpenPartialHomeomorph.map_target (good hx).2.2.1)).snd
    simpa only [(good hx).2.2.2.1] using hh.tendsto
  have hcrit (x) (hx : x ∈ U) (hp : e.slice x ∈ P) :
      fderiv ℝ f x = 0 := by
    obtain ⟨hk, hv, hsrc, he, hcx, hnd⟩ := good hx
    obtain ⟨T, _, ht, hP, hno⟩ := hnd hp
    have hslice : ContinuousAt e.slice x :=
      (e.toOpenPartialHomeomorph.symm.continuousAt hsrc).comp_of_eq
        (continuousAt_const.prodMk continuousAt_id) rfl
    have hfix : e.poincare T x = x := by rw [FlowCoordinates.poincare, ht, he]
    have hend : Tendsto (fun y ↦ φ T (e.slice y)) (𝓝 x) (𝓝 (e.slice x)) := by
      simpa only [Function.comp_def, ht] using!
        ((φ.continuous_toFun T).continuousAt.comp hslice).tendsto
    have hpt : Tendsto (e.poincare T) (𝓝 x) (𝓝 x) := (hproj x hx).comp hend
    have hk' := mem_interior_iff_mem_nhds.mp hk
    refine critical hfix hP hno (hcx.differentiableAt one_ne_zero) ?_
    filter_upwards [hslice.tendsto hk', hend hk', hend (isOpen_interior.mem_nhds hv),
      (hslice.tendsto.comp hpt) hk'] with y hy hy' hv' hpy
    have hbox : φ (e.clock (φ T (e.slice y))) (e.slice (e.poincare T y)) =
        φ T (e.slice y) := box _ hv'
    exact (hu _ hpy _ (hbox.symm ▸ hy' : φ (e.clock (φ T (e.slice y)))
      (e.slice (e.poincare T y)) ∈ K)).symm.trans
        ((congrArg u hbox).trans (hu _ hy T hy'))
  have hz : Set.EqOn (fderiv ℝ f) 0 U := by
    intro x hx
    change fderiv ℝ f x = 0
    by_contra hn
    have hne := ((hs.continuousOn_fderiv_of_isOpen ho le_rfl).continuousAt
      (ho.mem_nhds hx)).eventually_ne hn
    have hfreq := mem_closure_iff_frequently.mp (hd (interior_subset (good hx).1))
    obtain ⟨z, hzP, hv, hzU, hbad⟩ :=
      (hfreq.and_eventually ((eventually_mem_set.mpr (isOpen_interior.mem_nhds (good hx).2.1)).and
        (((hproj x hx).eventually (eventually_mem_set.mpr (ho.mem_nhds hx))).and
        ((hproj x hx).eventually hne)))).exists
    apply hbad
    apply hcrit _ hzU
    have eq : e.slice (e.project z) = φ (-e.clock z) z := by
      apply Eq.symm
      exact (congrArg (φ (-e.clock z)) (box _ hv).symm).trans (by
        rw [← φ.map_add, neg_add_cancel, φ.map_zero_apply])
    rw [eq]
    exact hinv _ _ hzP
  have hzero : (0 : E) ∈ U := Metric.mem_ball_self hr
  have hconst (y : E) (hy : y ∈ U) : f y = f 0 :=
    ho.is_const_of_fderiv_eq_zero (convex_ball (0 : E) r).isPreconnected
      (hs.differentiableOn one_ne_zero) hz hy hzero
  have ht := hproj 0 hzero
  rw [e.slice_zero] at ht
  filter_upwards [hK, hV, ht (ho.mem_nhds hzero)] with z hk hv hx
  have h1 := hu _ (interior_subset (good hx).1) (e.clock z) (by rw [box z hv]; exact hk)
  rw [box z hv] at h1
  exact h1.trans ((hconst _ hx).trans (congrArg u e.slice_zero))

/-- Specialization to the entire periodic set, allowing a different period at each point. -/
theorem local_constancy (e : FlowCoordinates φ p E) {K : Set Y} (hK : K ∈ 𝓝 p)
    (hd : K ⊆ closure {y | ∃ t : ℝ, 0 < t ∧ φ t y = y})
    (hret : RegularReturns e) {u : Y → ℂ}
    (hf : ContDiffAt ℝ 1 (u ∘ e.slice) 0)
    (hu : ∀ y ∈ K, ∀ t, φ t y ∈ K → u (φ t y) = u y) :
    ∀ᶠ y in 𝓝 p, u y = u p := by
  refine local_constancy_of_dense_set e hK hd ?_ hret hf hu
  rintro s y ⟨T,hT,he⟩
  exact ⟨T, hT, by rw [← φ.map_add, add_comm, φ.map_add, he]⟩

end Grassmannian.PeriodicRigidity
