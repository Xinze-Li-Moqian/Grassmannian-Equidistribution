module

public import GrassmannianEquidistribution.Analysis.Analytic.GraphCrossings
public import GrassmannianEquidistribution.Dynamics.Flow.LevelCrossings
public import GrassmannianEquidistribution.Paper.External.AbbondandoloMajer

/-! # Proposition 3.4 (`prop:analytic`), the analytic first-integral obstruction

We use a weaker hypothesis than tangent transversality here. A curve of
backward-asymptotic points through the homoclinic point must fail to stay
in the local forward-stable branch as a germ.
-/

@[expose] public noncomputable section

open Filter Set
open scoped Topology

namespace GrassmannianEquidistribution

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p q : N}
variable [T2Space N] [RegularSpace N] (γ : φ.PeriodicTrajectory)
  (e : FlowCoordinates φ γ.point (ℝ × ℝ))

theorem constant_at_homoclinic (ham : External.AbbondandoloMajer)
    (hF : AnalyticAt ℝ (e.poincare γ.period) 0) (hs : DiagonalSaddle (e.poincare γ.period))
    (hq : Approaches φ γ.point q atTop) (ho : q ∉ φ.orbit γ.point)
    {c : ℝ → N} (h0 : c 0 = q) (hc : ContinuousAt c 0)
    (hn : ¬ StableBranch φ γ.point c) (hu : ∀ᶠ a in 𝓝 0, Approaches φ γ.point (c a) atBot)
    {D : Set N} {f : N → ℂ} (hp : γ.point ∈ D) (hd : ∀ z t, φ t z ∈ D ↔ z ∈ D)
    (hop : IsOpen D) (hcont : ∀ z ∈ D, ContinuousAt f z)
    (hi : ∀ z ∈ D, ∀ t, f (φ t z) = f z) (ha : AnalyticAt ℝ (f ∘ e.slice) 0) :
    ∀ᶠ z in 𝓝 γ.point, f z = f γ.point := by
  have hv : ∀ᶠ a in 𝓝 0, ∀ t, f (φ t (c a)) = f γ.point := by
    filter_upwards [hu] with a h t
    obtain ⟨hma,hea⟩ := h.value hp hd hop hcont hi
    exact (hi _ hma t).trans hea
  obtain ⟨r,⟨w,h₀,hw,_,hw'⟩,hcross,hr⟩ :=
    ((stableGraph_of_saddle ham hF (e.poincare_zero γ.apply_period) hs).and
      ((e.level_crossings γ hq ho h0 hc hn hv).and self_mem_nhdsWithin)).exists
  have hb : ∀ᶠ y in 𝓝[≠] ((0,0) : ℝ × ℝ), |y.1| < r := by
    apply Eventually.filter_mono nhdsWithin_le_nhds
    exact continuousAt_fst.abs.eventually (gt_mem_nhds (by simpa using hr))
  have hs' : ∀ᶠ y in 𝓝 ((0,0) : ℝ × ℝ), f (e.slice y) = f γ.point := by
    apply analytic_constant_at_graph ha hw h₀
    refine (hcross.and_eventually hb).mono ?_
    rintro y ⟨⟨hy,hcl⟩,hy'⟩
    refine ⟨((hw' y).mp hy).2,mem_closure_iff_frequently.mpr ?_⟩
    have ht : ∀ᶠ v in 𝓝 y, |v.1| < r :=
      continuousAt_fst.abs.eventually (gt_mem_nhds hy')
    exact ((mem_closure_iff_frequently.mp hcl).and_eventually ht).mono
      fun v h ↦ ⟨fun he ↦ h.1.1 ((hw' v).mpr ⟨h.2.le,he⟩),h.1.2⟩
  have ht : Tendsto e.project (𝓝 γ.point) (𝓝 0) := by
    simpa using e.continuousAt_project.tendsto
  filter_upwards [ht.eventually hs',e.flow_slice,hop.eventually_mem hp] with z hz he hm
  have hmem := (hd _ (e.clock z)).mp (show φ (e.clock z) (e.slice (e.project z)) ∈ D by
    rw [he]; exact hm)
  exact (congrArg f he).symm.trans ((hi _ hmem _).trans hz)

end GrassmannianEquidistribution
