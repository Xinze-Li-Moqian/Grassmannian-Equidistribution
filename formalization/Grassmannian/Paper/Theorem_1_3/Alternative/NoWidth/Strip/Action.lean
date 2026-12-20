module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Panel

@[expose] public noncomputable section
open Bundle Filter MeasureTheory Module Set TopologicalSpace TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.NoWidth
open Grassmannian.Surfaces.Dynamics

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  {g : SmoothMetric B M}

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M
local notation "P" => Plane

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
/-- The pairing of a lifted curve only depends on its first derivative. -/
theorem pairing_comp {F : Space → g.Sphere} (hF : SmoothAt g F 0)
    {w : V → Space} (h₀ : w 0 = 0) (h : DifferentiableAt ℝ w 0) (e : V) :
    let _ : RiemannianBundle (fun x : M => TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    inner ℝ (F (w 0)).val.snd
      (mfderiv 𝓘(ℝ,V) IB ((fun z => (F z).val.proj) ∘ w) 0 e) =
    inner ℝ (F 0).val.snd
      (mfderiv 𝓘(ℝ,Space) IB (fun z => (F z).val.proj) 0 (fderiv ℝ w 0 e)) := by
  let _ : RiemannianBundle (fun x : M => TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hd : MDifferentiableAt 𝓘(ℝ,Space) IB (fun z => (F z).val.proj) (w 0) := by
    rw [h₀]
    exact ((Bundle.contMDiffAt_proj (n := 1) _).mdifferentiableAt (by simp)).comp _
      (ContMDiffAt.mdifferentiableAt hF (by simp))
  have hc := mfderiv_comp (I := 𝓘(ℝ,V)) (I' := 𝓘(ℝ,Space)) (I'' := IB)
    (f := w) (g := fun z => (F z).val.proj) 0 hd h.mdifferentiableAt
  rw [hc]
  change inner ℝ (F (w 0)).val.snd
    (mfderiv 𝓘(ℝ,Space) IB (fun z => (F z).val.proj) (w 0) (mfderiv 𝓘(ℝ,V) 𝓘(ℝ,Space) w 0 e)) = _
  rw [mfderiv_eq_fderiv]
  generalize w 0 = y at h₀ ⊢
  subst h₀
  rfl

/-- A local flow description and the normalized form on the section give
the action on arbitrary differentiable curves, even when they are not smooth. -/
theorem action_lift {F : Space → g.Sphere} (hF : SmoothAt g F 0)
    {d : Disk g} {a : Space → ℝ} {U : Space → P}
    (hD : Good d (U 0)) (ha : ContDiffAt ℝ ∞ a 0) (hU : ContDiffAt ℝ ∞ U 0)
    (he : ∀ᶠ z in 𝓝 (0:Space), F z = g.flow (a z) (d.σ (U z)))
    {w : ℝ → Space} (h₀ : w 0 = 0) {u : Space} (hw : HasDerivAt w u 0) :
    action g (F ∘ w) = fderiv ℝ a 0 u + (U 0).1 * (fderiv ℝ U 0 u).2 := by
  let J : P →L[ℝ] Space := (ContinuousLinearMap.fst ℝ ℝ ℝ).smulRight u
  let e := ((1,0):P)
  have hj : J e = u := by change (1:ℝ) • u = u; simp
  have hp : action g (F ∘ w) = contactOneForm g (F ∘ J) 0 e := by
    have h₁ := pairing_comp hF h₀ hw.differentiableAt 1
    have h₂ := pairing_comp hF (map_zero J) J.differentiableAt e
    rw [hw.hasFDerivAt.fderiv,
      show (ContinuousLinearMap.toSpanSingleton ℝ u) 1 = u by
        change (1:ℝ) • u = u; simp] at h₁
    rw [J.fderiv, hj] at h₂
    exact h₁.trans h₂.symm
  rw [hp]
  have ht : Tendsto J (𝓝 0) (𝓝 0) := by simpa using J.continuous.tendsto 0
  have hd : Good d ((U ∘ J) 0) := by simpa using hD
  have ha' : ContDiffAt ℝ ∞ a (J 0) := by simpa using ha
  have hU' : ContDiffAt ℝ ∞ U (J 0) := by simpa using hU
  rw [contactOneForm_pullback g d.σ (F ∘ J) (U ∘ J) (a ∘ J) 0
    (ContMDiffAt.of_le hd.smooth (by norm_num))
    ((hU'.comp _ J.contDiff.contDiffAt).of_le (by norm_num))
    ((ha'.comp _ J.contDiff.contDiffAt).of_le (by norm_num))
    (ht.eventually he), hd.form,
    fderiv_comp _ (ha'.differentiableAt (by simp)) J.differentiableAt,
    fderiv_comp _ (hU'.differentiableAt (by simp)) J.differentiableAt]
  simp only [J.fderiv, Function.comp_apply, ContinuousLinearMap.comp_apply, hj, map_zero]

end Grassmannian.NoWidth
