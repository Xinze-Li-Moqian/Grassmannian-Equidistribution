---
id: GE-S3-scale
kind: step
status: scaffold
source: "§3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:183-197"
package: cycles
statement_inputs: [GE-D2-jet]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-scale: Cubic normal form and rescaling

## Statement

For nonzero twist b the map on a fixed positive s-annulus in z=√(2s/q) exp(iθ) is (θ+α+bs/q,s) up to a C¹ error O(q^(-3/2)), uniformly on the annulus.

## Conventions

Work on a symplectic transverse disk in cubic normal coordinates. Require every prefix to stay in the chart and nondegeneracy at the closing iterate.

See [GE-D2-jet](GE-D2-jet.md).

## Proof

Outline. The source argument is located at paper/sections/02-preliminaries.tex:183-197. Expansion is pending.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.scaled_tangent_error` from `formalization/GrassmannianEquidistribution/Dynamics/Iteration/Rescaling.lean:48` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Elliptic.rescaled_twist` from `formalization/GrassmannianEquidistribution/Dynamics/Iteration/Twist.lean:64` at `836d63c`.

## Open issues

- [doubt] The library uses a flat third jet and rescaled tangent error. The explicit fourth-order rate belongs to the smooth paper formulation.

## Review log
