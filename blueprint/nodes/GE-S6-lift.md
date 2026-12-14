---
id: GE-S6-lift
kind: step
status: statement-frozen
source: "§6 sec:conclusion (overleaf/sections/06-conclusion.tex:1) · paper/sections/06-conclusion.tex:62-71"
package: special
statement_inputs: [GE-D1-orbit, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base]
proof_inputs: [GE-S6-lower]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.periodicFibreLift
lean_module: GrassmannianYangyang.Frozen.Paper.PeriodicFibreLift
lean_fingerprint: n1:00000000c5d5f310
---

# GE-S6-lift: Lift quotient periods

## Statement

A deck map identifying two vectors in a transverse interval has zero longitudinal shift and a fixed point. Thus the interval projects injectively. The time-T map on a periodic fibre fixes a point, and arbitrarily short periods are impossible.

Every quotient point of period T>0 admits a lift fixed by φ_T. No quotient point is stationary.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. Reference argument (paper/sections/06-conclusion.tex:62–71).

~~~tex
This projection is injective. A deck transformation identifying two
of the vectors would preserve the strip and its longitudinal
direction. Since the vectors are on the same transverse interval,
its longitudinal shift would be zero. Its action on that interval
would then have a fixed point, impossible for a nonidentity deck
transformation. If a point of the quotient has period $T>0$, the
time-$T$ map preserves its fiber and has a fixed point there by the
interval fixed point theorem. In particular the quotient flow has
no stationary points, since one would give arbitrarily short
positive periods upstairs.
~~~

Use [GE-S6-lower](GE-S6-lower.md) for this implication. The detailed argument is located at paper/sections/06-conclusion.tex:62-71.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_3995c7dc4255 | scope: statement | verdict: pass | campaign/reviews/special-fibres-statement-v1.md
