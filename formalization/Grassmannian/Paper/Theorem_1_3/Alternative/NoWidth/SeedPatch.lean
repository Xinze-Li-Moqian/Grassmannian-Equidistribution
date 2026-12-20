module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.SeedRecenter
public import Grassmannian.Dynamics.Flow.ReturnConjugacy
public import Mathlib.Analysis.Complex.Basic

/-! The absence of a regular recurrent disk forces a constant germ on
every periodic-point-free patch, even for endpoint invariance only. -/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TopologicalSpace
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.NoWidth

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M

theorem constant_of_no_seed (g : SmoothMetric B M) (hn : ¬ Nonempty (Seed g))
    (p : g.Sphere) (V : Set g.Sphere) (hV : V ∈ 𝓝 p)
    (hK : ∀ z ∈ V, g.conjugateDirection z)
    (hfree : ∀ z ∈ V, ∀ t : ℝ, g.flow t z = z → t = 0)
    (f : g.Sphere → ℂ)
    (hf : ∀ e : FlowCoordinates g.flow p Plane,
      (∀ᶠ y in 𝓝 (0 : Plane), ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent ∞
        (fun w ↦ (e.slice w).val) y) →
      ∀ᶠ x in 𝓝 (0 : Plane), ContDiffAt ℝ ∞ (f ∘ e.slice) x)
    (hi : ∀ z ∈ V, ∀ t : ℝ, g.flow t z ∈ V → f (g.flow t z) = f z) :
    ∀ᶠ z in 𝓝 p, f z = f p := by
  obtain ⟨e, Fp, Fc, sl, pj, pe, cl, ce⟩ := Surfaces.Dynamics.exists_smooth_surface_flowBox g p
  have hreal (L : ℂ →L[ℝ] ℝ) : ∀ᶠ x in 𝓝 (0 : Plane), L (f (e.slice x)) = L (f (e.slice 0)) := by
    let u : Plane → ℝ := L ∘ (f ∘ e.slice)
    have hu : ∀ᶠ x in 𝓝 (0 : Plane), ContDiffAt ℝ ∞ u x :=
      (hf e sl).mono fun x hx ↦ L.contDiff.contDiffAt.comp x hx
    have hc : ∀ᶠ x in 𝓝 (0 : Plane), Recurs g.flow (e.slice x) → fderiv ℝ u x = 0 := by
      have hreg := seed_at_regular g p e Fp Fc sl pj pe cl ce V hV hK hfree u hu
        (fun x y hx hy t he ↦ congrArg L ((hi _ hx t (he.symm ▸ hy)).symm.trans (congrArg f he)))
      exact hreg.mono fun _ hx hr ↦ Classical.byContradiction fun hd ↦ hn (hx hr hd)
    exact constant_if_critical_recurrent e (dense_recurs g) hu hc
  have hs : ∀ᶠ x in 𝓝 (0 : Plane), f (e.slice x) = f p := by
    filter_upwards [hreal Complex.reCLM, hreal Complex.imCLM] with x hr hi'
    rw [e.slice_zero] at hr hi'
    exact Complex.ext hr hi'
  filter_upwards [hV, e.flow_slice, e.project_tendsto.eventually hs,
    (e.slice_tendsto.comp e.project_tendsto) hV] with z hz he hs' hv
  have h := hi (e.slice (e.project z)) hv (e.clock z) (by rw [he]; exact hz)
  rw [he] at h
  exact h.trans hs'

end Grassmannian.NoWidth
