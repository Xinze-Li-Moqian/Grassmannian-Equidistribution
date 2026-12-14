---
id: GE-S1-even
kind: step
status: statement-frozen
source: "§1 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/01-introduction.tex:83-91"
package: main
statement_inputs: [GE-D1-metric, GE-D1-flow, GE-D1-orbit, GE-D1-projected, GE-D1-line, GE-D1-law, GE-D1-sym, GE-D1-liouville, GE-D1-sphere, GE-D1-lines, GE-D1-reverse]
proof_inputs: [GE-T1.1]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.evenTests
lean_module: GrassmannianYangyang.Frozen.Paper.EvenTests
lean_fingerprint: n1:00000000878156a0
---

# GE-S1-even: Equidistribution of both orientations

## Statement

For each metric and sequence in Theorem 1.1 the cumulative symmetrized probabilities tend weakly to Liouville probability. Descend the even part of each test along the line quotient.

For every continuous f on S_gM use f⁺(z)=(f(z)+f(−z))/2. Its line-space descendant has integral ∫f dm_g against Λ_g.

## Conventions

Let T_j>0 be marked unit-speed periods. Cumulative laws divide the sum of time integrals through j=N by ∑_{j≤N}T_j. The line space identifies v and −v. The line law Λ_g is the image of Liouville probability.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-line](GE-D1-line.md), [GE-D1-law](GE-D1-law.md), [GE-D1-sym](GE-D1-sym.md), [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Symmetrization replaces f by f⁺ on each orbit. The quotient property gives a continuous descended test, and flip invariance preserves the limiting integral.

Use [GE-T1.1](GE-T1.1.md) for this implication. The detailed argument is located at paper/sections/01-introduction.tex:83-91.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.symmetrizedOrbit_map` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:53` at `836d63c`.
- Adapt `GrassmannianEquidistribution.UnitTangent.line_eq_iff` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Lines.lean:58` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.line_eq_iff` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:82` at `836d63c`.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_7f92fae9ca38 | scope: statement | verdict: pass | campaign/reviews/main-lineapplications-statement-v1.md
