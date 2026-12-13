---
id: GE-C1.2
kind: corollary
status: statement-specified
source: "§1 cor:smooth-closing (overleaf/sections/01-introduction.tex:49) · overleaf/sections/01-introduction.tex:48-58 · audit/CLOSING_LEMMA.md:39-87"
package: closing
statement_inputs: [GE-D1-metric, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-T1.1, GE-S1-directions, GE-S1-approx, GE-S1-jet, GE-S1-pullback]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
---

# GE-C1.2: Corollary 1.2 · Smooth closing at the exact vector

## Statement

Let $M$ be a closed connected smooth surface, possibly nonorientable.
For every $g\in\mathrm{Met}^\infty(M)$ and every $(x,v)\in S_gM$, there exist
smooth Riemannian metrics $g_j$ on $M$ and times $T_j>0$ such that
$$
 g_j\xrightarrow{C^\infty}g,\qquad
 (g_j)_x(v,v)=1,\qquad
 \varphi^{g_j}_{T_j}(x,v)=(x,v).
$$

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. No orientability hypothesis. Residual means a meagre complement in the indicated smooth metric space. Use real continuous tests, or equivalently their complexifications by real and imaginary parts. All marked periods are positive, with full multiplicity.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-sphere](GE-D1-sphere.md).

## Proof

Outline. Use [GE-T1.1](GE-T1.1.md), [GE-S1-directions](GE-S1-directions.md), [GE-S1-approx](GE-S1-approx.md), [GE-S1-jet](GE-S1-jet.md), [GE-S1-pullback](GE-S1-pullback.md) for this implication. The detailed argument is located at audit/CLOSING_LEMMA.md:39-87.

## Lean correspondence

Reduction. The remaining manuscript premises are open.

Proposed interface with the common surface context in [the packet](../DRAFT.md).

```lean
theorem corollary12
  {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] (g : SmoothMetric B M) (z : g.Sphere) :
    ∃ (k : ℕ → SmoothMetric B M) (T : ℕ → ℝ), Tendsto k atTop (𝓝 g) ∧
      ∀ j : ℕ, 0 < T j ∧ (k j).inner z.val.proj z.val.snd z.val.snd = 1 ∧
        ∃ u : (k j).Sphere, u.val = z.val ∧ (k j).flow (T j) u = u
```

- Adapt `GrassmannianEquidistribution.corollary12_of_main` from `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Proof.lean:65` at `836d63c`.
- Adapt `ExternalInputs.closing_of_individual` from `formalization/ExternalInputs/DensityApplications.lean:103` at `836d63c`.

## Open issues

- [note] No reference-edition proof. Overleaf line 59 is an editorial placeholder. The audit gives the correction and the library normalizes by constant rescaling before taking closure.

## Review log
