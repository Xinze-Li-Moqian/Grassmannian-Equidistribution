module

public import Grassmannian.Analysis.Calculus.StripCoordinates

@[expose] public noncomputable section

open Set Filter MeasureTheory
open scoped Topology ContDiff

namespace Grassmannian.NoWidth

local notation "P" => ℝ × ℝ

/-- A zero horizontal partial derivative on a rectangle gives the same vertical
germ for all nearby horizontal arguments. -/
theorem vertical_germ {f : P → ℝ} {s c : ℝ}
    (h : ∀ᶠ z in 𝓝 (s,c), HasDerivAt (fun t => f (t,z.2)) 0 z.1) :
    ∀ᶠ x in 𝓝 s, (fun y => f (x,y)) =ᶠ[𝓝 c] (fun y => f (s,y)) := by
  obtain ⟨δ,hδ,he⟩ := square_nhds h
  let S := Metric.ball s δ
  filter_upwards [Metric.ball_mem_nhds s hδ] with x hx
  filter_upwards [Metric.ball_mem_nhds c hδ] with y hy
  have hd (a : ℝ) (ha : a ∈ S) : HasDerivAt (fun t => f (t,y)) 0 a :=
    he a y (by simpa [S,Metric.mem_ball,Real.dist_eq] using ha)
      (by simpa [Metric.mem_ball,Real.dist_eq] using hy)
  exact Metric.isOpen_ball.is_const_of_deriv_eq_zero (convex_ball s δ).isPreconnected
    (fun a ha => (hd a ha).differentiableAt.differentiableWithinAt)
    (fun a ha => (hd a ha).deriv) hx (Metric.mem_ball_self hδ)

/-- A local transition preserving the level c and the form dt+s dc translates
both remaining coordinates along each level. -/
theorem contact_translation {a U : P → ℝ} {s c : ℝ}
    (h : ∀ᶠ z in 𝓝 (s,c), DifferentiableAt ℝ a z ∧
      ∀ w, z.1 * w.2 = fderiv ℝ a z w + U z * w.2) :
    ∀ᶠ x in 𝓝 s, a (x,c) = a (s,c) ∧ U (x,c) = U (s,c) + (x-s) := by
  have hv : ∀ᶠ z in 𝓝 (s,c), HasDerivAt (fun t => a (t,z.2)) 0 z.1 := by
    filter_upwards [h] with z hz
    have hd := hz.1.hasFDerivAt.comp_hasDerivAt z.1
      ((hasDerivAt_id z.1).prodMk (hasDerivAt_const z.1 z.2))
    have he : fderiv ℝ a z (1,0) = 0 := by simpa using (hz.2 (1,0)).symm
    exact hd.congr_deriv he
  have hw : ∀ᶠ z in 𝓝 (s,c), deriv (fun t => a (z.1,t)) z.2 = z.1 - U z := by
    filter_upwards [h] with z hz
    rw [partial_right hz.1]
    have he := hz.2 (0,1)
    simp only [mul_one] at he
    linarith
  have ht : Tendsto (fun x => (x,c)) (𝓝 s) (𝓝 (s,c)) :=
    tendsto_id.prodMk_nhds tendsto_const_nhds
  filter_upwards [vertical_germ hv, ht.eventually hw] with x hx hx'
  refine ⟨hx.self_of_nhds, ?_⟩
  change deriv (fun t => a (x,t)) c = x - U (x,c) at hx'
  have hs : deriv (fun t => a (s,t)) c = s - U (s,c) := hw.self_of_nhds
  rw [hx.deriv_eq, hs] at hx'
  linarith

/-- A closed equality on a connected open interval propagates as soon as
equality at each point implies equality as germs. -/
theorem propagate_overlap {Q : Type*} [TopologicalSpace Q] [T2Space Q]
    {f g : ℝ → Q} {S : Set ℝ} {t : ℝ} (ho : IsOpen S) (hp : IsPreconnected S)
    (hf : ∀ x ∈ S, ContinuousAt f x) (hg : ∀ x ∈ S, ContinuousAt g x)
    (he : ∀ x ∈ S, f x = g x → f =ᶠ[𝓝 x] g)
    (ht : t ∈ S) (h : f t = g t) : EqOn f g S := by
  let A := {x | x ∈ S ∧ f x = g x}
  let B := {x | x ∈ S ∧ f x ≠ g x}
  have ha : IsOpen A := by
    apply isOpen_iff_mem_nhds.mpr
    rintro x ⟨hx,hx'⟩
    exact (ho.eventually_mem hx).and (he x hx hx')
  have hb : IsOpen B := by
    apply isOpen_iff_mem_nhds.mpr
    rintro x ⟨hx,hx'⟩
    have hh : ContinuousAt (fun z => (f z,g z)) x :=
      (hf x hx).prodMk_nhds (hg x hx)
    have hu : IsOpen {p : Q × Q | p.1 ≠ p.2} := isOpen_ne_fun continuous_fst continuous_snd
    exact (ho.eventually_mem hx).and (hh.eventually (hu.eventually_mem hx'))
  have hd : Disjoint A B := Set.disjoint_left.mpr fun _ h₁ h₂ => h₂.2 h₁.2
  have hc : S ⊆ A ∪ B := fun x hx =>
    (eq_or_ne (f x) (g x)).imp (fun h => ⟨hx,h⟩) (fun h => ⟨hx,h⟩)
  have hsub := hp.subset_left_of_subset_union ha hb hd hc ⟨t,ht,ht,h⟩
  exact fun _ hx => (hsub hx).2

end Grassmannian.NoWidth
