module
public import Optimization.Assembly
public import Grassmannian.Paper.Theorem_1_3.Alternative.OpenReturns
public import Grassmannian.Paper.Theorem_1_2.Rescaling
import Grassmannian.Geometry.Riemannian.Conformal
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Rescale
import Mathlib.Analysis.Calculus.ImplicitFunction.ProdDomain
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Tactic.Linarith

/-!
# A fixed ray, conditional on the endpoint variation calculation

The local input asks for a three-dimensional residual equation with
invertible parameter differential. Neither openness of the set of rays
thus reached nor any density statement is assumed.
-/

@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module Bundle
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization
open Surfaces Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "G" => SmoothMetric B M
local notation "Tests" => C^∞⟮𝓘(ℝ,B), M; 𝓘(ℝ), ℝ⟯
local notation "E" => ℝ × ℝ × ℝ

def Returns (g : G) (z : g.Sphere) : Prop :=
  ∃ T : ℝ, 0 < T ∧ g.flow T z = z

/-- d is represented by the unit vector of the fixed reference r.
The time correction can be the third parameter, with κ ignoring it. -/
def EndpointChart (r g : G) (d : r.Sphere) : Prop :=
  ∃ (x : r.Sphere → E) (A : E × E → E) (κ : E → G),
    ContinuousAt x d ∧ A (x d,0) = 0 ∧ ContDiffAt ℝ 1 A (x d,0) ∧
    (fderiv ℝ A (x d,0) ∘L .inr ℝ E E).IsInvertible ∧
    ContinuousAt κ 0 ∧ κ 0 = g ∧
    ∀ᶠ p : r.Sphere × E in 𝓝 (d,0), κ p.2 ∈ Slice g ∧
      (A (x p.1,p.2) = 0 → Returns (κ p.2) (r.radial (κ p.2) p.1))

theorem vary_ray {r g : G} {d : r.Sphere} (h : EndpointChart r g d) :
    ∃ k : r.Sphere → G, Tendsto k (𝓝 d) (𝓝 g) ∧
      ∀ᶠ z in 𝓝 d, k z ∈ Slice g ∧ Returns (k z) (r.radial (k z) z) := by
  obtain ⟨x,A,κ,hx,hA,hd,hi,hκ,hκ₀,hp⟩ := h
  have hu := hd.hasStrictFDerivAt_fderiv one_ne_zero
  have sol : ∃ b : E → E, Tendsto b (𝓝 (x d)) (𝓝 0) ∧
      ∀ᶠ y in 𝓝 (x d), A (y,b y) = 0 :=
    ⟨_,hu.tendsto_implicitFunctionOfProdDomain hi,
      (hu.eventually_apply_implicitFunctionOfProdDomain hi).mono fun y hy ↦ hy.trans hA⟩
  obtain ⟨b,hb,he⟩ := sol
  have ht := hb.comp hx.tendsto
  have hk := hκ.tendsto.comp ht
  rw [hκ₀] at hk
  refine ⟨κ ∘ b ∘ x,hk,?_⟩
  filter_upwards [(tendsto_id.prodMk_nhds ht).eventually hp,hx.tendsto.eventually he]
    with z hz hez
  exact ⟨hz.1,hz.2 hez⟩

omit [CompactSpace M] [T2Space M] [FiniteDimensional ℝ B] in
theorem const_scale (g : G) {c : ℝ} (hc : 0 < c) :
    g.rescale (fun _ ↦ c) contMDiff_const (fun _ ↦ hc) ∈ Slice g := by
  let f : Tests := ⟨fun _ ↦ Real.log c / 2,contMDiff_const⟩
  refine ⟨f,?_⟩
  apply ContMDiffRiemannianMetric.ext
  intro x u v
  rw [g.conformal_inner,ContMDiffRiemannianMetric.rescale_inner]
  change Real.exp (2 * (Real.log c / 2)) * _ = c * _
  rw [mul_div_cancel₀ _ (by norm_num : (2:ℝ) ≠ 0),Real.exp_log hc]

/-- Rescale a known periodic ray without moving that ray. -/
theorem rescale_returns (g : G) (z : g.Sphere) (h : Returns g z)
    {c : ℝ} (hc : 0 < c) :
    let k : G := g.rescale (fun _ ↦ c) contMDiff_const (fun _ ↦ hc)
    Returns k (g.radial k z) := by
  let k : G := g.rescale (fun _ ↦ c) contMDiff_const (fun _ ↦ hc)
  let a := Real.sqrt c
  have ha : 0 < a := Real.sqrt_pos.mpr hc
  have he : k.inner z.val.proj z.val.snd z.val.snd = c := by
    rw [ContMDiffRiemannianMetric.rescale_inner,g.unit_inner,mul_one]
  obtain ⟨T,hT,hz⟩ := h
  refine ⟨a*T,mul_pos ha hT,(k.periodic_iff_return (g.radial k z) _).mp ?_⟩
  have hval : (g.radial k z).val = TotalSpace.mk' B z.val.proj (a⁻¹ • z.val.snd) := by
    change k.normalizeVector z.val = _
    simp only [SmoothMetric.normalizeVector,he,a]
  have ht (t : ℝ) : k.geodesic (g.radial k z).val t = g.geodesic z.val (a⁻¹ * t) := by
    rw [hval]
    exact (g.maximalGeodesic_rescale_const hc z.val.proj (a⁻¹ • z.val.snd) t).trans
      (g.geodesic_smul z.val _ t)
  intro t
  rw [ht,ht,mul_add,inv_mul_cancel_left₀ ha.ne']
  exact (g.periodic_iff_return z T).mpr hz _

end Grassmannian.Optimization

