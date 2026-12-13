---
id: GE-S5-prime
kind: step
status: scaffold
source: "Contreras–Mazzucchelli arXiv 2407.02995v2 App. A.1 p. 15 · Contreras–Paternain §4 Thm. 4.1 proof and Cor. 4.2 pp. 14–25 · Contreras §2 pp. 766–767 · replaces paper 5:62–95 (paper/sections/05-selection.tex:62-95)"
package: geodesics
statement_inputs: [GE-D2-return, GE-D1-region, GE-D1-metric]
proof_inputs: [GE-X-symplecticReturn, GE-X-greenLine, GE-X-primeReturnPerturbation]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
---

# GE-S5-prime: Robust real spectrum implies prime hyperbolicity

## Statement

For g in the smooth interior all nearby returns have a real root of λ²−τλ+1 by the Green line. A prime multiplier of modulus one forces τ²=4, contradicted by nearby small rotations with trace squared below four.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D2-return](GE-D2-return.md), [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use a real eigenline and determinant one to reduce the nonhyperbolic case to trace ±2. Perturb the fixed prime return in the smooth interior and contradict existence of a real eigenline.

## Lean correspondence

Owner-approved project route at `2341bde`. The Green line and fixed-orbit perturbation are non-paper inputs. This argument replaces paper 5:62–95. The alternative via GE-S5-Fermi, GE-S5-periodic and GE-L5.1 stays outside the chosen nondegeneracy proof.

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.real_return_root` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Nondegenerate.lean:28` at `2341bde`.
- Import `GrassmannianEquidistribution.SmoothMetric.prime_hyperbolic` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Nondegenerate.lean:43` at `2341bde`.
- Import `GrassmannianEquidistribution.Planar.trace_sq_ne_four_of_small_rotations` from `formalization/GrassmannianEquidistribution/LinearAlgebra/Planar/Rotation.lean:17` at `2341bde`.

## Open issues

- [note] Project proof of the nondegeneracy clause replaces the Fermi argument. It requires perturbations in every smooth neighborhood.

## Review log
