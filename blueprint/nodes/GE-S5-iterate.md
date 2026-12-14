---
id: GE-S5-iterate
kind: step
status: statement-frozen
source: "Contreras–Mazzucchelli arXiv 2407.02995v2 App. A.1 p. 15 · Contreras–Paternain §4 Thm. 4.1 proof and Cor. 4.2 pp. 14–25 · Contreras §2 pp. 766–767 · replaces paper 5:62–95 (paper/sections/05-selection.tex:62-95)"
package: geodesics
statement_inputs: [GE-D2-return, GE-D1-region, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-S5-prime, GE-X-symplecticReturn]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.iterateHyperbolic
lean_module: GrassmannianYangyang.Frozen.Paper.IterateHyperbolic
lean_fingerprint: n1:00000000d9ce9069
---

# GE-S5-iterate: Nondegeneracy at every marked period

## Statement

For a metric in the smooth interior of the no-conjugate-points locus, write the given period as a positive multiple of its primitive period. Hyperbolicity passes to all powers and excludes multiplier one.

Thus for each z and marked T=nT₀, n≥1, the transverse derivative has no eigenvalue of modulus one.

## Conventions

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. This project generalization of the Section 5 argument requires no Euler characteristic bound. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D2-return](GE-D2-return.md), [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. The period subgroup is closed and discrete by a flow box. Compose the prime section germ n times. Its derivative is the nth power, with eigenvalues λⁿ of modulus different from one.

Use the prime hyperbolicity result and the return power formula. The reference proves the nondegeneracy conclusion by a different periodic-index argument.

## Lean correspondence

Owner-approved project route at `2341bde`. The Green line and fixed-orbit perturbation are non-paper inputs. This argument replaces paper 5:62–95. The alternative via GE-S5-Fermi, GE-S5-periodic and GE-L5.1 stays outside the chosen nondegeneracy proof.

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.hyperbolic_iterate_iff` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Iteration.lean:26` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.nondegenerate_of_interior` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Nondegenerate.lean:67` at `2341bde`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_a222261f9c01 | scope: statement | verdict: fail | campaign/reviews/geodesics-bridges-statement-v1.md
- 2026-12-13 | reviewer: ctx_43b2811bf0ac | scope: statement | verdict: pass | campaign/reviews/geodesics-returns-statement-v2.md
