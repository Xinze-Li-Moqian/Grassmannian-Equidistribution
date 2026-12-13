---
id: GE-S3-gap
kind: step
status: scaffold
source: "§3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · overleaf/sections/03-conjugate-points.tex:24-44 · paper/sections/03-conjugate-points.tex:22-48"
package: support
statement_inputs: [GE-D2-mode, GE-D1-admissible]
proof_inputs: [GE-S2-disint, GE-L2.7]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-gap: Boundary value on a support gap

## Statement

On a product gap the conditionals give the angular interval zero mass almost everywhere. Away from its ends the Abel integral identifies F with the integral of i cot((θ−φ)/2), with vertical derivative obtained under the integral.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-mode](GE-D2-mode.md), [GE-D1-admissible](GE-D1-admissible.md).

## Proof

Outline. Use GE-S2-disint to discard the null set of basepoints. GE-L2.7 gives the Abel integral and uniform convergence of the kernel and its first angular derivative on every compact subarc of the gap. Pass to the distributional limit and differentiate under the integral.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Surface.pairing_on_gap` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Pairing.lean:99` at `836d63c`.
- Import `GrassmannianEquidistribution.angularIntegral_distribution_eq` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/BoundaryValue.lean:104` at `836d63c`.
- Import `GrassmannianEquidistribution.Surface.derivative_pairing_on_gap` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/FiberIntegration.lean:76` at `836d63c`.

## Open issues

- [note] Use test-pairing convergence and the first derivative directly. The all-orders formulation of Lemma 2.7 is a separate target.

## Review log
