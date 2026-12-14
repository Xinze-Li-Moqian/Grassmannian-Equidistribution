---
id: GE-D4-push
kind: definition
status: statement-specified
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · overleaf/sections/04-currents.tex:20-27 · paper/sections/04-currents.tex:104-117"
package: currents
statement_inputs: [GE-D4-current, GE-D1-region, GE-D1-flow, GE-D1-reverse, GE-D1-base, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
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

Open. No complete provider identified for this scope.

## Open issues



## Review log
