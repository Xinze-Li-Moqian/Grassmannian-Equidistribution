---
id: GE-L2.1
kind: lemma
status: statement-frozen
source: "§2 lem:closed-graph (overleaf/sections/02-preliminaries.tex:23) · overleaf/sections/02-preliminaries.tex:23-33 · paper/sections/02-preliminaries.tex:4-24"
package: measures
statement_inputs: [GE-D1-admissible, GE-D1-liouville, GE-D2-radial, GE-D1-flow, GE-D1-base, GE-D1-reverse, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S2-weak, GE-S2-cont, GE-S2-graph, GE-S2-liouville]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.lemma21WeakLimitsClosedGraph
lean_module: GrassmannianYangyang.Frozen.Paper.Lemma21
lean_fingerprint: n1:00000000033cdda3
---

# GE-L2.1: Lemma 2.1 · Weak limits and closed graph

## Statement

Suppose $g_j\to g$ smoothly and finite measures $\nu_j$ on $S_{g_j}M$
converge weakly to $\nu$. Then $\pi_*\nu_j\rightharpoonup\pi_*\nu$.
Flow invariance in Overleaf §1 means $(\varphi^{g_j}_t)_*\nu_j=\nu_j$ for all $t\in\mathbb R$ with limit identity $(\varphi^g_t)_*\nu=\nu$.
This property and reversal invariance both pass to the limit.

The probability $\mathfrak{m}_{g}$ depends weakly continuously on $g$.
Each $\mathcal P_g$ is a compact subset of $\mathrm{Prob}(Y)$ containing
$\mathfrak{m}_{g}$, and $g\mapsto\mathcal P_g$ has closed graph.
In particular, if $\nu_j\in\mathcal P_{g_j}$, then $\nu\in\mathcal P_g$.

## Conventions

Identify Y=S_{g_*}M with S_gM by R_g(x,v)=(x,v/|v|_g). Write π for projection, ι for reversal, A_g for total area, m_g for Liouville probability and P_g for invariant, reversal-symmetric probabilities projecting to dA_g/A_g.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D2-radial](GE-D2-radial.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-base](GE-D1-base.md), [GE-D1-reverse](GE-D1-reverse.md).

## Proof

Outline. Pass each symmetry and the marginal separately to the limit, then use compactness of Prob(Y) and Liouville membership for nonempty compact fibres.

Use [GE-S2-weak](GE-S2-weak.md), [GE-S2-cont](GE-S2-cont.md), [GE-S2-graph](GE-S2-graph.md), [GE-S2-liouville](GE-S2-liouville.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:4-24.

## Lean correspondence

Frozen candidate `GrassmannianYangyang.lemma21WeakLimitsClosedGraph` in `GrassmannianYangyang.Frozen.Paper.Lemma21`. Relative to registered literature inputs (`GE-X-liouville`, via `GE-S2-liouville`). Combines weak limits of invariant finite measures, weak continuity of radial Liouville probability, compactness and Liouville membership of every reference admissible fibre, and closedness of the admissible graph.

- Import `GrassmannianEquidistribution.weak_limits_invariant` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Proof.lean:27` at `836d63c`.
- Import `GrassmannianEquidistribution.admissible_closed_graph` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Proof.lean:43` at `836d63c`.
- Import `GrassmannianEquidistribution.isCompact_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Proof.lean:63` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.liouville_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Invariance.lean:37` at `836d63c`.

## Open issues

- [note] The membership clause needs PSU invariance, even though compactness and closed graph are strict.

## Review log
- 2026-12-13 | reviewer: ctx_96513bc5d4e0 | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch1.md
