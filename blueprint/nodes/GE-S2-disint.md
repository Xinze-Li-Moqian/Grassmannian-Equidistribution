---
id: GE-S2-disint
kind: step
status: statement-frozen
source: "§2 eq:disintegration (overleaf/sections/02-preliminaries.tex:9) · overleaf/sections/02-preliminaries.tex:5-16 · paper/sections/02-preliminaries.tex:106-117"
package: measures
statement_inputs: [GE-D1-admissible, GE-D1-angle, GE-D1-normal, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-reverse, GE-D1-area]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.disintegrationAdmissible
lean_module: GrassmannianYangyang.Frozen.Paper.Disintegration
lean_fingerprint: n1:00000000b6bf7458
---

# GE-S2-disint: Disintegration with antipodal conditionals

## Statement

Every admissible probability has probability conditionals supported on the corresponding fibres and invariant under reversal almost everywhere for area.

There is a measurable kernel x↦μ_x such that ∫F dμ=∫∫F(x,v)dμ_x(v)dA_g(x)/A_g for every bounded Borel F, with ι∗μ_x=μ_x for almost every x.

## Conventions

Identify Y=S_{g_*}M with S_gM by R_g(x,v)=(x,v/|v|_g). Write π for projection, ι for reversal, A_g for total area, m_g for Liouville probability and P_g for invariant, reversal-symmetric probabilities projecting to dA_g/A_g.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-angle](GE-D1-angle.md), [GE-D1-normal](GE-D1-normal.md).

## Proof

Outline. Disintegrate over π on compact metrizable spaces. Reversing the kernel gives another disintegration over the same marginal, so almost-everywhere uniqueness gives the symmetry.

The source argument is located at paper/sections/02-preliminaries.tex:106-117.

## Lean correspondence

Frozen candidate `GrassmannianYangyang.disintegrationAdmissible` in `GrassmannianYangyang.Frozen.Paper.Disintegration`. Strict library implementation exposing an existential Markov kernel over normalized area with integral disintegration, area-a.e. reversal invariance, and fibre/support concentration.

- Import `GrassmannianEquidistribution.SmoothMetric.disintegrate_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean:46` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.integral_disintegrate_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean:52` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.conditional_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean:61` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_96513bc5d4e0 | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch1.md
