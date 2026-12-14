---
id: GE-S1-frame
kind: step
status: statement-frozen
source: "§1 eq:liouville (overleaf/sections/01-introduction.tex:17) · overleaf/sections/01-introduction.tex:15-23 · paper/sections/01-introduction.tex:19-28"
package: main
statement_inputs: [GE-D1-line, GE-D1-law, GE-D1-angle, GE-D1-normal, GE-D1-sphere, GE-D1-lines, GE-D1-metric, GE-D1-base]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.halfTurn
lean_module: GrassmannianYangyang.Frozen.Paper.HalfTurn
lean_fingerprint: n1:00000000386caa61
---

# GE-S1-frame: Frame independence and the half-circle formula

## Statement

Frame changes preserve the uniform directional law. Integrating a line test over a full turn equals its average over a half turn by π-periodicity.

In any orthonormal frame the fibre measure is dθ/π modulo π, integrated over dA_g/A_g. Every nonempty open subset has positive mass.

## Conventions

Let T_j>0 be marked unit-speed periods. Cumulative laws divide the sum of time integrals through j=N by ∑_{j≤N}T_j. The line space identifies v and −v. The line law Λ_g is the image of Liouville probability.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-line](GE-D1-line.md), [GE-D1-law](GE-D1-law.md), [GE-D1-angle](GE-D1-angle.md), [GE-D1-normal](GE-D1-normal.md).

## Proof

Outline. Frame transitions act by angle translations or reflected translations. A nonempty open set contains a product of an open base patch and an angular interval of positive length.

The source argument is located at paper/sections/01-introduction.tex:19-28.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.UnitTangent.framedLaw_eq` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean:53` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.integral_liouville` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:77` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.line_reverse` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:89` at `836d63c`.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_7f92fae9ca38 | scope: statement | verdict: pass | campaign/reviews/main-lineapplications-statement-v1.md
