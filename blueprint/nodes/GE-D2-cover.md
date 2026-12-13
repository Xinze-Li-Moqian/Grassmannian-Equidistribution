---
id: GE-D2-cover
kind: definition
status: statement-specified
source: "§2 lem:orientation-lift (overleaf/sections/02-preliminaries.tex:36) · overleaf/sections/02-preliminaries.tex:36-59 · paper/sections/02-preliminaries.tex:26-38"
package: measures
statement_inputs: [GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-D2-cover: Prescribed orientation cover

## Statement

Use the connected orientation double cover for nonorientable M, its deck involution, the pullback metric and induced tangent projection Π.

For nonorientable M set ĝ=p* g, Π(x̂,v̂)=(p(x̂),dp v̂) and define the lift of μ by ∫F dμ̂=∫(½ ∑_{Πŵ=w} F(ŵ)) dμ(w) for every continuous F.

## Conventions

Identify Y=S_{g_*}M with S_gM by R_g(x,v)=(x,v/|v|_g). Write π for projection, ι for reversal, A_g for total area, m_g for Liouville probability and P_g for invariant, reversal-symmetric probabilities projecting to dA_g/A_g.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-sphere](GE-D1-sphere.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

- Import `GrassmannianEquidistribution.OrientationLift.sphereProjection` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:103` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.metric` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:79` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.deck` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:31` at `836d63c`.

## Open issues



## Review log
