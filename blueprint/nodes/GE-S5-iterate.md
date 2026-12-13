---
id: GE-S5-iterate
kind: step
status: scaffold
source: "Contreras–Mazzucchelli arXiv 2407.02995v2 App. A.1 p. 15 · Contreras–Paternain §4 Thm. 4.1 proof and Cor. 4.2 pp. 14–25 · Contreras §2 pp. 766–767 · replaces paper 5:62–95 (paper/sections/05-selection.tex:62-95)"
package: geodesics
statement_inputs: [GE-D2-return, GE-D1-region, GE-D1-metric]
proof_inputs: [GE-S5-prime, GE-X-symplecticReturn]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
---

# GE-S5-iterate: Nondegeneracy at every marked period

## Statement

For a metric in the smooth interior of the no-conjugate-points locus, write the given period as a positive multiple of its primitive period. Hyperbolicity passes to all powers and excludes multiplier one.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D2-return](GE-D2-return.md), [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use the prime hyperbolicity result and the return power formula. The reference proves the nondegeneracy conclusion by a different periodic-index argument.

## Lean correspondence

Owner-approved project route at `2341bde`. The Green line and fixed-orbit perturbation are non-paper inputs. This argument replaces paper 5:62–95. The alternative via GE-S5-Fermi, GE-S5-periodic and GE-L5.1 stays outside the chosen nondegeneracy proof.

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.hyperbolic_iterate_iff` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Iteration.lean:26` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.nondegenerate_of_interior` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Nondegenerate.lean:67` at `2341bde`.

## Open issues



## Review log
