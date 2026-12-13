---
id: GE-T1.4
kind: theorem
status: statement-specified
source: "§1 thm:individual (overleaf/sections/01-introduction.tex:113) · overleaf/sections/01-introduction.tex:113-120 · paper/sections/01-introduction.tex:163-170 · paper/sections/05-selection.tex:205-225 · paper/sections/06-conclusion.tex:3-16"
package: main
statement_inputs: [GE-D1-region, GE-D1-flow, GE-D1-base, GE-D1-orbit, GE-D1-reverse, GE-D1-sym, GE-D1-liouville, GE-D1-metric]
proof_inputs: [GE-S5-residual, GE-S5-distinct, GE-S6-empty, GE-S2-cont]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
constitutional: true
---

# GE-T1.4: Theorem 1.4 · Individual orbits on O

## Statement

There is a residual subset of $\mathcal O$ such that for every metric
$g$ in this subset there exists a sequence of geometrically distinct
closed geodesics $\gamma_j$ with
$$
 \eta_{\gamma_j}\rightharpoonup \mathfrak{m}_{g} .
$$

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. No orientability hypothesis. Residual means a meagre complement in the indicated smooth metric space. Use real continuous tests, or equivalently their complexifications by real and imaginary parts. All marked periods are positive, with full multiplicity. Distinct means distinct image sets in M. No averaging over different orbits occurs in this limit.

See [GE-D1-region](GE-D1-region.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-base](GE-D1-base.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-reverse](GE-D1-reverse.md), [GE-D1-sym](GE-D1-sym.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use [GE-S5-residual](GE-S5-residual.md), [GE-S5-distinct](GE-S5-distinct.md), [GE-S6-empty](GE-S6-empty.md), [GE-S2-cont](GE-S2-cont.md) for this implication. The detailed argument is located at paper/sections/06-conclusion.tex:3-16.

## Lean correspondence

Reduction. The remaining manuscript premises are open.

Proposed interface with the common surface context in [the packet](../DRAFT.md).

```lean
theorem theorem14
  {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
    ∀ᶠ g : interior (Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)) in residual (interior (Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints))),
      ∃ γ : ℕ → g.val.flow.PeriodicTrajectory,
        Function.Injective (fun j : ℕ ↦ g.val.base '' g.val.flow.orbit (γ j).point) ∧
        Tendsto (fun j : ℕ ↦ symmetrizedOrbit g.val.reverse (γ j)) atTop
          (𝓝 g.val.liouville)
```

- Adapt `GrassmannianEquidistribution.theorem14_of_selection` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Proof.lean:31` at `836d63c`.

## Open issues

- [doubt] Selection in §5 has χ<0. Discharge the remaining case by emptiness of O. The reduction needs a reference metric and orbit motion. Split off the empty metric space before choosing a reference.

## Review log
