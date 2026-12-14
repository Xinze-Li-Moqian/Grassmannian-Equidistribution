---
id: GE-S3-hit
kind: step
status: statement-frozen
source: "§3 cor:negative (overleaf/sections/03-conjugate-points.tex:67) · paper/sections/03-conjugate-points.tex:74-80"
package: support
statement_inputs: [GE-D1-orbit, GE-D2-index, GE-D1-sym, GE-D1-jacobi, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-flow, GE-D1-reverse]
proof_inputs: [GE-L2.3]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.conjugateHit
lean_module: GrassmannianYangyang.Frozen.Paper.ConjugateHit
lean_fingerprint: n1:0000000008adf1ed
---

# GE-S3-hit: A closed orbit meets the conjugate set

## Statement

If the support of a cluster of cumulative probabilities meets the open invariant reversal-stable conjugate set, some orbit in the sequence meets it.

More precisely the sequence consists of marked orbits at a fixed metric, and the cluster is a weak subsequential limit of their cumulative symmetrized time laws.

## Conventions

Let μ∈P_g be an invariant, reversal-symmetric probability projecting to normalized area. In oriented charts F has constant coefficient 1 and positive coefficients twice those of μ, with no negative modes. Support is closed support in S_gM.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-orbit](GE-D1-orbit.md), [GE-D2-index](GE-D2-index.md).

## Proof

Outline. An open set meeting the limiting support has positive limiting mass, hence positive mass for some finite average by the open-set inequality. Positive periods give a contributing summand. Reversal stability brings a hit on the reverse traversal to the original orbit, and invariance brings it to the mark (paper/sections/03-conjugate-points.tex:74–80).

Reference argument (paper/sections/03-conjugate-points.tex:74–80).

~~~tex
Otherwise the length-weighted averages of the probabilities
\eqref{eq:orbital} are supported on the closed set of directions
without conjugate points. A weak subsequential limit has the same
support restriction. It is invariant under the flow and reversal
and projects to normalized area, contradicting Lemma~\ref{lem:support}
since $g\in\mathcal C$.
~~~

Use [GE-L2.3](GE-L2.3.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:74-80.

## Lean correspondence

Apply `orbit_hits_open_of_cluster_support` directly after converting the subsequence to a `MapClusterPt`. Adapt the final step of `corollary32_of_support`. Its existence argument uses base equidistribution and support inclusion, while the frozen target takes the cluster and support witness directly.

- Import `GrassmannianEquidistribution.orbit_hits_open_of_cluster_support` from `formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Limits.lean:30` at `836d63c`.
- Adapt `GrassmannianEquidistribution.corollary32_of_support` from `formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Proof.lean:35` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_c12f887f4da6 | scope: statement | verdict: pass | campaign/reviews/support-first-statement-v1.md
