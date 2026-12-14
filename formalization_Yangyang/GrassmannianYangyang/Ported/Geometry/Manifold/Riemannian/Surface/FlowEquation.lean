-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/FlowEquation.lean (last changed 7f9e95840, sha256 0fff071c0078f07f423662c6e2d6e5cc94e52e8d82eebe80fe1e0bdc6a13ed35).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.ChartFields
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Horizontal

/-!
# The actual geodesic flow solves the angular ODE
-/

@[expose] public noncomputable section

open Bundle Real Set Filter TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface.AngularFrame
open Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "IE" => 𝓘(ℝ, E)
local notation "TM" => TangentBundle 𝓘(ℝ, B) M
local notation "SM" => UnitTangent 𝓘(ℝ, B) M

variable {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  {n : ℕ∞ω} (c : AngularFrame o n) (e : (B × ℝ) ≃L[ℝ] E)

variable [IsManifold 𝓘(ℝ, B) n M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) n B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

variable [T2Space M] [CompactSpace M]

local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

/-- Smooth dependence along a complete unit-speed trajectory wherever it
lies in the frame. -/
theorem smooth_orbit_of_le (hn : ∞ ≤ n) {z : SM} {t : ℝ} (ht : Φ t z ∈ c.source) :
    ContDiffAt ℝ ∞ (fun r ↦ c.chart e (Φ r z)) t := by
  have hp : ContMDiffAt 𝓘(ℝ) (𝓘(ℝ).prod (IB).tangent) ∞
      (fun r ↦ (r, z.val)) t := contMDiffAt_id.prodMk contMDiffAt_const
  have hs := (UnitTangent.smooth_sprayFlow (I := IB) (M := M) (t, z.val)).comp t hp
  exact (((c.analytic_read e ht).of_le hn).comp t hs).contDiffAt

/-- The angular velocity is determined by the connection, with the true
flow time as parameter. No ODE assumption on the chart curve is needed. -/
theorem hasDerivAt_orbit_of_le (hn : ∞ ≤ n) {z : SM} {t : ℝ} (ht : Φ t z ∈ c.source) :
    HasDerivAt (fun r ↦ c.chart e (Φ r z)) (c.X e (c.chart e (Φ t z))) t := by
  let J := {r | Φ r z ∈ c.source}
  have hJ : IsOpen J := c.open_source.preimage ((Φ).continuous continuous_id continuous_const)
  let η := fun r ↦ c.chart e (Φ r z)
  let f := (chartAt B c.center).symm
  let γ := f ∘ baseCoord e ∘ η
  let σ := maximalGeodesic IB M z.val.proj z.val.snd
  have hw : ∀ r ∈ J, η r ∈ c.target e := fun _ hr ↦ c.read_mem e hr
  have hd : ContDiffOn ℝ 2 η J := fun r hr ↦
    ((c.smooth_orbit_of_le e hn (z := z) (t := r) hr).of_le (by simp)).contDiffWithinAt
  have hlift (r : ℝ) (hr : r ∈ J) : c.decode e (η r) = curveVelocityLift IB σ r := by
    rw [curveVelocityLift_apply]
    exact (c.decode_read e hr).trans (UnitTangent.velocity_lift z r)
  have hγ : EqOn γ σ J := fun r hr ↦
    (congrArg TotalSpace.proj (hlift r hr)).trans (curveVelocityLift_proj σ r)
  have hσ : IsGeodesicCurveOn IB σ univ :=
    (isGeodesicCurveOnFrom_maximalGeodesic_univ_of_compactSpace _ _).isGeodesicCurveOn
  have hg : IsGeodesicCurveOn IB γ J :=
    (hσ.mono hJ.uniqueDiffOn (subset_univ J)).congr hγ
  refine (geodesicField_iff e (c.smooth_frame_of_le hn) c.isOpen c.ortho (f := f) hJ hd
    (fun r hr ↦ (hw r hr).2.1) (fun r hr ↦ (c.regular_base e (hw r hr)).of_le (by simp))
    (fun r hr ↦ c.invertible_base e (hw r hr))).mpr ⟨hg, ?_⟩ t ht
  intro r hr
  have he : γ =ᶠ[𝓝 r] σ := hJ.eventually_mem hr |>.mono fun _ hx ↦ hγ hx
  have h : curveVelocityLift IB γ r = c.decode e (η r) := by
    rw [hlift r hr, ← curveVelocityLiftWithin_univ, ← curveVelocityLiftWithin_univ]
    exact (he.filter_mono nhdsWithin_le_nhds).curveVelocityLiftWithin_eq he.eq_of_nhds
  rw [curveVelocityLift_apply] at h
  have hv : curveVelocity IB γ r = direction c.s (γ r) (angleCoord e (η r)) :=
    TotalSpace.mk_inj.mp h
  exact ⟨hv, (congrArg norm hv).trans (c.decode_unit e (hw r hr))⟩

section

variable (d : AngularFrame o) [IsManifold 𝓘(ℝ, B) ω M] [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

omit [IsManifold 𝓘(ℝ, B) n M] [IsContMDiffRiemannianBundle 𝓘(ℝ, B) n B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

theorem smooth_orbit {z : SM} {t : ℝ} (ht : Φ t z ∈ d.source) :
    ContDiffAt ℝ ∞ (fun r ↦ d.chart e (Φ r z)) t :=
  d.smooth_orbit_of_le e le_top ht

theorem hasDerivAt_orbit {z : SM} {t : ℝ} (ht : Φ t z ∈ d.source) :
    HasDerivAt (fun r ↦ d.chart e (Φ r z)) (d.X e (d.chart e (Φ t z))) t :=
  d.hasDerivAt_orbit_of_le e le_top ht

end

end GrassmannianEquidistribution.Surface.AngularFrame
