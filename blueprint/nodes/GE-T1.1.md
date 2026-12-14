---
id: GE-T1.1
kind: theorem
status: accepted
source: "§1 thm:main (overleaf/sections/01-introduction.tex:28) · overleaf/sections/01-introduction.tex:28-43 · paper/sections/01-introduction.tex:30-45 · paper/sections/06-conclusion.tex:18-46"
package: main
statement_inputs: [GE-D1-metric, GE-D1-flow, GE-D1-orbit, GE-D1-projected, GE-D1-line, GE-D1-law, GE-D1-lines, GE-D1-liouville, GE-D1-sphere]
proof_inputs: [GE-S6-C, GE-S6-O, GE-S6-glue, GE-S6-dense, GE-S1-curves, GE-S2-closed, GE-D1-region]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.theorem11
lean_module: GrassmannianYangyang.Frozen.Paper.Theorem11
lean_fingerprint: n1:000000003c2782d0
provider_target: GrassmannianYangyang.Provider.theorem11
provider_module: GrassmannianYangyang.Provider.Paper.Theorem11
layer: paper
expansion_chronology_waiver: "orca item 5 event e631"
---

# GE-T1.1: Theorem 1.1 · Grassmannian equidistribution

## Statement

Let $M$ be a closed connected smooth surface, possibly nonorientable.
There exists a residual subset $\mathcal R\subset\mathrm{Met}^\infty(M)$
such that for every $g\in\mathcal R$ there is a sequence of nonconstant
closed $g$-geodesics $\{\gamma_j\}_{j\ge1}$ satisfying
$$
 \lim_{N\to\infty}
 \frac{\displaystyle\sum_{j=1}^N\int_0^{\ell_g(\gamma_j)}
   H\bigl(\gamma_j(s),[\dot\gamma_j(s)]\bigr)\,ds}
      {\displaystyle\sum_{j=1}^N\ell_g(\gamma_j)}
 =\int_{G_1(M)}H\,d\Lambda_{g}
 \qquad \text{for every } H\in C(G_1(M)).
$$
Here each geodesic is parametrized by $g$-arclength. In particular,
the tangent-line lifts of closed geodesics are dense in $G_1(M)$.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. No orientability hypothesis. Residual means a meagre complement in the indicated smooth metric space. Use real continuous tests, or equivalently their complexifications by real and imaginary parts. All marked periods are positive, with full multiplicity. A single sequence for each good metric works simultaneously for every test. Repetition and self-intersection are allowed. Identify the first N terms with range (n+1), N=n+1.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-line](GE-D1-line.md), [GE-D1-law](GE-D1-law.md), [GE-D1-lines](GE-D1-lines.md), [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Glue the two relative residual events for cumulative line equidistribution. Apply the density implication to the sequence supplied by the resulting event, then interpret its marked orbits as arclength curves.

### Step 1: The same property holds residually on both open regions

Justification: In the smooth metric space let $N$ be the set of metrics without conjugate points. By [GE-S2-closed](GE-S2-closed.md), $N$ is closed. Write $P(g)$ for the existence of a sequence of marked orbits for $g$ whose cumulative averages under the tangent-line projection converge to the line probability for every continuous real test. By [GE-S6-C](GE-S6-C.md), $P(g)$ holds residually in the subtype $N^c$. By [GE-S6-O](GE-S6-O.md), it holds residually in the subtype $\operatorname{int} N$. In both applications the metric in $P$ is the underlying ambient metric of the subtype element.

### Step 2: Residually many metrics have one sequence with both conclusions

Justification: Apply [GE-S6-glue](GE-S6-glue.md) to the closed set $N$ and the predicate $P$ of Step 1. Its two relative hypotheses are precisely the events from that step, so $P$ holds residually in the ambient space. For each metric in this event choose a witness $\gamma$ and its cumulative limit. By [GE-S6-dense](GE-S6-dense.md) this very limit implies density of the union of the projected flow orbits of $\gamma_j$. Pair the limit with this density statement before returning the witness. This implication preserves the residual event and the choice is independent of the test.

### Step 3: The marked sequence gives the displayed arclength averages

Justification: Apply the forward direction of [GE-S1-curves](GE-S1-curves.md) to each marked orbit. Its base path $c_j$ is a unit-speed closed geodesic of length equal to the positive marked period $T_j$, and the flow trajectory is exactly its velocity lift. Hence the line projection at time $s$ equals $(c_j(s),[\dot c_j(s)])$. Substituting pointwise in each test integral over $[0,T_j]$ gives the numerator term in the statement, and summing $T_j$ gives its denominator with all multiplicities. The same pointwise identity identifies the dense union from Step 2 with the tangent-line lifts of these curves.

## Lean correspondence

Project representation. The metric fixes a projective frame model for the bundle of unoriented lines. The identification with the metric-independent bundle sends each line to itself in its tangent space. Projective changes of frame give continuous inverse maps in local trivializations. Transport the tests and pushforward law by this identification.

Frozen `GrassmannianYangyang.theorem11` in `GrassmannianYangyang.Frozen.Paper.Theorem11`. Source statement adapted from the conclusion alone. The trajectory form retains the full arclength period, with the curve conversion supplied by `closedGeodesicOrbits` in GE-S1-curves. The provider proves Steps 1 and 2. Step 3 interprets the frozen trajectory statement in the paper’s notation. Project strengthening of the density clause specifies the same witnessing sequence.

- Adapt `GrassmannianEquidistribution.surface_main_reduction` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Surfaces.lean:33` at `836d63c`.
- Adapt `GrassmannianEquidistribution.arclength_conclusion` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Surfaces.lean:51` at `836d63c`.
- Adapt `ExternalInputs.main_of_individual` from `formalization/ExternalInputs/DensityApplications.lean:93` at `836d63c`.

## Open issues

- [note] The existing reduction still assumes individual convergence on O. Its witness gives the displayed arclength statement via the trajectory bridge.

## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
- 2026-12-13 | reviewer: ctx_efad070460ee | scope: expansion | verdict: pass | campaign/reviews/main-theorem11-expansion-v1.md
- 2026-12-14 | reviewer: ctx_22338e2da3ee | scope: acceptance | verdict: pass | campaign/reviews/lead1-theorem11-acceptance-v1.md
