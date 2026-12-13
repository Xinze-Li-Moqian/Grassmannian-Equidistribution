---
id: GE-S6-empty
kind: step
status: statement-specified
source: "§6 thm:individual (overleaf/sections/01-introduction.tex:113) · overleaf/sections/06-conclusion.tex:3-3 · paper/sections/06-conclusion.tex:3-16"
package: conclusion
statement_inputs: [GE-D4-chi, GE-D1-region, GE-D1-metric]
proof_inputs: [GE-S6-Hopf, GE-S6-GB, GE-S6-flat]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
---

# GE-S6-empty: No interior in nonnegative Euler characteristic

## Statement

If χ(M)≥0 then O is empty. Positive characteristic excludes N, and in the zero case every metric in N is flat. Thus individual convergence on O is vacuous.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D4-chi](GE-D4-chi.md), [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use [GE-S6-Hopf](GE-S6-Hopf.md), [GE-S6-GB](GE-S6-GB.md), [GE-S6-flat](GE-S6-flat.md) for this implication. The detailed argument is located at paper/sections/06-conclusion.tex:3-16.

## Lean correspondence

Open. No complete provider identified for this scope.

Proposed interface with the common surface context in [the packet](../DRAFT.md).

```lean
theorem emptyInteriorOfNonnegativeEuler
  {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] (hχ : 0 ≤ surfaceEuler B M) :
    interior (Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)) = ∅
```

## Open issues



## Review log
