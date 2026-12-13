---
id: GE-S5-prime
kind: step
status: scaffold
source: "§5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:62-95"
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

For g in the smooth interior all nearby returns have a real root of λ²−τλ+1 by the Green line. A prime unit multiplier forces τ²=4, contradicted by nearby small rotations with trace squared below four.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D2-return](GE-D2-return.md), [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use a real eigenline and determinant one to reduce the nonhyperbolic case to trace ±2. Perturb the fixed prime return in the smooth interior and contradict existence of a real eigenline.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.real_return_root` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Nondegenerate.lean:28` at `2341bde`.
- Import `GrassmannianEquidistribution.SmoothMetric.prime_hyperbolic` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Nondegenerate.lean:43` at `2341bde`.
- Import `GrassmannianEquidistribution.Planar.trace_sq_ne_four_of_small_rotations` from `formalization/GrassmannianEquidistribution/LinearAlgebra/Planar/Rotation.lean:17` at `2341bde`.

## Open issues

- [note] Project proof of the nondegeneracy clause replaces the Fermi argument. It requires perturbations in every smooth neighborhood.

## Review log
