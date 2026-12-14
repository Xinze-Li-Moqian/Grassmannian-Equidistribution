-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/LiftSection.lean (last changed 7f9e95840, sha256 98992af816ee6f7f5db7b73c18f31a9897a749c0e99a9524ef0eb6f337bdcad0).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.DifferentiableSection
public import Mathlib.Topology.OpenPartialHomeomorph.Constructions

/-! # Lifting flow boxes under a local conjugacy

The forward map commutes with the flow for all times. Its local inverse
is only needed near the chosen lift of the marked point.
-/

@[expose] public noncomputable section

open Filter Set
open scoped Manifold Topology

namespace GrassmannianEquidistribution.FlowCoordinates

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {φ : Flow ℝ X} {ψ : Flow ℝ Y} {p : X}
    {B : Type*} [TopologicalSpace B] [Zero B]
    (e : OpenPartialHomeomorph X Y) (hp : p ∈ e.source)
    (hf : ∀ t z, e (φ t z) = ψ t (e z)) (d : FlowCoordinates ψ (e p) B)

def liftSection : FlowCoordinates φ p B where
  toOpenPartialHomeomorph := e.trans d.toOpenPartialHomeomorph
  mem := ⟨hp,d.mem⟩
  center := d.center
  time := by
    have hs : Tendsto (fun a : ℝ × B ↦ d.slice a.2) (𝓝 0) (𝓝 (e p)) :=
      d.slice_tendsto.comp (show Tendsto (Prod.snd : ℝ × B → B) (𝓝 0) (𝓝 0) from continuousAt_snd)
    have h₀ : Tendsto (fun a : ℝ × B ↦ e.symm (d.slice a.2)) (𝓝 0) (𝓝 p) := by
      have h := (e.symm.continuousAt (e.map_source hp)).tendsto.comp hs
      rwa [e.left_inv hp] at h
    have ht : Tendsto (fun a : ℝ × B ↦ φ a.1 (e.symm (d.slice a.2))) (𝓝 0) (𝓝 p) := by
      have hc : Continuous (fun z : ℝ × X ↦ φ z.1 z.2) := by fun_prop
      have h₁ : Tendsto (Prod.fst : ℝ × B → ℝ) (𝓝 0) (𝓝 0) := continuousAt_fst
      have h := (hc.tendsto (0,p)).comp (h₁.prodMk_nhds h₀)
      simpa [Function.comp_def] using h
    filter_upwards [d.time,ht (e.open_source.mem_nhds hp),
      hs (e.open_target.mem_nhds (e.map_source hp))] with a ha hu hv
    change e.symm (d.toOpenPartialHomeomorph.symm a) = φ a.1 (e.symm (d.slice a.2))
    change d.toOpenPartialHomeomorph.symm a = ψ a.1 (d.slice a.2) at ha
    change φ a.1 (e.symm (d.slice a.2)) ∈ e.source at hu
    rw [ha, ← e.left_inv hu, hf, e.right_inv hv]

theorem liftSection_slice (v : B) : (liftSection e hp hf d).slice v = e.symm (d.slice v) := rfl

/-- The return germs agree in the lifted coordinates at every common
period. The projected time may represent a multiple of a prime period. -/
theorem liftSection_return (T : ℝ) :
    (liftSection e hp hf d).poincare T =ᶠ[𝓝 0] d.poincare T := by
  filter_upwards [d.slice_tendsto (e.open_target.mem_nhds (e.map_source hp))] with v hv
  change d.project (e (φ T (e.symm (d.slice v)))) = d.project (ψ T (d.slice v))
  rw [hf,e.right_inv hv]

end GrassmannianEquidistribution.FlowCoordinates

