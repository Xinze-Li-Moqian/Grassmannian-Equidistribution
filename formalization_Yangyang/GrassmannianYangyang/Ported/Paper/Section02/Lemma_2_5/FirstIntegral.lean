-- Ported from formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_5/FirstIntegral.lean (last changed 7f9e95840, sha256 c7ab4296b70a6e08cbab0f64009367f3a22d0dd80846fd891f4bb59bb9992317).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Jacobi.FirstIntegral
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.FlowEquation
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Vertical

/-!
# The first-integral case of `lem:jacobi-transport`

We only differentiate on the regular set of the first integral. The charts
and representatives may vary from one orbit point to the next.
-/

@[expose] public noncomputable section

open Bundle Set Filter TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface
open Microlocal VectorField

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

variable {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  {c : AngularFrame o ∞} {e : (B × ℝ) ≃L[ℝ] E}
  {z : UnitTangent 𝓘(ℝ, B) M} {h : UnitTangent 𝓘(ℝ, B) M → ℂ}

theorem vertical_eq_in_chart (hz : z ∈ c.source)
    (hd : DifferentiableAt ℝ (h ∘ (c.chart e).symm) (c.chart e z)) :
    HasDerivAt (fun r ↦ h (rotate o r z))
      (fderiv ℝ (h ∘ (c.chart e).symm) (c.chart e z) (e (0, 1))) 0 := by
  have h' := c.hasDerivAt_rotate e hz
  have eq := rotate_zero o z
  have hd' := hd.hasFDerivAt
  conv at hd' => rhs; rw [← eq]
  apply (hd'.comp_hasDerivAt 0 h').congr_of_eventuallyEq
  filter_upwards [c.eventually_rotate e hz] with r hr
  exact congrArg h ((c.chart e).left_inv hr.1).symm

variable [T2Space M] [CompactSpace M]

theorem geodesic_eq_in_chart (hz : z ∈ c.source)
    (hd : DifferentiableAt ℝ (h ∘ (c.chart e).symm) (c.chart e z)) :
    HasDerivAt (fun r ↦ h (Φ r z))
      (fderiv ℝ (h ∘ (c.chart e).symm) (c.chart e z) (c.X e (c.chart e z))) 0 := by
  have hz' : Φ 0 z ∈ c.source := by simpa using hz
  have h' := c.hasDerivAt_orbit_of_le e le_rfl (z := z) (t := 0) hz'
  rw [show Φ 0 z = z by simp] at h'
  have hd' := hd.hasFDerivAt
  conv at hd' => rhs; rw [← show Φ 0 z = z by simp]
  apply (hd'.comp_hasDerivAt 0 h').congr_of_eventuallyEq
  have hφ : Continuous (fun r ↦ Φ r z) := (Φ).continuous continuous_id continuous_const
  filter_upwards [hφ.continuousAt.eventually (c.open_source.eventually_mem hz')] with r hr
  exact congrArg h ((c.chart e).left_inv hr).symm

/-- Differentiation of a first integral along positive rotation produces a
single scalar Jacobi solution on the entire parameter line. -/
theorem jacobi_of_first_integral (e : (B × ℝ) ≃L[ℝ] E)
    (hreg : ∀ t : ℝ, ∃ c : AngularFrame o ∞, Φ t z ∈ c.source ∧
      ∀ᶠ w in 𝓝 (c.chart e (Φ t z)), ContDiffAt ℝ 2 (h ∘ (c.chart e).symm) w ∧
        fderiv ℝ (h ∘ (c.chart e).symm) w (c.X e w) = 0) :
    let j := fun t ↦ -(deriv (fun r ↦ h (rotate o r (Φ t z))) 0).im
    ContDiff ℝ 2 j ∧ ∀ t, deriv (deriv j) t =
      -gaussianCurvature IB (Φ t z).val.proj * j t := by
  have hφ : Continuous (fun t ↦ Φ t z) := (Φ).continuous continuous_id continuous_const
  have hγ : Continuous fun t ↦ (Φ t z).val.proj :=
    (FiberBundle.continuous_proj B (fun x : M ↦ TangentSpace IB x)).comp
      (continuous_subtypeVal.comp hφ)
  apply contDiff_jacobi_of_pointwise (continuous_gauss_along (I := IB) hγ)
  intro t
  obtain ⟨d,ht,hf⟩ := hreg t
  let u := (chartAt B d.center).symm
  apply jacobi_first_integral_local (e := e) (z := fun s ↦ d.chart e (Φ s z))
    (f := h ∘ (d.chart e).symm)
    (a := mpullback IB IB u (d.s 0)) (b := mpullback IB IB u (d.s 1))
    (p := spin d.s 0 ∘ u) (q := spin d.s 1 ∘ u)
  have hc := (d.smooth_orbit_of_le e le_rfl (z := z) (t := t) ht).continuousAt
  filter_upwards [hφ.continuousAt.eventually (d.open_source.eventually_mem ht),
      hc.eventually (eventually_eventually_nhds.mpr hf)] with s hs hd
  have h₂ := hd.self_of_nhds.1
  refine ⟨?_, d.hasDerivAt_orbit_of_le e le_rfl hs, h₂,
    hd.mono (fun _ hw ↦ hw.2), ?_⟩
  · have hfr := d.frame_equations_of_le e le_rfl (d.read_mem e hs)
    rw [d.decode_read e hs] at hfr
    exact hfr
  · rw [(vertical_eq_in_chart hs (h₂.differentiableAt (by norm_num))).deriv]

end GrassmannianEquidistribution.Surface
