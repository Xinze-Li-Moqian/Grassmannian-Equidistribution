---
id: GE-T1.3
kind: theorem
status: statement-specified
source: "§1 thm:rigidity (overleaf/sections/01-introduction.tex:97) · overleaf/sections/01-introduction.tex:97-102 · paper/sections/01-introduction.tex:142-152 · paper/sections/03-conjugate-points.tex:331-360"
package: main
statement_inputs: [GE-D1-region, GE-D1-admissible, GE-D1-liouville, GE-D1-metric, GE-D1-flow, GE-D1-orbit, GE-D1-projected, GE-D1-line, GE-D1-law, GE-D1-base, GE-D1-normal]
proof_inputs: [GE-P3.5, GE-S3-Gdelta, GE-S3-project]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
constitutional: true
---

# GE-T1.3: Theorem 1.3 · Generic rigidity on C

## Statement

There is a residual subset of $\mathcal C$ such that for every metric
$g$ in this subset, $\mathcal P_g=\{\mathfrak{m}_{g}\}$.
Consequently, for such a metric every base-equidistributed sequence
of closed geodesics satisfies `eq:grassmannian`.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. No orientability hypothesis. Residual means a meagre complement in the indicated smooth metric space. Use real continuous tests, or equivalently their complexifications by real and imaginary parts. All marked periods are positive, with full multiplicity.

See [GE-D1-region](GE-D1-region.md), [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-metric](GE-D1-metric.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-line](GE-D1-line.md), [GE-D1-law](GE-D1-law.md), [GE-D1-base](GE-D1-base.md), [GE-D1-normal](GE-D1-normal.md).

## Proof

Outline. Intersect the singleton locus with C and apply the unique-cluster argument to every base sequence.

## Lean correspondence

Relative to registered literature inputs.

Proposed interface with the common surface context in [the packet](../DRAFT.md).

```lean
theorem theorem13
  {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
    ∀ᶠ g : ↥(Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints))ᶜ in residual (↥(Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints))ᶜ), g.val.admissible = {g.val.liouville} ∧
      ∀ γ : ℕ → g.val.flow.PeriodicTrajectory,
        ProjectedEquidistributed γ g.val.base g.val.areaProbability →
        ProjectedEquidistributed γ g.val.line g.val.grassmannianProbability
```

- Import `GrassmannianEquidistribution.theorem13_of_density` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Surfaces.lean:60` at `836d63c`.
- Import `GrassmannianEquidistribution.theorem13` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Rigidity.lean:34` at `836d63c`.
- Adapt `ExternalInputs.theorem13` from `formalization/ExternalInputs/DensityApplications.lean:64` at `836d63c`.

Registered scope of the proposed route includes `ExternalInputs.abbondandoloMajer`, `ExternalInputs.blpExpansion`, `ExternalInputs.blpSingularSupport`, `ExternalInputs.blpSmoothProjection`, `ExternalInputs.blpSzego`, `ExternalInputs.contreras`, `ExternalInputs.contrerasOliveira`, `ExternalInputs.liStaffa`, `ExternalInputs.liouville`, `ExternalInputs.morseIndex`, `ExternalInputs.strohmaierWitten`, `ExternalInputs.symplecticReturn`, `ExternalInputs.whitneyApproximation`, `ExternalInputs.whitneyEmbedding`.

## Open issues



## Review log
