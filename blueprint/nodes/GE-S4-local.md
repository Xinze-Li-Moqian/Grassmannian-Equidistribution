---
id: GE-S4-local
kind: step
status: statement-frozen
source: "§4 lem:current-continuity (overleaf/sections/04-currents.tex:44) · paper/sections/04-currents.tex:202-204"
package: currents
statement_inputs: [GE-D4-push, GE-D2-radial, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.localLiftConvergence
lean_module: GrassmannianYangyang.Frozen.Paper.LocalLiftConvergence
lean_fingerprint: n1:00000000262d7183
---

# GE-S4-local: Weak convergence after local lifting

## Statement

A finite covering-chart partition on each compact support reduces convergence of local lifts on compact tests to weak convergence downstairs. Uniform bounds there permit uniformly converging integrands.

For radially identified finite measures ν_j ⇀ ν on the unit bundle the full local lifts converge on every compactly supported continuous test upstairs.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-push](GE-D4-push.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. Cover the compact support by finitely many sheets, split the test by a subordinate partition of unity and extend each descended piece by zero. Weak convergence applies separately to the finitely many summands.

The source argument is located at paper/sections/04-currents.tex:202-204.

## Lean correspondence

The candidate uses the local-lift projection of the endpoint graph, then transports the lifted measures by the radial identification on the sphere coordinate. The three conclusions give convergence on fixed compactly supported tests, uniform bounds on each compact set, and convergence of uniformly varying tests on a common compact support.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_1fb1504e6d65 | scope: statement | verdict: pass | campaign/reviews/currents-crossings-and-lifts-statement-v1.md
