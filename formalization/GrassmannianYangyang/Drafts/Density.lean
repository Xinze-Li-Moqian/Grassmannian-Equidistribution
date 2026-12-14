import GrassmannianYangyang.Drafts.Support
import GrassmannianYangyang.Drafts.Cycles
import GrassmannianYangyang.Frozen.Geometry.LineProbability
import GrassmannianYangyang.Frozen.Geometry.LineProjection
import GrassmannianEquidistribution.Paper.Definitions.Dynamics.Twist
import GrassmannianEquidistribution.Paper.Definitions.Geometry.AnalyticMetric
import GrassmannianEquidistribution.Dynamics.Flow.Saddle
import Mathlib.Topology.Metrizable.CompletelyMetrizable
import GrassmannianYangyang.Frozen.Geometry.Admissible
import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
import GrassmannianYangyang.Frozen.Geometry.Liouville
import GrassmannianYangyang.Frozen.Geometry.AreaProbability
import GrassmannianYangyang.Frozen.Geometry.Radial
import GrassmannianYangyang.Frozen.Geometry.OrbitProbability
import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel

noncomputable section
open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option maxHeartbeats 1000000

open Bundle TauCeti ContMDiffRiemannianMetric
open scoped GrassmannianEquidistribution.OrientationLift
namespace GrassmannianYangyang.Drafts.Density
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
variable (g : SmoothMetric B M)
local notation "G" => SmoothMetric B M
local notation "IB" => 𝓘(ℝ,B)

def Negative (z : UnitSphere g) (b : ℝ → ℝ) :=
  ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ normalIndex g z b < 0
def Mark (a : MarkedOrbit g) (b : ℝ → ℝ) :=
  g.HyperbolicReturn a.point a.period ∧ Negative g a.point b ∧ g.HasTransverseHomoclinic a.point
def Chosen (b : ℝ → ℝ) :=
  (Orientable IB M ∧ ∃ a, Mark g a b) ∨
  (¬ Orientable IB M ∧ ∃ a, Mark (orientationCover g).2.2.1 a b)
def near (r : ℕ) := @nhds (SmoothMetric B M) (chartCkTopology r) g

/-- GE-S3-baire. Complete metrizability and simultaneous residual choices. -/
theorem smoothBaire
    (U : Set G) (hu : IsOpen U) (hn : U.Nonempty)
    (W : ℕ → Set G) (hw : ∀ n, W n ∈ residual G) :
    IsCompletelyMetrizableSpace G ∧ BaireSpace G ∧ (U ∩ ⋂ n, W n).Nonempty := by sorry

/-- GE-S3-Gdelta. Exact equality detected on one reference sphere. -/
theorem uniqueness
    (r : G) (d : ProbabilityMeasure (UnitSphere r) → ProbabilityMeasure (UnitSphere r) → ℝ)
    (hc : Continuous (Function.uncurry d)) (hz : ∀ a b, 0 ≤ d a b ∧ (d a b = 0 ↔ a = b)) :
    let bad := fun n : ℕ ↦ {h : G | ∃ μ ∈ admissible h,
      1/(n+1:ℝ) ≤ d (μ.map (radial h r)) ((liouville h).map (radial h r))}
    (∀ n, IsClosed (bad n)) ∧ (⋃ n, bad n) = {h : G | admissible h = {liouville h}}ᶜ ∧
      IsGδ {h : G | admissible h = {liouville h}} := by sorry

/-- GE-S3-project. Both cumulative laws use the same sequence. -/
theorem project
    (hu : admissible g = {liouville g}) (a : ℕ → MarkedOrbit g)
    (ha : ProjectedEquidistributed a (baseProjection g) (areaProbability g)) :
    Tendsto (Support.average g a) atTop (𝓝 (liouville g)) ∧
    ProjectedEquidistributed a (lineProjection g) (lineProbability g) := by sorry

/-- GE-S3-select. A prime witness with a fixed test stable in the chart C² topology. -/
theorem select
    (U : Set G) (hu : IsOpen U) (hn : ∃ h ∈ U, ¬ NoConjugatePoints h) :
    ∃ h ∈ U, ¬ NoConjugatePoints h ∧ h.GenericJets ∧ h.TransverseIntersections ∧
    ∃ (a : MarkedOrbit h) (b : ℝ → ℝ), a.period = (geodesicFlow h).minimalPeriod a.point ∧
      Negative h a.point b ∧ ∃ V ∈ 𝓝 a.point, ∀ᶠ k in near h 2, ∀ z ∈ V, Negative k (radial h k z) b := by sorry

/-- GE-S3-hyper. Hyperbolic approximation preserving the negative test. -/
theorem nearby
    (hj : g.GenericJets) (a : MarkedOrbit g) (b : ℝ → ℝ) (hn : Negative g a.point b)
    (U : Set (UnitSphere g)) (hu : U ∈ 𝓝 a.point) :
    ∃ c : MarkedOrbit g, c.point ∈ U ∧ g.HyperbolicReturn c.point c.period ∧ Negative g c.point b := by sorry

/-- GE-S3-mark. The tested witness on the designated oriented surface. -/
theorem mark
    (hk : g.KupkaSmale) (a : MarkedOrbit g) (hh : g.HyperbolicReturn a.point a.period)
    (b : ℝ → ℝ) (hn : Negative g a.point b) :
    (Orientable IB M ∧ Mark g a b) ∨ (¬ Orientable IB M ∧
      ∃ c : MarkedOrbit (orientationCover g).2.2.1,
        (orientationCover g).2.2.2.1 c.point = a.point ∧ Mark (orientationCover g).2.2.1 c b) := by sorry

def Persists {Y : Type*} [TopologicalSpace Y] [ChartedSpace B Y]
    [IsManifold IB ∞ Y] [CompactSpace Y] [T2Space Y]
    (L : G → SmoothMetric B Y) (b : ℝ → ℝ) :=
  ∀ a : MarkedOrbit (L g), Mark (L g) a b →
    ∀ V ∈ 𝓝 (a.point,a.period), ∀ᶠ k in near g 2, ∃ c : MarkedOrbit (L k),
      Mark (L k) c b ∧ (radial (L k) (L g) c.point,c.period) ∈ V

/-- GE-S3-C2. Retain a fixed compact test on the prescribed pullback. -/
theorem persistence
    (b : ℝ → ℝ) (hm : Chosen g b) : (∀ᶠ h in near g 2, Chosen h b) ∧
      (Orientable IB M → Persists g id b) ∧
      (¬ Orientable IB M → Persists g (fun k ↦ (orientationCover k).2.2.1) b) := by sorry

/-- GE-S3-open. Smooth openness downstairs. -/
theorem openMarked
    : IsOpen {h : G | ∃ b, Chosen h b} := by sorry

/-- GE-S3-model. Compatible real analytic structure in an embedded model. -/
theorem analyticModel
    : ∃ (N : Type v) (_ : TopologicalSpace N) (_ : ChartedSpace B N)
      (_ : IsManifold IB ω N) (_ : M ≃ₘ^∞⟮IB,IB⟯ N)
      (ι : N → EuclideanSpace ℝ (Fin 5)), Topology.IsEmbedding ι ∧
      ContMDiff IB 𝓘(ℝ,EuclideanSpace ℝ (Fin 5)) ω ι ∧ ∀ x, Function.Injective (mfderiv IB
        𝓘(ℝ,EuclideanSpace ℝ (Fin 5)) ι x) := by sorry

/-- GE-S3-approx. Analytic approximation on the fixed analytic model. -/
theorem approximation
    [IsManifold IB ω M] (r : ℕ) (hr : 2 ≤ r) (U : Set G) (hu : U ∈ near g r) :
    ∃ k ∈ U, k.IsAnalytic ∧ (orientationCover k).2.2.1.IsAnalytic := by sorry

/-- GE-S3-descend. Uniqueness from the designated analytic metric. -/
theorem descend
    [IsManifold IB ω M] (ha : g.IsAnalytic) (b : ℝ → ℝ) (hm : Chosen g b) :
    admissible g = {liouville g} := by sorry

open GrassmannianEquidistribution (FlowCoordinates DiagonalSaddle trappedStable)
abbrev Plane := ℝ × ℝ

/-- GE-S3-disk. All closing iterates represent the marked transverse flow. -/
theorem diskCycle
    (hj : g.GenericJets) (a : MarkedOrbit g) (hp : a.period = (geodesicFlow g).minimalPeriod a.point)
    (e : FlowCoordinates (geodesicFlow g) a.point Plane) (F : ℂ → ℂ) (τ : ℂ → ℝ)
    (hd : g.SymplecticDiskReturn a e F τ) :
    ∃ D ∈ 𝓝 (0 : ℂ), ∀ n x, Cycles.Closes F D n x →
      let z := e.slice (Complex.equivRealProdCLM x)
      let T := ∑ j ∈ Finset.range n, τ (F^[j] x)
      0 < T ∧ geodesicFlow g T z = z ∧ g.NondegenerateReturn z T ∧
      (∀ w : ℂ, g.HasMultiplier z T w ↔ Module.End.HasEigenvalue
        ((fderiv ℝ (F^[n]) x).toLinearMap.baseChange ℂ) w) ∧
      (2 < |Cycles.tr (F^[n]) x| → g.HyperbolicReturn z T) := by sorry

def C1Limit {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] (V : Set E) (a : ℕ → E → F) (b : E → F) :=
  ContDiffOn ℝ 1 b V ∧ (∀ n, ContDiffOn ℝ 1 (a n) V) ∧
    TendstoUniformlyOn a b atTop V ∧ TendstoUniformlyOn (fun n ↦ fderiv ℝ (a n)) (fderiv ℝ b) atTop V

/-- GE-S3-cross. Persistence in a section avoiding the continued orbit. -/
theorem crossing
    (a b : ℕ → ℝ → Plane) (f h : ℝ → Plane) (r : ℝ) (hr : 0 < r)
    (ha : C1Limit (Ioo (-r) r) a f) (hb : C1Limit (Ioo (-r) r) b h)
    (he : f 0 = h 0) (hd : (fderiv ℝ (fun p : Plane ↦ f p.1 - h p.2) 0).det ≠ 0)
    (U : Set Plane) (hu : U ∈ 𝓝 (f 0)) :
    ∀ᶠ n in atTop, ∃ x ∈ Ioo (-r) r, ∃ y ∈ Ioo (-r) r, a n x = b n y ∧ a n x ∈ U ∧
      (fderiv ℝ (fun p : Plane ↦ a n p.1 - b n p.2) (x,y)).det ≠ 0 := by sorry

/-- GE-S3-sequences. Planar hyperbolic saddle in the original eigenbasis.
Only the limiting derivative is diagonal. For unstable arcs use the inverse
germs with the axes exchanged and restrict both graphs to the smaller radius. -/
theorem stableGraphs
    (F : Plane → Plane) (Fseq : ℕ → Plane → Plane) (hF : F 0 = 0) (hG : ∀ n, Fseq n 0 = 0)
    (hd : DiagonalSaddle F) (U : Set Plane) (hu : U ∈ 𝓝 0) (hc : C1Limit U Fseq F) :
    ∃ R > (0:ℝ), ∃ r ∈ Ioo 0 R, ∃ (a : ℕ → ℝ → ℝ) (b : ℝ → ℝ),
      C1Limit (Ioo (-r) r) a b ∧
      (∀ p : Plane, ‖p‖ < r → (p ∈ trappedStable F R ↔ p.2 = b p.1)) ∧
      ∀ᶠ n in atTop, ∀ p : Plane, ‖p‖ < r → (p ∈ trappedStable (Fseq n) R ↔ p.2 = a n p.1) := by sorry

/-- GE-S3-family. A fixed radial disk and smoothly varying marked hits. -/
theorem family
    (a : MarkedOrbit g) (ha : g.HyperbolicReturn a.point a.period)
    (h : ℝ → G) (h0 : h 0 = g)
    (hs : ContMDiff ((𝓘(ℝ)).prod IB) ((IB).prod 𝓘(ℝ,B →L[ℝ] B →L[ℝ] ℝ)) ∞
      (fun q : ℝ × M ↦ TotalSpace.mk' (E := fun x : M ↦ TangentSpace IB x →L[ℝ] TangentSpace IB x →L[ℝ] ℝ) (B →L[ℝ] B →L[ℝ] ℝ) q.2 ((h q.1).inner q.2))) :
    ∃ (e : FlowCoordinates (geodesicFlow g) a.point Plane)
      (F : ℝ × Plane → Plane) (τ : ℝ × Plane → ℝ) (x : ℝ → Plane),
      g.ReturnChart a.period e ∧ x 0 = 0 ∧ τ (0,0) = a.period ∧ ContDiffAt ℝ ∞ x 0 ∧
      ContDiffAt ℝ ∞ F 0 ∧ ContDiffAt ℝ ∞ τ 0 ∧
      (∀ᶠ p in 𝓝 (0 : ℝ × Plane), radial g (h p.1) (e.slice (F p)) =
        geodesicFlow (h p.1) (τ p) (radial g (h p.1) (e.slice p.2))) ∧
      ∀ᶠ t in 𝓝 (0:ℝ), F (t,x t) = x t ∧ 0 < τ (t,x t) ∧
        (h t).HyperbolicReturn (radial g (h t) (e.slice (x t))) (τ (t,x t)) := by sorry
end GrassmannianYangyang.Drafts.Density
