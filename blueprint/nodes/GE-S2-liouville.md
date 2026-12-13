---
id: GE-S2-liouville
kind: step
status: statement-frozen
source: "§2 lem:closed-graph (overleaf/sections/02-preliminaries.tex:23) · overleaf/sections/02-preliminaries.tex:29-33 · paper/sections/02-preliminaries.tex:11-13"
package: measures
statement_inputs: [GE-D1-admissible, GE-D1-liouville, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-X-liouville, GE-L2.2]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.liouvilleMemAdmissible
lean_module: GrassmannianYangyang.Frozen.Paper.LiouvilleAdmissible
lean_fingerprint: n1:0000000059e2c468
---

# GE-S2-liouville: Liouville membership without orientability

## Statement

Liouville probability belongs to the admissible fibre at each metric. On a nonorientable base apply invariance on the connected cover and push down.

For every smooth g, m_g∈P_g.

## Conventions

Identify Y=S_{g_*}M with S_gM by R_g(x,v)=(x,v/|v|_g). Write π for projection, ι for reversal, A_g for total area, m_g for Liouville probability and P_g for invariant, reversal-symmetric probabilities projecting to dA_g/A_g.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Uniform angle gives reversal symmetry and integrating the constant fibre test gives normalized area. Use the cited invariance on oriented M. Otherwise push invariant Liouville probability down the local isometry.

Use [GE-X-liouville](GE-X-liouville.md), [GE-L2.2](GE-L2.2.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:11-13.

## Lean correspondence

Frozen candidate `GrassmannianYangyang.liouvilleMemAdmissible` in `GrassmannianYangyang.Frozen.Paper.LiouvilleAdmissible`. Relative to registered literature inputs (`GE-X-liouville`) and `GE-L2.2`.

- Import `GrassmannianEquidistribution.SmoothMetric.liouville_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Invariance.lean:37` at `836d63c`.
- Adapt `ExternalInputs.liouville_mem` from `formalization/ExternalInputs/SupportApplications.lean:29` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_96513bc5d4e0 | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch1.md
