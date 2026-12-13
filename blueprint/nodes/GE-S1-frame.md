---
id: GE-S1-frame
kind: step
status: scaffold
source: "§1 eq:liouville (overleaf/sections/01-introduction.tex:17) · overleaf/sections/01-introduction.tex:15-23 · paper/sections/01-introduction.tex:19-28"
package: main
statement_inputs: [GE-D1-line, GE-D1-law, GE-D1-angle, GE-D1-normal]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S1-frame: Frame independence and the half-circle formula

## Statement

Frame changes preserve the uniform directional law. Integrating a line test over a full turn equals its average over a half turn by π-periodicity.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-line](GE-D1-line.md), [GE-D1-law](GE-D1-law.md), [GE-D1-angle](GE-D1-angle.md), [GE-D1-normal](GE-D1-normal.md).

## Proof

Outline. The source argument is located at paper/sections/01-introduction.tex:19-28. Expansion is pending.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.UnitTangent.framedLaw_eq` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean:53` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.integral_liouville` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:77` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.line_reverse` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:89` at `836d63c`.

## Open issues



## Review log
