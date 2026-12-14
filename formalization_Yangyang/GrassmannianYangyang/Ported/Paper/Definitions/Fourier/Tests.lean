-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Tests.lean (last changed 7f9e95840, sha256 d1382eeabc299c485c6d99f2dc0bfe4815e058db9d64fd9ec84c6fbf1143ee71).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.CircleAction
public import Mathlib.Analysis.Normed.Lp.ProdLp

/-!
# Angular tests in `sec:fourier`

All derivatives are real. The angular variable is in radians. In particular
a degree k character has eigenvalue ik, with no additional period factor.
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

variable (o) in
def SmoothAtDirection (f : SM → ℂ) (z : SM) : Prop :=
  ∀ c : AngularFrame o ∞, z ∈ c.source →
    ContDiffAt ℝ ∞ (f ∘ (c.chart ι).symm) (c.chart ι z)

variable (o) in
def SmoothTest (f : SM → ℂ) : Prop := ∀ z, SmoothAtDirection o f z

theorem SmoothAtDirection.of_chart {c : AngularFrame o ∞} (hz : z ∈ c.source)
    (h : ContDiffAt ℝ ∞ (f ∘ (c.chart ι).symm) (c.chart ι z)) : SmoothAtDirection o f z := by
  intro d hd
  have hm : d.chart ι z ∈ ((d.chart ι).symm.trans (c.chart ι)).source :=
    ⟨(d.chart ι).map_source hd, by
      change (d.chart ι).symm (d.chart ι z) ∈ c.source
      rwa [(d.chart ι).left_inv hd]⟩
  have hc := d.change_regular ι c hm
  rw [show c.chart ι z = (d.chart ι).symm.trans (c.chart ι) (d.chart ι z) from
    congrArg (c.chart ι) ((d.chart ι).left_inv hd).symm] at h
  apply (h.comp _ hc).congr_of_eventuallyEq
  filter_upwards [((d.chart ι).symm.trans (c.chart ι)).open_source.eventually_mem hm] with w hw
  exact congrArg f ((c.chart ι).left_inv hw.2).symm

theorem SmoothAtDirection.continuousAt (h : SmoothAtDirection o f z) : ContinuousAt f z := by
  obtain ⟨c,hz,_⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
  apply ((h c hz).continuousAt.comp ((c.chart ι).continuousAt hz)).congr_of_eventuallyEq
  filter_upwards [c.open_source.eventually_mem hz] with w hw
  exact congrArg f ((c.chart ι).left_inv hw).symm

theorem SmoothTest.continuous (h : SmoothTest o f) : Continuous f :=
  continuous_iff_continuousAt.mpr fun z ↦ (h z).continuousAt

theorem smoothTest_const (w : ℂ) : SmoothTest o (fun _ ↦ w) :=
  fun _ _ _ ↦ contDiffAt_const

theorem SmoothTest.add (h : SmoothTest o f) (k : SmoothTest o g) :
    SmoothTest o (fun x ↦ f x + g x) :=
  fun z c hz ↦ (h z c hz).add (k z c hz)

theorem SmoothTest.mul (h : SmoothTest o f) (k : SmoothTest o g) :
    SmoothTest o (fun x ↦ f x * g x) :=
  fun z c hz ↦ (h z c hz).mul (k z c hz)

theorem SmoothTest.conj (h : SmoothTest o f) :
    SmoothTest o (fun x ↦ star (f x)) :=
  fun z c hz ↦ Complex.conjCLE.contDiff.contDiffAt.comp _ (h z c hz)

theorem SmoothAtDirection.congr (h : SmoothAtDirection o f z) (he : g =ᶠ[𝓝 z] f) :
    SmoothAtDirection o g z := by
  intro c hz
  have hc := (c.chart ι).symm.continuousAt ((c.chart ι).map_source hz)
  rw [← (c.chart ι).left_inv hz] at he
  exact (h c hz).congr_of_eventuallyEq (hc.eventually he)

theorem SmoothTest.rotate (h : SmoothTest o f) (s : ℝ) :
    SmoothTest o (fun z ↦ f (Surface.rotate o s z)) := by
  intro z c hz
  let d := c.shift s
  let τ : ℰ → ℰ := fun w ↦ w + s • ι (0, 1)
  have ht : τ (c.chart ι z) ∈ d.target ι := c.shift_mem ι s (c.read_mem ι hz)
  have hv : ContDiffAt ℝ ∞ (f ∘ (d.chart ι).symm) (τ (c.chart ι z)) := by
    have hh := h _ d ((d.chart ι).map_target ht)
    rwa [(d.chart ι).right_inv ht] at hh
  apply (hv.comp _ (show ContDiffAt ℝ ∞ τ (c.chart ι z) by unfold τ; fun_prop)).congr_of_eventuallyEq
  filter_upwards [(c.open_target ι).eventually_mem (c.read_mem ι hz)] with w hw
  have h' := c.turn_in_branch ι (s := s) (r := s) ((c.chart ι).map_target hw)
    (by rw [(c.chart ι).right_inv hw]; exact c.shift_mem ι s hw)
  rw [(c.chart ι).right_inv hw] at h'
  exact congrArg f h'

end GrassmannianEquidistribution.Surface
