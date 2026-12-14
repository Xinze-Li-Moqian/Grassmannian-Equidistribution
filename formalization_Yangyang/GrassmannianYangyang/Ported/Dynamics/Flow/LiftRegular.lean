-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/LiftRegular.lean (last changed 7f9e95840, sha256 b7adcea7bb0fe443ad5dbb186e8e6946bae3b1400a196ad2ad0ace94874bf20d).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.LiftSection

/-! # Regularity of the lifted section in ambient coordinates -/

@[expose] public noncomputable section

open Filter Set
open scoped Manifold Topology

namespace GrassmannianEquidistribution.FlowCoordinates

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {φ : Flow ℝ X} {ψ : Flow ℝ Y} {p : X}
    {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
    (e : OpenPartialHomeomorph X Y) (hp : p ∈ e.source)
    (hf : ∀ t z, e (φ t z) = ψ t (e z)) (d : FlowCoordinates ψ (e p) B)

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup E'] [NormedSpace ℝ E']
    {H H' : Type*} [TopologicalSpace H] [TopologicalSpace H']
    {I : ModelWithCorners ℝ E H} {J : ModelWithCorners ℝ E' H'}
    {Z Z' : Type*} [TopologicalSpace Z] [TopologicalSpace Z']
    [ChartedSpace H Z] [ChartedSpace H' Z'] {j : X → Z} {k : Y → Z'}
    {P : Z → Z'} {Q : Z' → Z}

theorem Regular.lift
    (h : d.Regular J k) (hP : MDifferentiableAt I J P (j p))
    (hQ : MDifferentiableAt J I Q (k (e p))) (h₁ : ∀ x, P (j x) = k (e x))
    (h₂ : ∀ᶠ x in 𝓝 p, Q (P (j x)) = j x) :
    (liftSection e hp hf d).Regular I j := by
  constructor
  · have hq := hQ.comp_of_eq (0 : B) h.1 (by simp)
    apply hq.congr_of_eventuallyEq
    have ht := ((liftSection e hp hf d).continuousAt_slice.tendsto)
    rw [slice_zero] at ht
    filter_upwards [ht.eventually h₂,
      d.slice_tendsto (e.open_target.mem_nhds (e.map_source hp))] with y hy hy'
    change Q (P (j (e.symm (d.slice y)))) = j (e.symm (d.slice y)) at hy
    rw [h₁,e.right_inv hy'] at hy
    exact hy.symm
  · obtain ⟨F,hF,hh⟩ := h.2
    refine ⟨F ∘ P,hF.comp_of_eq _ hP (h₁ p),?_⟩
    filter_upwards [(e.continuousAt hp).tendsto.eventually hh] with x hx
    change d.project (e x) = F (P (j x))
    rw [h₁]
    exact hx

end GrassmannianEquidistribution.FlowCoordinates

