---
id: GE-S2-closed
kind: step
status: statement-specified
source: "§2 lem:index-criterion (overleaf/sections/02-preliminaries.tex:90) · overleaf/sections/02-preliminaries.tex:90-97 · paper/sections/01-introduction.tex:138-140 · paper/sections/02-preliminaries.tex:56-60"
package: jacobi
statement_inputs: [GE-D1-region, GE-D1-metric]
proof_inputs: [GE-S2-segment, GE-S2-persist]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
---

# GE-S2-closed: Closedness of N

## Statement

The set of metrics with no conjugate points is closed in the smooth topology. A negative test at one direction witnesses openness of the complement.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use [GE-S2-segment](GE-S2-segment.md), [GE-S2-persist](GE-S2-persist.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:56-60.

## Lean correspondence

Relative to registered literature inputs.

Proposed interface with the common surface context in [the packet](../DRAFT.md).

```lean
theorem closedNoConjugate
  {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
    IsClosed (Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints))
```

- Import `GrassmannianEquidistribution.SmoothMetric.isClosed_noConjugatePoints` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Proof.lean:76` at `836d63c`.
- Adapt `ExternalInputs.closed_no_conjugate` from `formalization/ExternalInputs/Applications.lean:49` at `836d63c`.

## Open issues



## Review log
