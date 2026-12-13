---
id: GE-P3.5
kind: proposition
status: statement-specified
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · overleaf/sections/03-conjugate-points.tex:112-115 · paper/sections/03-conjugate-points.tex:203-206 · paper/sections/03-conjugate-points.tex:208-329"
package: density
statement_inputs: [GE-D1-region, GE-D1-admissible, GE-D1-liouville, GE-D1-metric]
proof_inputs: [GE-S3-mark, GE-S3-open, GE-S3-approx, GE-S3-descend, GE-S2-closed]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
constitutional: true
---

# GE-P3.5: Proposition 3.5 · Density of rigidity

## Statement

The set $\{g\in\mathcal C:\mathcal P_g=\{\mathfrak{m}_{g}\}\}$
is dense in $\mathcal C$.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. No orientability hypothesis. Residual means a meagre complement in the indicated smooth metric space. Use real continuous tests, or equivalently their complexifications by real and imaginary parts. All marked periods are positive, with full multiplicity.

See [GE-D1-region](GE-D1-region.md), [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use [GE-S3-mark](GE-S3-mark.md), [GE-S3-open](GE-S3-open.md), [GE-S3-approx](GE-S3-approx.md), [GE-S3-descend](GE-S3-descend.md), [GE-S2-closed](GE-S2-closed.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:208-329.

## Lean correspondence

Relative to registered literature inputs.

Proposed interface with the common surface context in [the packet](../DRAFT.md).

```lean
theorem proposition35
  {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
    Dense {g : ↥(Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints))ᶜ | g.val.admissible = {g.val.liouville}}
```

- Import `GrassmannianEquidistribution.proposition35` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Proof.lean:34` at `836d63c`.
- Adapt `ExternalInputs.proposition35` from `formalization/ExternalInputs/DensityApplications.lean:38` at `836d63c`.

Registered scope of the proposed route includes `ExternalInputs.abbondandoloMajer`, `ExternalInputs.blpExpansion`, `ExternalInputs.blpSingularSupport`, `ExternalInputs.blpSmoothProjection`, `ExternalInputs.blpSzego`, `ExternalInputs.contreras`, `ExternalInputs.contrerasOliveira`, `ExternalInputs.liStaffa`, `ExternalInputs.liouville`, `ExternalInputs.morseIndex`, `ExternalInputs.strohmaierWitten`, `ExternalInputs.symplecticReturn`, `ExternalInputs.whitneyApproximation`, `ExternalInputs.whitneyEmbedding`.

## Open issues

- [note] Use the smooth generic stage before analytic approximation. No genericity upstairs or preservation of genericity after approximation is available.

## Review log
