module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Frozen.Paper.ClosedGraph
import GrassmannianYangyang.Frozen.Paper.LiouvilleAdmissible
import GrassmannianYangyang.Frozen.Paper.WeakContinuity
import GrassmannianEquidistribution.Paper.Definitions.Measures.Transport
import Mathlib.MeasureTheory.Measure.Prokhorov
import Mathlib.Topology.Maps.Proper.Basic

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle
variable (g : SmoothMetric B M)
local notation "G" => SmoothMetric B M
local notation "IB" => 𝓘(ℝ,B)

/-- Closed reference separation tests characterize the singleton admissible locus. -/
theorem uniquenessGdelta
    (r : G) (d : ProbabilityMeasure (UnitSphere r) → ProbabilityMeasure (UnitSphere r) → ℝ)
    (hc : Continuous (Function.uncurry d))
    (hz : ∀ u v : ProbabilityMeasure (UnitSphere r), 0 ≤ d u v ∧ (d u v = 0 ↔ u = v))
    (_hs : ∀ u v : ProbabilityMeasure (UnitSphere r), d u v = d v u)
    (_ht : ∀ u v w : ProbabilityMeasure (UnitSphere r), d u w ≤ d u v + d v w) :
    let bad := fun n : ℕ ↦ {h : G | ∃ μ : ProbabilityMeasure (UnitSphere h), μ ∈ admissible h ∧
      1/(n+1:ℝ) ≤ d (μ.map (radial h r)) ((liouville h).map (radial h r))}
    (∀ n : ℕ, IsClosed (bad n)) ∧ (⋃ n, bad n) = {h : G | admissible h = {liouville h}}ᶜ ∧
      IsGδ {h : G | admissible h = {liouville h}} := by
  classical
  let K := ProbabilityMeasure (UnitSphere r)
  let refLiouville : G → K := fun h ↦ (liouville h).map (radial h r)
  let refBad (n : ℕ) : Set (G × K) :=
    {p | p.2.map (radial r p.1) ∈ admissible p.1} ∩
      (fun p : G × K ↦ d p.2 (refLiouville p.1)) ⁻¹' Ici (1 / (n + 1 : ℝ))
  let bad (n : ℕ) : Set G := {h | ∃ μ : ProbabilityMeasure (UnitSphere h), μ ∈ admissible h ∧
    1 / (n + 1 : ℝ) ≤ d (μ.map (radial h r)) (refLiouville h)}
  change (∀ n : ℕ, IsClosed (bad n)) ∧
    (⋃ n, bad n) = {h : G | admissible h = {liouville h}}ᶜ ∧
    IsGδ {h : G | admissible h = {liouville h}}
  have hinv (h : G) (μ : ProbabilityMeasure (UnitSphere h)) :
      (μ.map (radial h r)).map (radial r h) = μ :=
    GrassmannianEquidistribution.probability_map_inverse
      (radial h r).continuous (radial r h).continuous (h.radialMap_inverse r) μ
  have hrefInv (h : G) (ν : K) :
      (ν.map (radial r h)).map (radial h r) = ν :=
    GrassmannianEquidistribution.probability_map_inverse
      (radial r h).continuous (radial h r).continuous (r.radialMap_inverse h) ν
  have hm : Continuous refLiouville :=
    (_root_.GrassmannianYangyang.weakContinuityMeasures r).2.2.1
  have hsep : Continuous (fun p : G × K ↦ d p.2 (refLiouville p.1)) :=
    hc.comp (continuous_snd.prodMk (hm.comp continuous_fst))
  have hclosed (n : ℕ) : IsClosed (refBad n) :=
    (_root_.GrassmannianYangyang.admissibleClosedGraph r).1.inter (isClosed_Ici.preimage hsep)
  have himage (n : ℕ) : bad n = Prod.fst '' refBad n := by
    ext h
    constructor
    · rintro ⟨μ, hμ, hd⟩
      refine ⟨(h, μ.map (radial h r)), ⟨?_, hd⟩, rfl⟩
      change (μ.map (radial h r)).map (radial r h) ∈ admissible h
      rwa [hinv]
    · rintro ⟨⟨h, ν⟩, ⟨hν, hd⟩, rfl⟩
      refine ⟨ν.map (radial r h), hν, ?_⟩
      change 1 / (n + 1 : ℝ) ≤ d ((ν.map (radial r h)).map (radial h r)) (refLiouville h)
      rwa [hrefInv]
  have hbad (n : ℕ) : IsClosed (bad n) := by
    rw [himage]
    exact isClosedMap_fst_of_compactSpace _ (hclosed n)
  have hunion : (⋃ n, bad n) = {h : G | admissible h = {liouville h}}ᶜ := by
    ext h
    change h ∈ (⋃ n, bad n) ↔ admissible h ≠ {liouville h}
    constructor
    · intro hb he
      obtain ⟨n, μ, hμ, hd⟩ := mem_iUnion.mp hb
      have hμeq : μ = liouville h := mem_singleton_iff.mp (he ▸ hμ)
      subst μ
      change 1 / (n + 1 : ℝ) ≤ d (refLiouville h) (refLiouville h) at hd
      rw [(hz _ _).2.mpr rfl] at hd
      exact (not_le_of_gt (by positivity : 0 < 1 / (n + 1 : ℝ))) hd
    · intro hne
      have hcomp : ∃ μ ∈ admissible h, μ ≠ liouville h := by
        by_contra! hnone
        apply hne
        exact Set.Subset.antisymm (fun μ hμ ↦ mem_singleton_iff.mpr (hnone μ hμ))
          (singleton_subset_iff.mpr (_root_.GrassmannianYangyang.liouvilleMemAdmissible h))
      obtain ⟨μ, hμ, hμne⟩ := hcomp
      have hrefNe : μ.map (radial h r) ≠ refLiouville h := by
        intro heq
        apply hμne
        have hmapped := congrArg (fun ν : K ↦ ν.map (radial r h)) heq
        change (μ.map (radial h r)).map (radial r h) =
          ((liouville h).map (radial h r)).map (radial r h) at hmapped
        simpa only [hinv] using hmapped
      have hpos : 0 < d (μ.map (radial h r)) (refLiouville h) :=
        lt_of_le_of_ne (hz _ _).1 (Ne.symm ((hz _ _).2.not.mpr hrefNe))
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
      exact mem_iUnion.mpr ⟨n, μ, hμ, hn.le⟩
  refine ⟨hbad, hunion, ?_⟩
  have hG : IsGδ (⋂ n, (bad n)ᶜ) := .iInter fun n ↦ (hbad n).isOpen_compl.isGδ
  rwa [← compl_iUnion, hunion, compl_compl] at hG

end GrassmannianYangyang.Provider
