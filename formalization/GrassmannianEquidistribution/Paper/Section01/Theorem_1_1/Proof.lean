module

public import GrassmannianEquidistribution.Paper.Section01.Theorem_1_3.Equidistribution
public import GrassmannianEquidistribution.Paper.Section01.Theorem_1_1.Density
public import GrassmannianEquidistribution.Paper.Section06.ResidualSets.Proof
public import GrassmannianEquidistribution.Paper.Section06.WeightedAverages.Proof

/-!
# Section 6, the two branches of `thm:main`

The flow spaces and line spaces may depend on the metric. This proof does
not identify two different unit bundles. The family version is a reduction
to the three indicated generic results and the geometric facts in its type.
-/

@[expose] public section

open Set Filter MeasureTheory
open scoped Topology

namespace GrassmannianEquidistribution

theorem projectedEquidistributed_of_individual {Y Z : Type*}
    [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y] [T2Space Y] [CompactSpace Y]
    [TopologicalSpace Z] [MeasurableSpace Z] [BorelSpace Z] [CompactSpace Z]
    {φ : Flow ℝ Y} {R : C(Y, Y)} {q : C(Y, Z)} {m : ProbabilityMeasure Y}
    (hn : ∀ y, ∃ t, φ t y ≠ y) (hq : ∀ y, q (R y) = q y)
    (γ : ℕ → φ.PeriodicTrajectory)
    (h : Tendsto (fun j ↦ symmetrizedOrbit R (γ j)) atTop (𝓝 m)) :
    ProjectedEquidistributed γ q (m.map q) :=
  (projectedEquidistributed_iff γ R q hq _).mpr
    (lengthEquidistributed_of_tendsto q (fun j ↦ (γ j).period_pos) (tendsto_sum_period hn γ) h)

variable {G M : Type*} [TopologicalSpace G] [TopologicalSpace M]
  [MeasurableSpace M] [BorelSpace M] [CompactSpace M] [T2Space (ProbabilityMeasure M)]
  {Y Z : G → Type*}
  [∀ g, TopologicalSpace (Y g)] [∀ g, MeasurableSpace (Y g)] [∀ g, BorelSpace (Y g)]
  [∀ g, T2Space (Y g)] [∀ g, CompactSpace (Y g)] [∀ g, T2Space (ProbabilityMeasure (Y g))]
  [∀ g, TopologicalSpace (Z g)] [∀ g, MeasurableSpace (Z g)] [∀ g, BorelSpace (Z g)]
  [∀ g, T2Space (Z g)] [∀ g, CompactSpace (Z g)]

/-- The §6 reduction. The set N is the closed no-conjugate-points region.
The individual limit comes with distinct base images. The cumulative
statement does not require distinctness in either region. -/
theorem main_of_base_rigidity_individual
    (N : Set G) (hN : IsClosed N)
    (φ : ∀ g, Flow ℝ (Y g)) (R : ∀ g, C(Y g, Y g)) (π : ∀ g, C(Y g, M))
    (q : ∀ g, C(Y g, Z g)) (area : G → ProbabilityMeasure M)
    (m : ∀ g, ProbabilityMeasure (Y g))
    (hn : ∀ g y, ∃ t, φ g t y ≠ y)
    (hi : ∀ g, Function.Involutive (R g))
    (hr : ∀ g t y, φ g t (R g y) = R g (φ g (-t) y))
    (hp : ∀ g y, π g (R g y) = π g y)
    (hq : ∀ g y, q g (R g y) = q g y)
    (hs : ∀ g, Function.Surjective (q g))
    (hm : ∀ g, Measure.IsOpenPosMeasure (m g : Measure (Y g)))
    (hb : ∀ᶠ g in residual G,
      ∃ γ : ℕ → (φ g).PeriodicTrajectory, ProjectedEquidistributed γ (π g) (area g))
    (hu : ∀ᶠ g : ↥Nᶜ in residual (↥Nᶜ),
      admissibleProbabilities (φ g) (R g) (π g) (area g) = {m g})
    (ha : ∀ᶠ g : interior N in residual (interior N),
      ∃ γ : ℕ → (φ g).PeriodicTrajectory,
        Function.Injective (fun j ↦ π g '' (φ g).orbit (γ j).point) ∧
        Tendsto (fun j ↦ symmetrizedOrbit (R g) (γ j)) atTop (𝓝 (m g))) :
    ∀ᶠ g in residual G, ∃ γ : ℕ → (φ g).PeriodicTrajectory,
      ProjectedEquidistributed γ (q g) ((m g).map (q g)) ∧
      Dense (⋃ j, q g '' (φ g).orbit (γ j).point) := by
  apply residual_of_compl_and_interior hN
  · filter_upwards [hu, residual_on_open hN.isOpen_compl hb] with g h hg
    obtain ⟨γ, hγ⟩ := hg
    have hp' := projectedEquidistributed_of_unique_admissible h (hi g)
      (hr g) (hp g) (hq g) γ hγ
    let := hm g
    exact ⟨γ, hp', hp'.dense_of_surjective (hs g)⟩
  · filter_upwards [ha] with g hg
    obtain ⟨γ, _, hγ⟩ := hg
    have hp' := projectedEquidistributed_of_individual (hn g) (hq g) γ hγ
    let := hm g
    exact ⟨γ, hp', hp'.dense_of_surjective (hs g)⟩

end GrassmannianEquidistribution
