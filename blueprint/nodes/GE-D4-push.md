---
id: GE-D4-push
kind: definition
status: audited
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · overleaf/sections/04-currents.tex:20-27 · paper/sections/04-currents.tex:104-117"
package: currents
statement_inputs: [GE-D4-current, GE-D1-region, GE-D1-flow, GE-D1-reverse, GE-D1-base, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.endpointCurrent
lean_module: GrassmannianYangyang.Frozen.Paper.EndpointCurrent
lean_fingerprint: n1:000000000b3e4c81:00000000429d2fa0
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-D4-push: Endpoint current of an invariant measure

## Statement

For a finite flow- and reversal-invariant measure on a no-conjugate unit bundle, lift with the same mass on each sheet. Take the transverse measure whose flow-box product with arclength is that lift, add both orientations and push to endpoint pairs.

For each such ν, 𝒞_g(ν) is the image on E of the transverse measure on oriented lifted lines by the unordered endpoint map. Local lifts retain full mass per sheet and the time factor is unit-speed dt.

## Conventions

In the auxiliary disk represent a time-shift class by translating the first minimizer of t↦‖c(t)‖ to zero. Both tails approach the boundary, so the minimizing set is nonempty and compact. The first minimizer is Borel on continuous lines since it is <a exactly when the minimum on some compact interval with rational endpoints below a equals the infimum over rational times. Joint evaluation on these paths is measurable by approximating time by dyadic values. Recenter after deck action and reversal. This section only fixes the origin of dt and does not select a line from its endpoint pair (paper/sections/04-currents.tex:104–124).

Use actual oriented complete lines modulo time shift first. Characterize their transverse law by the flow-box product identity. Push it once through the unordered endpoint map to the fixed E of GE-D4-current. This already sums both orientations, including when several actual lines have the same endpoints. For a symmetrized arclength law on an n-fold traversal the two contributions n/2 yield n. Full local mass per sheet here differs from the probability lift on the orientation cover. Existence of the transverse law and local finiteness of the image are proof obligations (paper/sections/04-currents.tex:104–133).

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-current](GE-D4-current.md), [GE-D1-region](GE-D1-region.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-reverse](GE-D1-reverse.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Candidate `GrassmannianYangyang.endpointCurrent` supplies three predicates: the full local lift, the oriented transverse time-product law, and the graph of the push to the fixed endpoint-pair carrier. Borel measures on the continuous-path space support variable-time evaluation. The earliest point of minimum disk radius represents a line modulo time translation. The local lift is characterized by its support over the footpoint and its full mass on every open injective sheet. The endpoint graph requires the finite input to be flow- and flip-invariant and pushes the oriented law once to unordered pairs.

```lean consumer-uses
noncomputable section
open MeasureTheory GrassmannianYangyang
open scoped ContDiff Manifold GrassmannianEquidistribution.SmoothMetric
universe u v
variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M)) (hp : IsCoveringMap p)
example (ν : FiniteMeasure (UnitSphere g)) := (endpointCurrent g p hp).1 ν
example (ν : FiniteMeasure (UnitSphere g)) := (endpointCurrent g p hp).2.1 ν
example (ν : FiniteMeasure (UnitSphere g)) := (endpointCurrent g p hp).2.2 ν
end
```

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_22f2fcac1d34 | scope: statement | verdict: pass | campaign/reviews/currents-push-intersection-statement-v1.md
- 2026-12-14 | reviewer: ctx_508d9bdbe1d6 | scope: acceptance | verdict: pass | campaign/reviews/currents-definitions-boundary-acceptance-v1.md
