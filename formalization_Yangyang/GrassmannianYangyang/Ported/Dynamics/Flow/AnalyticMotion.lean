-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/AnalyticMotion.lean (last changed d40ad8a47, sha256 d0c36aff48d43d2532a3f9b134c844c063479ac39e521a75ec6b7a68f71335b3).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.ODE.PicardPath
public import GrassmannianYangyang.Ported.Dynamics.Flow.SmoothMotion

/-!
# Analytic dependence of a local time map on its starting point

The initial map need not be the identity. On a connected time interval
analyticity at the source point is equivalent at any two times. Uniform
bounds are used only in a neighborhood of the intermediate time.
-/

public section

noncomputable section

open Set Filter TopologicalSpace Metric
open scoped Topology

namespace GrassmannianEquidistribution.Microlocal.SmoothMotion

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
  {I : Opens ℝ} {U Ω : Opens E} {X : E → E} {x : E} {t : ℝ}
  (m : SmoothMotion I U Ω X)

/-- A single analytic endpoint function compares all sufficiently nearby
times, including the reversed pair. -/
theorem analyticAt_nearby (ht : t ∈ I) (hx : x ∈ U) (hX : AnalyticAt ℝ X (m.e t x)) :
    ∀ᶠ s in 𝓝 t, AnalyticAt ℝ (m.e t) x ↔ AnalyticAt ℝ (m.e s) x := by
  obtain ⟨F, ε, ha, hε, hF⟩ := analytic_endpoint_of_trajectory hX
  obtain ⟨b, hb, hfa⟩ := Metric.mem_nhds_iff.mp ha.eventually_analyticAt
  let c := min ε b
  have hc : 0 < c := lt_min hε hb
  let D := (I : Set ℝ) ×ˢ (U : Set E)
  have hD : D ∈ 𝓝 (t, x) := (I.isOpen.prod U.isOpen).mem_nhds ⟨ht, hx⟩
  have hm := m.joint.continuousOn.continuousAt hD
  obtain ⟨T, W, hT, ht', hW, hx', hsub⟩ := mem_nhds_prod_iff'.mp
    (inter_mem hD (hm.preimage_mem_nhds (ball_mem_nhds (m.e t x) hc)))
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp (hT.mem_nhds ht')
  let R := min r (c / 2)
  have hR : 0 < R := lt_min hr (half_pos hc)
  have hdist {s : ℝ} (hs : s ∈ ball t R) {y : E} (hy : y ∈ W) :
      (s ∈ I ∧ y ∈ U) ∧ dist (m.e s y) (m.e t x) < c :=
    hsub (show (s, y) ∈ T ×ˢ W from ⟨hball (ball_subset_ball (min_le_left _ _) hs), hy⟩)
  have hstep (u : ℝ) (hu : u ∈ ball t R) (v : ℝ) (hv : v ∈ ball t R)
      (han : AnalyticAt ℝ (m.e u) x) : AnalyticAt ℝ (m.e v) x := by
    have hδ : dist (v - u) 0 < c := by
      rw [dist_zero_right, ← dist_eq_norm]
      have h₁ := (lt_min_iff.mp (mem_ball.mp hu)).2
      have h₂ := (lt_min_iff.mp (mem_ball.mp hv)).2
      linarith [dist_triangle_right v u t]
    have haf : AnalyticAt ℝ F (v - u, m.e u x) := by
      apply hfa
      rw [mem_ball, Prod.dist_eq, max_lt_iff]
      exact ⟨(lt_min_iff.mp hδ).2, (lt_min_iff.mp (hdist hu hx').2).2⟩
    have hf : AnalyticAt ℝ (fun y ↦ F (v - u, m.e u y)) x :=
      haf.comp_of_eq (analyticAt_const.prod han) rfl
    apply hf.congr
    filter_upwards [hW.mem_nhds hx'] with y hy
    let g := fun s ↦ u + s * (v - u)
    have hg (s : ℝ) (hs : s ∈ Icc (0 : ℝ) 1) : g s ∈ ball t R := by
      have he : g s = (1 - s) • u + s • v := by simp [g]; ring
      rw [he]
      exact convex_ball t R hu hv (sub_nonneg.mpr hs.2) hs.1 (by ring)
    have hpath := hF (v - u) (fun s ↦ m.e (g s) y) (lt_min_iff.mp hδ).1
      (fun s hs ↦ (lt_min_iff.mp (hdist (hg s hs) hy).2).1) (fun s hs ↦ by
        have hh := (hdist (hg s hs) hy).1
        have hd : HasDerivAt g (v - u) s := by
          simpa [g] using ((hasDerivAt_id' s).mul_const (v - u)).const_add u
        exact (m.ode (g s) hh.1 y hh.2).scomp s hd)
    simpa [g] using hpath
  filter_upwards [ball_mem_nhds t hR] with s hs
  exact ⟨hstep t (mem_ball_self hR) s hs, hstep s hs t (mem_ball_self hR)⟩

theorem analyticAt_iff (hI : IsPreconnected (I : Set ℝ))
    (hx : x ∈ U) (hX : AnalyticOnNhd ℝ X Ω) {s t : ℝ} (hs : s ∈ I) (ht : t ∈ I) :
    AnalyticAt ℝ (m.e s) x ↔ AnalyticAt ℝ (m.e t) x := by
  exact hI.induction₂ (fun r v ↦ AnalyticAt ℝ (m.e r) x ↔ AnalyticAt ℝ (m.e v) x)
    (fun r hr ↦ (m.analyticAt_nearby hr hx (hX _ (m.maps r hx))).filter_mono nhdsWithin_le_nhds)
    (fun _ _ _ _ _ _ ↦ Iff.trans) (fun _ _ _ _ ↦ Iff.symm) hs ht

end GrassmannianEquidistribution.Microlocal.SmoothMotion

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
theorem analyticAt_of_transition {f g : OpenPartialHomeomorph E E} {x : E}
    (hx : x ∈ f.source) (ht : AnalyticAt ℝ (f.symm.trans g) (f x))
    (hf : AnalyticAt ℝ f x) : AnalyticAt ℝ g x := by
  apply (ht.comp hf).congr
  filter_upwards [f.open_source.mem_nhds hx] with y hy
  simp only [Function.comp_apply, OpenPartialHomeomorph.trans_apply, f.left_inv hy]

end GrassmannianEquidistribution.Microlocal
