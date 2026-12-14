-- Ported from formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Differentiation.lean (last changed 7f9e95840c, sha256 eff1e61cda31d78eb1eeebee51158b40cdef862a9c59b69e1a7a0482eecfa47d).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Section02.Lemma_2_6.Generator
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.JointAction

/-!
# Smoothness and support of the derivative of a localized test

We differentiate with respect to true flow time at zero, with the
initial direction as a smooth parameter.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter Real MeasureTheory
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface
open UnitTangent Microlocal

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  {z : UnitTangent 𝓘(ℝ, B) M}
  {f g : UnitTangent 𝓘(ℝ, B) M → ℂ}

variable [CompactSpace M] [T2Space M]

theorem SmoothTest.flowDerivative (hf : SmoothTest o f) : SmoothTest o (Surface.flowDerivative f) := by
  intro z c hz
  let p := c.chart ι
  let F := fun w : ℰ ↦ fun t : ℝ ↦ f (Φ t (p.symm w))
  let G := fun q : ℝ × ℰ ↦ p (Φ q.1 (p.symm q.2))
  let a : ℝ × ℰ := (0,p z)
  have he : Φ a.1 (p.symm a.2) = z := by
    simp only [a, Flow.map_zero_apply, p.left_inv (show z ∈ p.source from hz)]
  have hd : ContDiffAt ℝ ∞ G a :=
    c.joint_flow ι c le_rfl (p.map_source hz) (he.symm ▸ hz)
  have hg : ContDiffAt ℝ ∞ (fun q : ℝ × ℰ ↦ F q.2 q.1) a := by
    have hs : ContDiffAt ℝ ∞ (f ∘ p.symm) (G a) := by
      unfold G
      rw [he]
      exact hf _ c hz
    apply (hs.comp a hd).congr_of_eventuallyEq
    have hc := (p.symm.continuousAt (p.map_source hz)).comp
      (x := a) (show ContinuousAt Prod.snd a from continuousAt_snd)
    have hφ : ContinuousAt (fun q : ℝ × ℰ ↦ Φ q.1 (p.symm q.2)) a :=
      (Φ).cont'.continuousAt.comp (continuousAt_fst.prodMk_nhds hc)
    filter_upwards [hφ.eventually (c.open_source.eventually_mem (show Φ a.1 (p.symm a.2) ∈ c.source by rwa [he]))] with q hq
    exact congrArg f (p.left_inv hq).symm
  have hF : ContDiffAt ℝ ∞ (Function.uncurry F) (p z, 0) := by
    have ht : ContDiffAt ℝ ∞ (fun q : ℰ × ℝ ↦ (q.2,q.1)) (p z,0) := by fun_prop
    have hh := hg.comp (p z, (0 : ℝ)) ht
    exact hh
  have hD := ContDiffAt.fderiv (f := F) (g := fun _ ↦ (0 : ℝ)) (x₀ := p z)
    (m := ∞) hF contDiffAt_const (by simp)
  exact hD.clm_apply (contDiffAt_const (c := (1 : ℝ)))

theorem flowDerivative_support (f : SM → ℂ) :
    tsupport (flowDerivative f) ⊆ tsupport f := by
  apply closure_minimal _ (isClosed_tsupport _)
  intro z h
  by_contra hn
  have he : (fun t ↦ f (Φ t z)) =ᶠ[𝓝 0] (fun _ ↦ 0) := by
    have hc : Continuous (fun t ↦ Φ t z) := (Φ).continuous continuous_id continuous_const
    have ht := notMem_tsupport_iff_eventuallyEq.mp hn
    rw [← (Φ).map_zero_apply z] at ht
    exact hc.continuousAt.eventually ht
  exact h (he.deriv_eq.trans (deriv_const _ _))

omit [CompactSpace M] [T2Space M] in
theorem smoothTest_mul_of_support {U : Set SM} (hs : ∀ y ∈ U, SmoothAtDirection o f y)
    (hg : SmoothTest o g) (hu : tsupport g ⊆ U) : SmoothTest o (fun y ↦ f y * g y) := by
  intro y
  by_cases hy : y ∈ tsupport g
  · intro c hc
    exact (hs y (hu hy) c hc).mul (hg y c hc)
  · apply (smoothTest_const (o := o) 0 y).congr
    filter_upwards [notMem_tsupport_iff_eventuallyEq.mp hy] with x hx
    simp [hx]

end GrassmannianEquidistribution.Surface
