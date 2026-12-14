-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Radial.lean (last changed 7f9e95840, sha256 7d9194023469b48ea1b4d7467b3e1c39570b7e0efa1a4a732372033c97522560).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Geometry.Geodesic
import TauCeti.Topology.VectorBundle.Smul

/-!
# Radial identification in `lem:closed-graph` and `lem:index-criterion`

The source and target are genuine unit sphere bundles. The auxiliary
normalization on the full tangent bundle is only used off the zero section.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)

open ContMDiffRiemannianMetric

theorem continuous_metric_pairing (k : ℕ∞) {P : Type*} [TopologicalSpace P]
    {x : P → M} {u w : ∀ p, TangentSpace IB (x p)} {g : P → SmoothMetric B M}
    (hu : Continuous (fun p ↦ TotalSpace.mk' B (x p) (u p)))
    (hw : Continuous (fun p ↦ TotalSpace.mk' B (x p) (w p))) :
    letI := chartCkTopology (I := IB) (M := M) k
    Continuous g → Continuous (fun p ↦ (g p).inner (x p) (u p) (w p)) := by
  let _ := chartCkTopology (I := IB) (M := M) k
  intro hg
  have hx : Continuous x := (FiberBundle.continuous_proj B (TangentSpace IB)).comp hu
  have h := (continuous_metricTensor_chartCk (I := IB) (M := M) k).comp (hg.prodMk hx)
  exact ((Bundle.Trivial.homeomorphProd M ℝ).continuous.comp
    (h.clm_bundle_apply₂ (F₃ := ℝ) (E₃ := Bundle.Trivial M ℝ) hu hw)).snd

variable (g h : SmoothMetric B M)

omit [FiniteDimensional ℝ B] in
theorem fiber_square_smul (x : M) (v : TangentSpace IB x) (a : ℝ) :
    g.inner x (a • v) (a • v) = a ^ 2 * g.inner x v v := by
  rw [map_smul, map_smul]
  change a * (a * g.inner x v v) = _
  rw [sq, mul_assoc]

def normalizeVector (z : TangentBundle IB M) : TangentBundle IB M :=
  ⟨z.proj, (Real.sqrt (g.inner z.proj z.snd z.snd))⁻¹ • z.snd⟩

omit [FiniteDimensional ℝ B] in
theorem normalizeVector_unit (z : TangentBundle IB M) (hz : z.snd ≠ 0) :
    g.inner z.proj (g.normalizeVector z).snd (g.normalizeVector z).snd = 1 := by
  have hp := g.pos _ _ hz
  dsimp only [normalizeVector]
  rw [fiber_square_smul, inv_pow, Real.sq_sqrt hp.le, inv_mul_cancel₀ hp.ne']

theorem continuousAt_normalizeVector (k : ℕ∞) (z : TangentBundle IB M) (hz : z.snd ≠ 0) :
    letI := chartCkTopology (I := IB) (M := M) k
    ContinuousAt (fun p : SmoothMetric B M × TangentBundle IB M ↦ p.1.normalizeVector p.2)
      (g,z) := by
  let _ := chartCkTopology (I := IB) (M := M) k
  have hc : Continuous (fun p : SmoothMetric B M × TangentBundle IB M ↦
      p.1.inner p.2.proj p.2.snd p.2.snd) :=
    continuous_metric_pairing k (P := SmoothMetric B M × TangentBundle IB M)
      (x := fun p ↦ p.2.proj) (u := fun p ↦ p.2.snd)
      (w := fun p ↦ p.2.snd) continuous_snd continuous_snd continuous_fst
  have he := hc.sqrt.continuousAt.inv₀
    (a := (g,z)) (Real.sqrt_pos.mpr (g.pos _ _ hz)).ne'
  exact (TauCeti.VectorBundle.continuous_smul ℝ B (TangentSpace IB : M → Type _)).continuousAt.comp
    (he.prodMk continuousAt_snd)

def radialMap (z : g.Sphere) : h.Sphere :=
  ⟨h.normalizeVector z.val, (h.unit_iff _).mpr (h.normalizeVector_unit _ (g.unit_ne_zero z))⟩

omit [FiniteDimensional ℝ B] in
theorem radialMap_inverse (z : g.Sphere) : h.radialMap g (g.radialMap h z) = z := by
  let a := (Real.sqrt (h.inner z.val.proj z.val.snd z.val.snd))⁻¹
  have ha : 0 < a := inv_pos.mpr (Real.sqrt_pos.mpr (h.pos _ _ (g.unit_ne_zero z)))
  apply Subtype.ext
  change TotalSpace.mk' B z.val.proj ((Real.sqrt (g.inner z.val.proj
    (a • z.val.snd) (a • z.val.snd)))⁻¹ • a • z.val.snd) = z.val
  rw [fiber_square_smul, g.unit_inner, mul_one, Real.sqrt_sq ha.le, inv_smul_smul₀ ha.ne']

theorem continuous_radialMap : Continuous (g.radialMap h) := by
  apply Continuous.subtype_mk
  apply continuous_iff_continuousAt.mpr
  intro z
  exact (h.continuousAt_normalizeVector ⊤ z.val (g.unit_ne_zero z)).comp'
    (x := z) (f := fun w : g.Sphere ↦ (h,w.val))
    (continuous_const.prodMk continuous_subtypeVal).continuousAt

def radial : g.Sphere ≃ₜ h.Sphere where
  toFun := g.radialMap h
  invFun := h.radialMap g
  left_inv := g.radialMap_inverse h
  right_inv := h.radialMap_inverse g
  continuous_toFun := g.continuous_radialMap h
  continuous_invFun := h.continuous_radialMap g

theorem radial_base (z : g.Sphere) : h.base (g.radial h z) = g.base z := rfl

theorem radial_reverse (z : g.Sphere) : g.radial h (g.reverse z) = h.reverse (g.radial h z) := by
  apply Subtype.ext
  apply TotalSpace.mk_inj.mpr
  change (Real.sqrt (h.inner z.val.proj (-z.val.snd) (-z.val.snd)))⁻¹ • (-z.val.snd) =
    -((Real.sqrt (h.inner z.val.proj z.val.snd z.val.snd))⁻¹ • z.val.snd)
  simp

theorem radial_self (z : g.Sphere) : g.radial g z = z := by
  apply Subtype.ext
  change g.normalizeVector z.val = z.val
  simp [normalizeVector, g.unit_inner]

end GrassmannianEquidistribution.SmoothMetric

