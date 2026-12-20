module

public import Optimization.Relative
public import Grassmannian.Geometry.Riemannian.Topology
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Basic
import TauCeti.Geometry.Manifold.VectorBundle.UnitSection
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Topology.Baire.CompleteMetrizable

@[expose] public noncomputable section
open Bundle TauCeti TauCeti.Manifold Filter Set Module TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "G" => SmoothMetric B M
local notation "IBs" => 𝓘(ℝ, B)
local notation "Tests" => C^∞⟮IBs, M; 𝓘(ℝ), ℝ⟯

omit [CompactSpace M] in
/-- A smooth conformal class is closed *inside the open cone of metrics*.
Pointwise proportionality passes to the limit. A local unit field computes
the multiplier and proves its smoothness without a global frame. -/
theorem closed_slice (g : G) : IsClosed (Slice g) := by
  apply closure_eq_iff_isClosed.mp
  apply Subset.antisymm _ subset_closure
  intro h hh
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IBs x) := ⟨g.toRiemannianMetric⟩
  let _ := IsContMDiffRiemannianBundle.of_le (IB := IBs) (F := B)
    (E := fun x : M ↦ TangentSpace IBs x) (n := ∞) (n' := ∞) le_rfl
  have hd : 0 < finrank ℝ B := by rw [Fact.out (p := finrank ℝ B = 2)]; decide
  choose u hu U ho hx hunit using
    TauCeti.VectorBundle.exists_contMDiff_section_norm_eq_one IBs B (fun x : M ↦ TangentSpace IBs x) hd
  have hu1 (x y : M) (hy : y ∈ U x) : g.inner y (u x y) (u x y) = 1 := by
    change inner ℝ (u x y) (u x y) = 1
    rw [real_inner_self_eq_norm_sq, hunit x y hy, one_pow]
  let b := fun x : M ↦ h.inner x (u x x) (u x x)
  have hb (x : M) : 0 < b x := by
    apply h.pos
    rw [← norm_ne_zero_iff,hunit x x (hx x)]
    exact one_ne_zero
  have he (x : M) (v w : TangentSpace IBs x) :
      h.inner x v w = b x * g.inner x v w := by
    have hc (v w : TangentSpace IBs x) : Continuous (fun k : G ↦ k.inner x v w) :=
      ContMDiffRiemannianMetric.continuous_inner_apply ⊤ x v w
    have hc' := isClosed_eq (hc v w) ((hc (u x x) (u x x)).mul (continuous_const
      (y := g.inner x v w)))
    refine closure_minimal ?_ hc' hh
    rintro _ ⟨f,rfl⟩
    change (g.conformal f).inner x v w = (g.conformal f).inner x (u x x) (u x x) * g.inner x v w
    rw [g.conformal_inner, g.conformal_inner, hu1 x x (hx x), mul_one]
  have hs : ContMDiff IBs 𝓘(ℝ) ∞ b := by
    intro x
    apply ((h.contMDiff_inner (hu x) (hu x)) x).congr_of_eventuallyEq
    filter_upwards [(ho x).mem_nhds (hx x)] with y hy
    rw [he,hu1 x y hy,mul_one]
  let f := fun x ↦ Real.log (b x) * (1 / 2 : ℝ)
  have hf : ContMDiff IBs 𝓘(ℝ) ∞ f := fun x ↦
    ((Real.contDiffAt_log.mpr (hb x).ne').comp_contMDiffAt (hs x)).mul contMDiffAt_const
  let u₀ : Tests := ⟨f,hf⟩
  refine ⟨u₀,?_⟩
  ext x v w
  rw [g.conformal_inner u₀ x v w, he]
  change Real.exp (2 * (Real.log (b x) * (1 / 2))) * _ = _
  rw [show 2 * (Real.log (b x) * (1 / 2)) = Real.log (b x) by ring, Real.exp_log (hb x)]

theorem complete_slice (g : G) : IsCompletelyMetrizableSpace (Slice g) :=
  let _ := smoothMetric_completelyMetrizable B M
  (closed_slice g).isCompletelyMetrizableSpace

theorem baire_slice (g : G) : BaireSpace (Slice g) :=
  let _ := complete_slice g
  inferInstance

end Grassmannian.Optimization

