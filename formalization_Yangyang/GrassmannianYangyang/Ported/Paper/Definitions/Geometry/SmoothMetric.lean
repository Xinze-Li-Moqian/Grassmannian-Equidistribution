-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean (last changed 7f9e95840, sha256 682943044fe421acd71b7d92092cafe8b34bf3b6a5334e27181389ce0f7d3cd5).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.UnitTangent.Lines
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Jacobi.ConjugatePoints
public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Topology
public import TauCeti.Topology.FiberBundle.Countable
public import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric

/-!
# Smooth metrics, unit vectors and lines in `eq:regions` and `eq:grassmannian`

All bundles are over the original manifold. The scoped metric topology
is Tau Ceti's compact-open topology on chart derivatives of every order.
The model vector space B is used as the model of the projective fibre.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "I" => 𝓘(ℝ, B)

variable (B M) in
abbrev SmoothMetric := ContMDiffRiemannianMetric I ∞ B (fun x : M ↦ TangentSpace I x)

namespace SmoothMetric

variable (g : SmoothMetric B M)

/-- Unit vectors for this metric, as a subspace of the fixed tangent bundle. -/
abbrev Sphere :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  UnitTangent I M

def base : C(g.Sphere, M) :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  UnitTangent.footpoint I M

def reverse : C(g.Sphere, g.Sphere) :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  UnitTangent.reversal I M

theorem reverse_involutive : Function.Involutive g.reverse :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  UnitTangent.reversal_involutive

theorem base_reverse (z : g.Sphere) : g.base (g.reverse z) = g.base z := rfl

theorem continuous_metric :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
    IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace I x) :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle (IB := I) (n := ∞)

variable [FiniteDimensional ℝ B]

/-- Actual tangent lines. The parameter g fixes the projective frame model. -/
abbrev Grassmannian :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  letI := g.continuous_metric
  letI : Fact (finrank ℝ B = finrank ℝ B) := ⟨rfl⟩
  UnitTangent.Lines I M B

def line : C(g.Sphere, g.Grassmannian) :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  letI := g.continuous_metric
  letI : Fact (finrank ℝ B = finrank ℝ B) := ⟨rfl⟩
  UnitTangent.line I M B

theorem line_surjective : Function.Surjective g.line :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  letI := g.continuous_metric
  letI : Fact (finrank ℝ B = finrank ℝ B) := ⟨rfl⟩
  UnitTangent.line_surjective

theorem line_eq_iff (u v : g.Sphere) :
    g.line u = g.line v ↔ v = u ∨ v = g.reverse u :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  letI := g.continuous_metric
  letI : Fact (finrank ℝ B = finrank ℝ B) := ⟨rfl⟩
  UnitTangent.line_eq_iff B u v

theorem line_reverse (z : g.Sphere) : g.line (g.reverse z) = g.line z :=
  ((g.line_eq_iff _ _).mpr (Or.inr rfl)).symm

theorem sphere_compact [CompactSpace M] : CompactSpace g.Sphere :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  letI := IsContMDiffRiemannianBundle.of_le (IB := I) (F := B)
    (E := fun x : M ↦ TangentSpace I x) (n := ∞) (n' := 1) (by simp)
  UnitTangent.compactSpace I M

theorem lines_compact [CompactSpace M] : CompactSpace g.Grassmannian :=
  let _ := g.sphere_compact
  g.line_surjective.compactSpace g.line.continuous

variable [T2Space M] [CompactSpace M]

def flow : Flow ℝ g.Sphere :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  UnitTangent.flow I M

theorem flow_reverse (t : ℝ) (z : g.Sphere) :
    g.flow t (g.reverse z) = g.reverse (g.flow (-t) z) :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  UnitTangent.flow_reversal t z

theorem exists_flow_ne (z : g.Sphere) : ∃ t, g.flow t z ≠ z :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  UnitTangent.exists_flow_ne z

/-- Conjugate times on the full parameter line, without an orientation choice. -/
def noConjugatePoints : Prop :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  ∀ z : g.Sphere, ¬ HasConjugatePoints I (fun t ↦ g.base (g.flow t z))

end SmoothMetric
end GrassmannianEquidistribution
