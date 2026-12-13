---
id: GE-S5-move
kind: step
status: statement-specified
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:97-104 · paper/sections/05-selection.tex:211-214"
package: selection
statement_inputs: [GE-D2-ref, GE-D1-orbit, GE-D1-region, GE-D1-metric, GE-D1-flow]
proof_inputs: [GE-S5-continue]
owner: unassigned
interface_version: 1
difficulty: hard
variant: generalized
ml: []
constitutional: true
---

# GE-S5-move: Persistence in weak orbital neighborhoods

## Statement

For any reference r, metric g in O, marked orbit a of g and neighborhood U of its reference probability, every sufficiently nearby h in O has a marked orbit with reference probability in U.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Use every surface and the relative smooth topology on O, including the empty case. Fix one radial reference for all laws.

See [GE-D2-ref](GE-D2-ref.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Continue the given period by GE-S5-continue. Integrate each test over the rescaled fixed unit interval in a common radial sphere, and use continuity to stay in the prescribed weak neighborhood.

## Lean correspondence

Open. No complete provider identified for this scope.

Proposed interface with the common surface context in [the packet](../DRAFT.md).

```lean
theorem orbitPersistence
  {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] (r : SmoothMetric B M) :
    ∀ g : interior (Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)), ∀ a : g.val.flow.PeriodicTrajectory,
      ∀ U : Set (ProbabilityMeasure r.Sphere), U ∈ 𝓝 (r.referenceOrbit g.val a) →
        ∀ᶠ h in 𝓝 g, ∃ b : h.val.flow.PeriodicTrajectory, r.referenceOrbit h.val b ∈ U
```

- Adapt the premise of `GrassmannianEquidistribution.theorem14_of_selection` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Proof.lean:31` at `836d63c`.

## Open issues

- [doubt] This is hmove of theorem14_of_selection, generalized beyond the negative-χ standing convention of §5 using the stronger library scope of Lemma 5.2. Specialize to χ<0 for the manuscript. Marking and continuity of normalized integration remain open.

## Review log
