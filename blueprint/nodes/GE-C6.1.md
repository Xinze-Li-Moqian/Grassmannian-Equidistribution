---
id: GE-C6.1
kind: corollary
status: accepted
source: "§6 cor:sphere (overleaf/sections/06-conclusion.tex:9) · overleaf/sections/06-conclusion.tex:9-13 · paper/sections/06-conclusion.tex:108-128"
package: special
statement_inputs: [GE-D1-metric, GE-D1-flow, GE-D1-orbit, GE-D1-projected, GE-D1-line, GE-D1-law, GE-D1-base, GE-D1-normal, GE-D4-chi, GE-D1-sphere, GE-D1-lines]
proof_inputs: [GE-S6-sphere, GE-S3-project, GE-D1-liouville, GE-D1-reverse, GE-D1-sym]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.sphereImplication
lean_module: GrassmannianYangyang.Frozen.Paper.SphereImplication
lean_fingerprint: n1:000000006452d803
provider_target: GrassmannianYangyang.Provider.sphereImplication
provider_module: GrassmannianYangyang.Provider.Paper.SphereImplication
layer: paper
---

# GE-C6.1: Corollary 6.1 · Sphere and projective plane

## Statement

For every smooth metric on $S^2$ or $\mathbb{RP}^2$, every
base-equidistributed sequence of closed geodesics is
Grassmannian-equidistributed.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-line](GE-D1-line.md), [GE-D1-law](GE-D1-law.md), [GE-D1-base](GE-D1-base.md), [GE-D1-normal](GE-D1-normal.md).

## Proof

Outline. Apply the uniqueness implication to the same sequence of marked orbits (paper/sections/06-conclusion.tex:108–128). The projection argument of GrassmannianEquidistribution.projectedEquidistributed_of_unique_admissible is supplied here by GE-S3-project.

### Step 1: Obtain uniqueness at the supplied metric

Justification: Apply [GE-S6-sphere](GE-S6-sphere.md) to $g$ and the positive Euler characteristic hypothesis. This gives equality of the admissible set with the singleton Liouville probability on the original surface, including the nonorientable case.

### Step 2: Select the line-space conclusion

Justification: Fix an arbitrary sequence $a$ and its base equidistribution proof. Supply the equality of Step 1, $a$ and that proof to [GE-S3-project](GE-S3-project.md). The second conjunct is exactly projected equidistribution along the line projection against line probability. It retains the original order and every marked period. Universal introduction on the sequence and implication give the assertion.

## Lean correspondence

`GrassmannianYangyang.Provider.sphereImplication` applies the frozen sphere uniqueness theorem and projects the second conjunct of `GrassmannianYangyang.projectUnique` for the same marked sequence and base convergence proof.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_9540dcaf6b52 | scope: statement | verdict: pass | campaign/reviews/special-rigidity-statement-v1.md
- 2026-12-14 | reviewer: ctx_c4b234c90d73 | scope: acceptance | verdict: pass | campaign/reviews/special-sphere-implication-acceptance-v1.md
