module

public import Grassmannian.Dynamics.Contact.Band.UniformStep
public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.FamilyStep

/-! The scalar identity for the lifted first variation, at each initial phase. -/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TopologicalSpace
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.NoWidth

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
theorem action_congr (g : SmoothMetric B M) {φ ψ : ℝ → g.Sphere}
    (h : φ =ᶠ[𝓝 0] ψ) : action g φ = action g ψ := by
  have hv : (fun t ↦ (φ t).val.proj) =ᶠ[𝓝 0] (fun t ↦ (ψ t).val.proj) :=
    h.mono fun _ he ↦ congrArg (fun p : g.Sphere ↦ p.val.proj) he
  have hm := hv.mfderiv_eq (I := 𝓘(ℝ)) (I' := IB)
  let f := fun (p : g.Sphere) (u : B) ↦ g.inner p.val.proj p.val.snd u
  exact congrArg₂ f h.self_of_nhds (congrArg (fun A : ℝ →L[ℝ] B ↦ A 1) hm)

namespace Band

variable {g : SmoothMetric B M} (b : Band g)

def conformalStep (g : SmoothMetric B M) (f : Tests) (s : ℝ) :=
  g.radialFlow (g.conformal (s • f)) 1

theorem regular_conformal (f : Tests) : b.RegularStep (conformalStep g f) := by
  constructor
  · intro z
    rw [conformalStep, zero_smul, g.conformal_zero, g.radialFlow_apply,
        g.radial_self, g.radial_self]
  intro i hi x
  exact step_smooth g f (b.F ∘ shift x i) (b.chart i hi x).1

theorem contact_step (f : Tests) {i : ℝ} (hi : |i| < b.r) (x : Phase) :
    (b.A + i • b.C) (b.field (conformalStep g f) 0 (x,i)) =
      -(∫ t in (0 : ℝ)..1, f (g.base (b.F (x + wrap (t • b.v),i)))) := by
  let P := conformalStep g f
  have hp := b.regular_conformal f
  let w := fun s ↦ b.liftStep P s (x,i)
  have ht : Tendsto (fun s : ℝ ↦ (s,x,i)) (𝓝 0) (𝓝 (0,x,i)) :=
    tendsto_id.prodMk_nhds tendsto_const_nhds
  have he : b.F ∘ shift (x + wrap b.v) i ∘ w =ᶠ[𝓝 0] (fun s ↦ P s (b.F (x,i))) :=
    ht.eventually (b.local_step P hp hi x).2
  have hpair := b.pairing i hi (x+wrap b.v) w (b.zero_step P hp hi x) _
    (b.lift_derivative P hp hi x)
  have ha := (action_congr g he).trans (action_step g f (b.F (x,i)))
  simp only [b.move i hi] at ha
  exact hpair.symm.trans ha

end Band
end Grassmannian.NoWidth
