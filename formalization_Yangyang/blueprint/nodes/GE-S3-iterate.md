---
id: GE-S3-iterate
kind: step
status: scaffold
source: "§3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:199-213"
package: cycles
statement_inputs: [GE-D2-jet]
proof_inputs: [GE-S3-scale]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-iterate: Uniform control of all prefixes

## Statement

From s∈[π/abs(b),5π/abs(b)] all prefixes up to q stay in a larger compact annulus. The q-step map differs in C¹ from (θ+qα+bs,s) by O(q^(-1/2)) for large q.

## Conventions

Work on a symplectic transverse disk in cubic normal coordinates. Require every prefix to stay in the chart and nondegeneracy at the closing iterate.

See [GE-D2-jet](GE-D2-jet.md).

## Proof

Outline. Use [GE-S3-scale](GE-S3-scale.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:199-213.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.Elliptic.twist_estimate` from `formalization/GrassmannianEquidistribution/Dynamics/Iteration/TwistEstimate.lean:52` at `836d63c`.
- Adapt `GrassmannianEquidistribution.uniform_iteration` from `formalization/GrassmannianEquidistribution/Dynamics/Iteration/Uniform.lean:20` at `836d63c`.

## Open issues

- [doubt] The library proves sufficient uniform convergence via tangent steps, without requiring this particular rate.

## Review log
