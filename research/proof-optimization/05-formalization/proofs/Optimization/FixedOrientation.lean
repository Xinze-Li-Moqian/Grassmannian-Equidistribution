module
public import Optimization.Oriented
public import Grassmannian.Geometry.Liouville.Area
public import Optimization.Joint
public import Grassmannian.Paper.Theorem_1_4.Distinct
public import Grassmannian.Geometry.UnitTangentBundle.Surface
import Grassmannian.Paper.Theorem_1_4.Lemma_6_1.Proof
import Mathlib.MeasureTheory.Measure.Portmanteau
import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric
import Mathlib.Geometry.Manifold.SmoothApprox
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Oriented orbital probabilities on an actual surface
Conditional assembly on the actual unit bundle. The two current maps, the
counting approximation, periodic-fiber uniqueness, the geometric length
comparisons and each short-arc identity are inputs. No assumption asserts
approximation of the Liouville measure by periodic laws.
-/

@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization
open Comparison

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  (g : SmoothMetric B M) {I : Type*}

local notation "P" => ProbabilityMeasure g.Sphere
local notation "Tests" => C(M,ℝ)

/-- The same positive-area argument as in Distinct.lean works for oriented
laws because projection to M commutes with reversal. -/
theorem oriented_distinct_subsequence (γ : ℕ → g.flow.PeriodicTrajectory)
    (h : Tendsto (fun n ↦ orbitProbability (γ n)) atTop (𝓝 g.liouville)) :
    ∃ δ : ℕ → g.flow.PeriodicTrajectory,
      Function.Injective (fun n ↦ g.base '' g.flow.orbit (δ n).point) ∧
        Tendsto (fun n ↦ orbitProbability (δ n)) atTop (𝓝 g.liouville) := by
  let A := fun n ↦ g.base '' g.flow.orbit (γ n).point
  have ht := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ h g.base.continuous
  rw [g.liouville_base] at ht
  have he (i : ℕ) : ∀ᶠ n in atTop, A n ≠ A i := by
    have hcl : IsClosed (A i) := by
      unfold A
      rw [← (γ i).range_circleMap]
      exact ((isCompact_range (γ i).continuous_circleMap).image g.base.continuous).isClosed
    have hne : (A i)ᶜ.Nonempty := Set.nonempty_compl.mpr (g.trace_ne_univ (γ i))
    have := g.areaProbability_open_pos
    have hp := hcl.isOpen_compl.measure_pos (g.areaProbability : Measure M) hne
    have hl := ProbabilityMeasure.le_liminf_measure_open_of_tendsto ht hcl.isOpen_compl
    filter_upwards [eventually_lt_of_lt_liminf (hp.trans_le hl)] with n hn hni
    have hdis : Disjoint (A i)ᶜ (A n) := by rw [hni]; exact disjoint_compl_left
    have hz := g.base_orbit_zero (γ n) hcl.isOpen_compl.measurableSet hdis
    rw [symmetrizedOrbit_map g.reverse (γ n) g.base g.base_reverse] at hz
    exact hn.ne' hz
  obtain ⟨k,hk,h'⟩ := injective_subsequence_of_escape A he
  exact ⟨γ ∘ k,h',h.comp hk.tendsto_atTop⟩


/-- Geometric inputs on *periodic* oriented current fibers. The coordinate
sets I and L respectively encode unordered and ordered test evaluations. -/
structure CurrentLifts (L : Type*) (J : P → I → ℝ) (Jo : P → L → ℝ) : Prop where
  continuous : ContinuousOn J (oriented g)
  continuousOriented : ContinuousOn Jo (oriented g)
  reversal : ∀ p ∈ oriented g, J (p.map g.reverse) = J p
  counts : ∀ (γ δ : g.flow.PeriodicTrajectory) (a b : ℝ), 0 ≤ a → 0 ≤ b → a+b=1 →
    ∃ (u : ℕ → g.flow.PeriodicTrajectory) (w : ℕ → ℝ), Tendsto w atTop (𝓝 1) ∧
      ∀ i, Tendsto (fun n ↦ w n * Jo (orbitProbability (u n)) i)
        atTop (𝓝 ((a • Jo (orbitProbability γ) + b • Jo (orbitProbability δ)) i))
  periodicFiber : ∀ (γ δ : g.flow.PeriodicTrajectory) (a b : ℝ), 0 ≤ a → 0 ≤ b → a+b=1 →
    ∀ z ∈ oriented g, Jo z = a • Jo (orbitProbability γ) + b • Jo (orbitProbability δ) →
      J z = a • J (orbitProbability γ) + b • J (orbitProbability δ) ∧
      ∀ H : C(g.Sphere,ℝ), avg z H =
        a * avg (orbitProbability γ) H + b * avg (orbitProbability δ) H

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
theorem CurrentLifts.convex {L : Type*} {J : P → I → ℝ} {Jo : P → L → ℝ}
    (h : CurrentLifts g L J Jo) :
    Convex ℝ ((fun p ↦ (functional p,J p)) '' oriented g) := by
  let _ := g.sphereSecondCountable
  refine convex_joint _ id continuous_id J h.continuous Jo h.continuousOriented ?_ ?_
  · rintro _ ⟨γ,rfl⟩ _ ⟨δ,rfl⟩ a b ha hb hab
    obtain ⟨u,w,hw,hh⟩ := h.counts γ δ a b ha hb hab
    exact ⟨fun n ↦ orbitProbability (u n),w,fun n ↦ ⟨u n,rfl⟩,hw,hh⟩
  · rintro _ ⟨γ,rfl⟩ _ ⟨δ,rfl⟩ a b ha hb hab z hz he
    exact h.periodicFiber γ δ a b ha hb hab z hz he

omit [Fact (finrank ℝ B = 2)] [ConnectedSpace M] in
/-- Matching the base projection and the unoriented current puts an
even target into the oriented single-orbit closure. Z can be a space of
actual ordered short crossings, with the sign in the density. -/
theorem in_oriented_of_matching {L Z : Type*} [MeasurableSpace Z]
    {J : P → I → ℝ} {Jo : P → L → ℝ} (h : CurrentLifts g L J Jo)
    (Bilin : (I → ℝ) → (I → ℝ) → ℝ) (m : P)
    (modes : ∀ r ∈ oriented g, (∀ t, r.map (g.flow t) = r) → r.map g.reverse = r →
      r.map g.base = m.map g.base → ∃ μ : Measure Z,
      Nonempty (Angular.Modes r m (g.area : Measure M) μ
        (Bilin (J r) (J r) - Bilin (J r) (J m) - Bilin (J m) (J r) + Bilin (J m) (J m))))
    (matchData : ∃ p ∈ oriented g, J p = J m ∧ p.map g.base = m.map g.base) :
    m ∈ oriented g := by
  let _ := g.sphereSecondCountable
  obtain ⟨p,hp,hj,hb⟩ := matchData
  obtain ⟨r,hr,he,hjr,hbr⟩ := even_in_fiber g J (h.convex g) h.reversal p hp
  obtain ⟨μ,⟨d⟩⟩ := modes r hr (invariant_in_oriented g r hr) he (hbr.trans hb)
  exact (Angular.joint_unique J Bilin d (hjr.trans hj)) ▸ hr

/-- Fixed-metric, oriented, distinct-trace conclusion under the listed
geometric inputs. No generic assertion or ergodicity is used. -/
theorem fixed_oriented {L Z : Type*} [MeasurableSpace Z]
    {J : P → I → ℝ} {Jo : P → L → ℝ} (h : CurrentLifts g L J Jo)
    (Bilin : (I → ℝ) → (I → ℝ) → ℝ)
    (modes : ∀ r ∈ oriented g, (∀ t, r.map (g.flow t) = r) → r.map g.reverse = r →
      r.map g.base = g.liouville.map g.base → ∃ μ : Measure Z,
      Nonempty (Angular.Modes r g.liouville (g.area : Measure M) μ
        (Bilin (J r) (J r) - Bilin (J r) (J g.liouville) - Bilin (J g.liouville) (J r) +
          Bilin (J g.liouville) (J g.liouville))))
    (ray : ∀ F : Tests, ContMDiff 𝓘(ℝ,B) 𝓘(ℝ) ∞ F →
      ∃ (p : ℕ → P) (m : ℕ → ProbabilityMeasure M) (t b : ℕ → ℝ),
        (∀ n, p n ∈ oriented g) ∧ (∀ n, 0 < t n) ∧ Tendsto t atTop (𝓝 0) ∧
        (∀ n, 0 < b n) ∧ Tendsto m atTop (𝓝 g.areaProbability) ∧
        (∀ n, b n ≤ momentExp (m n) F (-(t n))) ∧
        (∀ n, 1 ≤ b n * momentExp ((p n).map g.base) F (t n)) ∧
        ∀ i, Tendsto (fun n ↦ b n * J (p n) i) atTop (𝓝 (J g.liouville i))) :
    ∃ γ : ℕ → g.flow.PeriodicTrajectory,
      Function.Injective (fun n ↦ g.base '' g.flow.orbit (γ n).point) ∧
      Tendsto (fun n ↦ orbitProbability (γ n)) atTop (𝓝 g.liouville) := by
  let _ := g.sphereSecondCountable
  let T := {H : Tests | ContMDiff 𝓘(ℝ,B) 𝓘(ℝ) ∞ H}
  have hd : Dense T := by
    intro F
    apply Metric.mem_closure_iff.mpr
    intro ε hε
    obtain ⟨u, hu, _⟩ := F.continuous.exists_contMDiff_approx 𝓘(ℝ,B) ⊤
      continuous_const (fun _ ↦ hε)
    refine ⟨⟨u, u.contMDiff.continuous⟩, u.contMDiff.of_le (by simp), ?_⟩
    rw [dist_comm]
    exact ContinuousMap.dist_lt_iff_of_nonempty.mpr hu
  have hm : g.liouville ∈ oriented g := by
    apply in_oriented_of_matching g h Bilin _ modes
    rw [g.liouville_base]
    exact recover_fixed (fun p : P ↦ p.map g.base)
      (ProbabilityMeasure.continuous_map g.base.continuous)
      (oriented g) isClosed_closure J h.continuous g.areaProbability (J g.liouville)
      (convex_projected g J (h.convex g) _) hd ray
  obtain ⟨p,hp,hl⟩ := mem_closure_iff_seq_limit.mp hm
  choose γ hγ using hp
  apply oriented_distinct_subsequence g γ
  exact hl.congr' (Eventually.of_forall fun n ↦ (hγ n).symm)

end Grassmannian.Optimization

