module

public import GrassmannianEquidistribution.Analysis.Analytic.TransverseZeros

/-! # Straightening an analytic graph in the transverse identity theorem -/

@[expose] public noncomputable section

open Set Filter Metric
open scoped Topology ContDiff

namespace GrassmannianEquidistribution

local notation "P" => ℝ × ℝ

theorem analytic_constant_at_graph {f : P → ℂ} {w : ℝ → ℝ} {c : ℂ}
    (hf : AnalyticAt ℝ f 0) (hw : AnalyticAt ℝ w 0) (h0 : w 0 = 0)
    (h : ∃ᶠ y in 𝓝[≠] (0 : P), y.2 = w y.1 ∧
      y ∈ closure {v : P | v.2 ≠ w v.1 ∧ f v = c}) :
    ∀ᶠ y in 𝓝 (0 : P), f y = c := by
  let b : P → P := fun p ↦ (p.1,p.2 + w p.1)
  let u : P → P := fun p ↦ (p.1,p.2 - w p.1)
  have hb : AnalyticAt ℝ b 0 :=
    analyticAt_fst.prod (analyticAt_snd.add (hw.comp_of_eq analyticAt_fst rfl))
  have hu : AnalyticAt ℝ u 0 :=
    analyticAt_fst.prod (analyticAt_snd.sub (hw.comp_of_eq analyticAt_fst rfl))
  have hb0 : b 0 = 0 := by simp [b,h0]
  have hu0 : u 0 = 0 := by simp [u,h0]
  have he : ∀ᶠ p in 𝓝 (0 : P), (f ∘ b) p = c := by
    apply analytic_constant_at_crossings c (hf.comp_of_eq hb hb0)
    rw [frequently_nhdsWithin_iff] at h ⊢
    apply (show Tendsto Prod.fst (𝓝 (0 : P)) (𝓝 0) from continuousAt_fst).frequently
    refine (h.and_eventually hu.eventually_analyticAt).mono ?_
    rintro y ⟨⟨⟨hy,hy'⟩,hn⟩,hc⟩
    refine ⟨?_,fun he ↦ hn (Prod.ext he (by rw [hy,show y.1 = 0 from he,h0]; rfl))⟩
    have he : (y.1,(0 : ℝ)) = u y := by simp [u,hy]
    rw [he,mem_closure_iff_frequently]
    apply hc.continuousAt.tendsto.frequently
    exact (mem_closure_iff_frequently.mp hy').mono fun v h' ↦
      ⟨sub_ne_zero.mpr h'.1,by simpa [b,u] using h'.2⟩
  have ht : Tendsto u (𝓝 0) (𝓝 0) := by simpa only [hu0] using hu.continuousAt.tendsto
  filter_upwards [ht.eventually he] with p hp
  simpa [b,u] using hp

end GrassmannianEquidistribution
