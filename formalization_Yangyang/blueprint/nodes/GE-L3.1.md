---
id: GE-L3.1
kind: lemma
status: scaffold
source: "§3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · overleaf/sections/03-conjugate-points.tex:3-9 · paper/sections/03-conjugate-points.tex:3-12 · paper/sections/03-conjugate-points.tex:14-66"
package: support
statement_inputs: [GE-D1-admissible, GE-D1-jacobi, GE-D1-flow, GE-D1-metric]
proof_inputs: [GE-S3-J, GE-S3-cover]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-L3.1: Lemma 3.1 · Support on conjugate directions

## Statement

For every $g\in\mathrm{Met}^\infty(M)$ and every $\mu\in\mathcal P_g$,
$$
  \{(x,v)\in S_gM : \gamma_{x,v}\text{ has conjugate points}\}
  \subseteq \mathrm{supp}\mu.
$$

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-jacobi](GE-D1-jacobi.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use [GE-S3-J](GE-S3-J.md), [GE-S3-cover](GE-S3-cover.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:14-66.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.lemma31` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Proof.lean:36` at `836d63c`.
- Adapt `ExternalInputs.support` from `formalization/ExternalInputs/SupportApplications.lean:33` at `836d63c`.

Registered scope of the proposed route includes `ExternalInputs.blpExpansion`, `ExternalInputs.blpSingularSupport`, `ExternalInputs.blpSmoothProjection`, `ExternalInputs.blpSzego`, `ExternalInputs.liouville`, `ExternalInputs.morseIndex`.

## Open issues

- [note] The Overleaf proof stops at line 63. Use the reference gap inequality and orientation descent.

## Review log
