module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.TangentLines
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianEquidistribution.MeasureTheory.Measure.WeightedProbability

/-!
# Equidistribution of both orientations (`GE-S1-even`)

Proves `GrassmannianYangyang.Provider.evenTests`: descending the even part of any continuous
test on `UnitSphere g` along `lineProjection g`, identifying its integral against
`lineProbability g` with the `liouville g` integral, and deducing weak convergence of the
cumulative period-weighted symmetrized orbital probabilities from `ProjectedEquidistributed`.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle Real TauCeti.Manifold
variable (g : SmoothMetric B M) (a : ℕ → MarkedOrbit g)
local notation "IB" => 𝓘(ℝ,B)
open GrassmannianEquidistribution (UnitTangent)
local notation "S" => UnitSphere g
local notation "Y" => TangentLines g
local notation "Λ" => (lineProbability g : Measure (TangentLines g))
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)

/-- Descend the even part `(f z + f (reversal g z)) / 2` of a continuous test `f` on `UnitSphere g`
to a continuous function on `TangentLines g` and identify its `lineProbability g` integral with the
`liouville g` integral of `f`. -/
private lemma descend_even_test (f : C(S, ℝ)) :
    ∃ F : C(Y, ℝ), (∀ z : S, F (lineProjection g z) = (f z + f (reversal g z)) / 2) ∧
      (∫ y, F y ∂Λ) = ∫ z, f z ∂(liouville g : Measure S) := by
  let _ : CompactSpace S := g.sphere_compact
  let fEven : C(S, ℝ) :=
    ⟨fun z ↦ (f z + f (reversal g z)) / 2,
      (f.continuous.add (f.continuous.comp (reversal g).continuous)).div_const 2⟩
  have hfiber : ∀ u v : S, lineProjection g u = lineProjection g v → fEven u = fEven v := by
    intro u v huv
    rcases (g.line_eq_iff u v).mp huv with rfl | rfl
    · rfl
    · change (f u + f (g.reverse u)) / 2 = (f (g.reverse u) + f (g.reverse (g.reverse u))) / 2
      rw [g.reverse_involutive u, add_comm]
  have hsurj : Function.Surjective (lineProjection g) := g.line_surjective
  have hquot : Topology.IsQuotientMap (lineProjection g) :=
    (lineProjection g).continuous.isClosedMap.isQuotientMap (lineProjection g).continuous hsurj
  let Ffun : Y → ℝ := fun y ↦ fEven (Classical.choose (hsurj y))
  have hFeq : ∀ z : S, Ffun (lineProjection g z) = (f z + f (reversal g z)) / 2 := fun z ↦
    hfiber (Classical.choose (hsurj (lineProjection g z))) z
      (Classical.choose_spec (hsurj (lineProjection g z)))
  have hFcont : Continuous Ffun :=
    hquot.continuous_iff.mpr (by
      have hcomp : Ffun ∘ lineProjection g = fEven := funext hFeq
      rw [hcomp]
      exact fEven.continuous)
  let F : C(Y, ℝ) := ⟨Ffun, hFcont⟩
  refine ⟨F, hFeq, ?_⟩
  have hf_int : Integrable (fun z : S ↦ f z) (liouville g : Measure S) :=
    f.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hfr_int : Integrable (fun z : S ↦ f (reversal g z)) (liouville g : Measure S) :=
    (f.continuous.comp (reversal g).continuous).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  have hrev_int :
      (∫ z : S, f (reversal g z) ∂(liouville g : Measure S)) =
        ∫ z : S, f z ∂(liouville g : Measure S) := by
    have hmap := GrassmannianEquidistribution.integral_map_probability (liouville g) (reversal g) f
    rw [← hmap]
    exact congrArg (fun ν : ProbabilityMeasure S ↦ ∫ z : S, f z ∂(ν : Measure S))
      g.liouville_reverse
  have hline_int :=
    GrassmannianEquidistribution.integral_map_probability (liouville g) (lineProjection g) F
  change (∫ y : Y, F y ∂((liouville g).map (lineProjection g) : Measure Y)) = _
  rw [hline_int]
  simp_rw [show ∀ z : S, F (lineProjection g z) = (f z + f (reversal g z)) / 2 from hFeq]
  rw [integral_div, integral_add hf_int hfr_int, hrev_int]
  ring

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Period times the `symmetrizedOrbit` integral of `f` equals the arclength integral of the
descended test `F` along the line projection. -/
private lemma period_mul_integral_symmetrizedOrbit_eq (γ : MarkedOrbit g)
    (f : C(S, ℝ)) (F : C(Y, ℝ))
    (hFeq : ∀ z : S, F (lineProjection g z) = (f z + f (reversal g z)) / 2) :
    γ.period * (∫ z : S, f z ∂(symmetrizedOrbit (reversal g) γ : Measure S)) =
      ∫ t in (0 : ℝ)..γ.period, F (lineProjection g (geodesicFlow g t γ.point)) := by
  let _ : CompactSpace S := g.sphere_compact
  let μ := GrassmannianEquidistribution.orbitProbability γ
  have hf_int : Integrable (fun z : S ↦ f z) (μ : Measure S) :=
    f.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hfr_int : Integrable (fun z : S ↦ f (reversal g z)) (μ : Measure S) :=
    (f.continuous.comp (reversal g).continuous).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  have hsymm :
      (∫ z : S, f z ∂(symmetrizedOrbit (reversal g) γ : Measure S)) =
        ∫ y : Y, F y ∂((symmetrizedOrbit (reversal g) γ).map (lineProjection g) : Measure Y) := by
    rw [symmetrizedOrbit, GrassmannianEquidistribution.symmetrizedOrbit,
      GrassmannianEquidistribution.integral_midpointProbability,
      GrassmannianEquidistribution.integral_map_probability]
    rw [← GrassmannianEquidistribution.symmetrizedOrbit,
      GrassmannianEquidistribution.symmetrizedOrbit_map (reversal g) γ (lineProjection g)
        g.line_reverse,
      GrassmannianEquidistribution.integral_map_probability]
    simp_rw [show ∀ z : S, F (lineProjection g z) = (f z + f (reversal g z)) / 2 from hFeq]
    rw [integral_div, integral_add hf_int hfr_int]
  rw [hsymm]
  exact GrassmannianEquidistribution.period_mul_integral_projection (reversal g) γ
    (lineProjection g) g.line_reverse F

/-- GE-S1-even. Symmetrized averages and descent of even tests. -/
theorem evenTests
    (h : ProjectedEquidistributed a (lineProjection g) (lineProbability g)) :
    Tendsto (fun n : ℕ ↦
      GrassmannianEquidistribution.weightedProbability (Finset.range (n+1)) (fun i ↦ (a i).period)
        (fun i _ ↦ (a i).period_pos.le)
        (Finset.sum_pos (fun i _ ↦ (a i).period_pos)
          (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero n)))
        (fun i ↦ symmetrizedOrbit (reversal g) (a i))) atTop (𝓝 (liouville g)) ∧
    ∀ f : C(S,ℝ), ∃ F : C(Y,ℝ), (∀ z : S, F (lineProjection g z) = (f z + f (reversal g z))/2) ∧
      (∫ y, F y ∂Λ) = ∫ z, f z ∂(liouville g : Measure S) := by
  let _ : CompactSpace S := g.sphere_compact
  refine ⟨?_, descend_even_test g⟩
  rw [ProbabilityMeasure.tendsto_iff_forall_integral_tendsto]
  intro fb
  let f : C(S, ℝ) := fb.toContinuousMap
  obtain ⟨F, hFeq, hFint⟩ := descend_even_test g f
  have hlim := h F
  rw [hFint] at hlim
  refine hlim.congr fun n ↦ ?_
  have hw := GrassmannianEquidistribution.integral_weightedProbability
    (Finset.range (n + 1)) (fun i ↦ (a i).period)
    (fun i _ ↦ (a i).period_pos.le)
    (Finset.sum_pos (fun i _ ↦ (a i).period_pos)
      (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero n)))
    (fun i ↦ symmetrizedOrbit (reversal g) (a i)) f
  change _ = ∫ z : S, f z ∂(_ : Measure S)
  rw [hw]
  congr 1
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  exact (period_mul_integral_symmetrizedOrbit_eq g (a i) f F hFeq).symm

end GrassmannianYangyang.Provider
