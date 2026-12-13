---
id: GE-S3-hit
kind: step
status: scaffold
source: "§3 cor:negative (overleaf/sections/03-conjugate-points.tex:67) · paper/sections/03-conjugate-points.tex:74-81"
package: support
statement_inputs: [GE-D1-orbit, GE-D2-index]
proof_inputs: [GE-L2.3]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-hit: A closed orbit meets the conjugate set

## Statement

If the support of a cluster of cumulative probabilities meets the open invariant reversal-stable conjugate set, some orbit in the sequence meets it.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-orbit](GE-D1-orbit.md), [GE-D2-index](GE-D2-index.md).

## Proof

Outline. Use [GE-L2.3](GE-L2.3.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:74-81.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.orbit_hits_open_of_cluster_support` from `formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Limits.lean:30` at `836d63c`.
- Import `GrassmannianEquidistribution.corollary32_of_support` from `formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Proof.lean:35` at `836d63c`.

## Open issues



## Review log
