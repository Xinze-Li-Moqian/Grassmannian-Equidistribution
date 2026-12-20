module
public import Optimization.SymRate
public import Optimization.ArcRate
public import Grassmannian.Geometry.UnitTangentBundle.TangentFrames
import all Grassmannian.Paper.Theorem_1_4.Proposition_5_3.UniqueCrossing
import all Grassmannian.Paper.Theorem_1_4.Proposition_5_3.ShortIdentity
import Mathlib.MeasureTheory.Measure.FiniteMeasureProd
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Analysis.Fourier.AddCircle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric ENNReal
namespace Grassmannian.Optimization.Windows
open Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  (g : SmoothMetric B M)
local notation "S" => g.Sphere
local notation "P" => ProbabilityMeasure S

def Short (s : ℝ) : Prop :=
  0 < s ∧ ∃ r : ℝ, r > 3 * s ∧
    ∀ z w : S, g.base z = g.base w → ∀ a ∈ Ioo 0 r, ∀ b ∈ Ioo 0 r,
      g.base (g.flow a z) = g.base (g.flow b w) → z = w ∧ a = b

omit [Fact (finrank ℝ B = 2)] in
theorem short_exists [SecondCountableTopology M] [ConnectedSpace M] :
    ∃ s, Short g s := by
  obtain ⟨r,hr,hn⟩ := Surfaces.Angular.exists_injRadius_pos g
  exact ⟨r/4,Surfaces.Angular.exists_short_from_normal g r hr hn⟩

/-- Actual transverse intersections are ordered pairs of parameter times
modulo the specified period. Repetitions are included with multiplicity. -/
def transverse (z w : S) := g.base z = g.base w ∧ z ≠ w ∧ z ≠ g.reverse w

variable (γ : g.flow.PeriodicTrajectory) {s : ℝ}
local notation "C₁" => AddCircle γ.period

def contacts : Set (C₁ × C₁) :=
  {q | transverse g (γ.circleMap q.1) (γ.circleMap q.2)}

omit [Fact (finrank ℝ B = 2)] in
private theorem short_period (h : Short g s) : s < γ.period := by
  obtain ⟨hs,r,hr,hi⟩ := h
  by_contra! hle
  have ht : g.flow γ.period γ.point = g.flow 0 γ.point := by
    simpa using γ.periodic 0
  have he := (isEmbedding_short_segment g hs hr hi γ.point).injective
    (a₁ := ⟨γ.period,γ.period_pos.le,hle⟩) (a₂ := ⟨0,le_rfl,hs.le⟩) (congrArg g.base ht)
  exact γ.period_pos.ne' (congrArg Subtype.val he)

omit [Fact (finrank ℝ B = 2)] in
private theorem separate (h : Short g s) : (contacts g γ).PairwiseDisjoint (rectangle s) := by
  obtain ⟨hs,r,hr,hi⟩ := h
  rintro ⟨x,y⟩ hx ⟨v,w⟩ hv hne
  apply Set.disjoint_left.mpr
  rintro ⟨u,t⟩ ⟨⟨a,ha,ea⟩,⟨b,hb,eb⟩⟩ ⟨⟨c,hc,ec⟩,⟨d,hd,ed⟩⟩
  change u + (a : C₁) = x at ea
  change t + (b : C₁) = y at eb
  change u + (c : C₁) = v at ec
  change t + (d : C₁) = w at ed
  change transverse g (γ.circleMap x) (γ.circleMap y) at hx
  change transverse g (γ.circleMap v) (γ.circleMap w) at hv
  rw [←ea,←eb,γ.circleMap_add_coe,γ.circleMap_add_coe] at hx
  rw [←ec,←ed,γ.circleMap_add_coe,γ.circleMap_add_coe] at hv
  have he := hits_subsingleton g hr hi
    (isEmbedding_short_segment g hs hr hi (γ.circleMap u)).injective
    (isEmbedding_short_segment g hs hr hi (γ.circleMap t)).injective
  have H : (a,b) = (c,d) := @he (a,b)
    ⟨⟨ha,hb⟩,hx.1,(pos_sineVal_iff hx.1).mpr hx.2⟩ (c,d)
    ⟨⟨hc,hd⟩,hv.1,(pos_sineVal_iff hv.1).mpr hv.2⟩
  cases H
  exact hne (Prod.ext (ea.symm.trans ec) (eb.symm.trans ed))

omit [Fact (finrank ℝ B = 2)] in
private theorem ordered_union (s : ℝ) :
    (Prod.map γ.circleMap γ.circleMap) ⁻¹' cross g s = ⋃ q ∈ contacts g γ, rectangle s q := by
  ext ⟨u,v⟩
  rw [mem_iUnion₂]
  constructor
  · rintro ⟨a,ha,b,hb,he⟩
    refine ⟨(u + (a : C₁), v + (b : C₁)),?_,⟨a,ha,rfl⟩,⟨b,hb,rfl⟩⟩
    change transverse g (γ.circleMap (u + (a : C₁))) (γ.circleMap (v + (b : C₁)))
    rw [γ.circleMap_add_coe,γ.circleMap_add_coe]
    exact he
  · rintro ⟨⟨a,b⟩,he,⟨x,hx,ex⟩,⟨y,hy,ey⟩⟩
    change u + (x : C₁) = a at ex
    change v + (y : C₁) = b at ey
    change transverse g (γ.circleMap a) (γ.circleMap b) at he
    rw [←ex,←ey,γ.circleMap_add_coe,γ.circleMap_add_coe] at he
    exact ⟨x,hx,y,hy,he⟩

variable [SecondCountableTopology M]

theorem count_rate (h : Short g s) :
    (contacts g γ).Finite ∧
    ((contacts g γ).ncard : ℝ)/γ.period^2 = rate g s (symmetrizedOrbit g.reverse γ) := by
  let _ := g.sphereSecondCountable
  obtain ⟨hf,hm⟩ := mass_rectangles h.1 (short_period g γ h).le (contacts g γ) (separate g γ h)
  refine ⟨hf,?_⟩
  rw [sym_rate]
  let ν := @AddCircle.haarAddCircle γ.period _
  let m := ν.map γ.circleMap
  change _ = ((m.prod m) (cross g s)).toReal / s^2
  have H := γ.continuous_circleMap.measurable
  dsimp only [m]
  rw [Measure.map_prod_map ν ν H H,Measure.map_apply (H.prodMap H) (open_cross g s).measurableSet,
    ordered_union, hm]
  field_simp [h.1.ne',γ.period_pos.ne']

variable [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

/-- The ordered count, with the Liouville constant kept as a separate input. -/
theorem actual_iff {Z : Type*} [MeasurableSpace Z] (h : Short g s)
    (H : SingleModes g s Z)
    (hc : rate g s g.liouville = 2 / (Real.pi * (g.area.mass : ℝ)))
    (u : ℕ → g.flow.PeriodicTrajectory)
    (hp : Tendsto (fun n ↦ (orbitProbability (u n)).map g.base) atTop (𝓝 g.areaProbability)) :
    Tendsto (fun n ↦ ((contacts g (u n)).ncard : ℝ)/(u n).period^2) atTop
        (𝓝 (2 / (Real.pi * (g.area.mass : ℝ)))) ↔
      Tendsto (fun n ↦ symmetrizedOrbit g.reverse (u n)) atTop (𝓝 g.liouville) :=
  self_intersections_iff g H u hp _ (fun n ↦ (count_rate g (u n) h).2) hc

end Grassmannian.Optimization.Windows

