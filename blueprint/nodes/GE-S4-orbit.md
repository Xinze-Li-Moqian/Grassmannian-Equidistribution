---
id: GE-S4-orbit
kind: step
status: statement-frozen
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:125-128"
package: currents
statement_inputs: [GE-D4-push, GE-D4-curve, GE-D1-sym, GE-D1-flow, GE-D1-metric, GE-D1-orbit, GE-D1-region, GE-D1-reverse, GE-D1-sphere]
proof_inputs: [GE-S4-radon, GE-S4-axes, GE-S4-hyp]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.orbitalCurrent
lean_module: GrassmannianYangyang.Frozen.Paper.OrbitalCurrent
lean_fingerprint: n1:0000000052a3b8fc
---

# GE-S4-orbit: Orbital current identification

## Statement

For a closed geodesic in N the current of its unnormalized symmetrized measure equals the class current. Each orientation contributes half the traversal multiplicity.

Explicitly 𝒞_g(ν_γ)=c for the symmetrized time measure of total mass T, including all traversals of the marked orbit.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-push](GE-D4-push.md), [GE-D4-curve](GE-D4-curve.md), [GE-D1-sym](GE-D1-sym.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:119–128).

~~~tex
No inverse to the endpoint map is needed. For the pairing pull
a fundamental domain on linked endpoint pairs back to pairs of
actual lines. This is again a fundamental domain, by equivariance
and freeness of the action on linked pairs. For a common metric
every such pair crosses exactly once, even when several lines have
the same endpoints. Thus the actual crossing point may equally
well be used to choose the domain. For the orbital measure of a
closed geodesic $\gamma$, each orientation contributes half the
traversal multiplicity on every lift, giving
$\mathcal C_g(\nu_\gamma)=c$, the current of its class.
~~~

Use [GE-S4-radon](GE-S4-radon.md), [GE-S4-axes](GE-S4-axes.md), [GE-S4-hyp](GE-S4-hyp.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:125-128.

## Lean correspondence

The candidate uses the class current graph on a marked orbit in the same disk as the endpoint graph. It scales the equal mixture of the full-period orbital probability and its reversal by the marked period, giving the full time measure including repeated traversals.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_214295c735f2 | scope: statement | verdict: pass | campaign/reviews/currents-continuity-length-orbit-statement-v1.md
