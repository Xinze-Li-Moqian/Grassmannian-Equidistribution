---
id: GE-S4-end
kind: step
status: statement-frozen
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:74-89"
package: currents
statement_inputs: [GE-D4-current, GE-D2-radial, GE-D1-region, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S4-track]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.jointEndpointContinuity
lean_module: GrassmannianYangyang.Frozen.Paper.JointEndpointContinuity
lean_fingerprint: n1:000000004da5250e
---

# GE-S4-end: Joint endpoint continuity

## Statement

For hⱼ→h smoothly in N and vⱼ→v radially, both ordered endpoints converge. Compactness gives subsequential endpoints and bounded parameters transfer the tracking estimate to the limit.

This is joint continuity into the ordered distinct boundary pairs for all h∈N and lifted initial unit vectors v.

## Conventions

Use the same auxiliary disk for all metrics. The ordered ends are the limits at −∞ and +∞ respectively. Normalize a lifted initial vector to hⱼ-unit length by a positive radial factor at the lifted base point. On each [−R,R], smooth convergence of metrics gives convergence of geodesic sprays on compact sets. Continuous dependence along the limiting compact orbit segment gives uniform convergence of the lifted paths there. This supplies the compact-open hypothesis of the endpoint argument (paper/sections/04-currents.tex:73–89).

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-current](GE-D4-current.md), [GE-D2-radial](GE-D2-radial.md), [GE-D1-region](GE-D1-region.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:75–89).

~~~tex
\emph{The ordered endpoints $(v_h^-,v_h^+)$ of the lifted
$h$-geodesic through $v$ depend jointly continuously on $h$ and $v$
for $h\in\mathcal N$, using radial identification.}
To prove this, take $h_j\to h$ smoothly and $v_j\to v$. The comparison
constants are uniform. The Morse lemma \cite[Theorem~1.1]{Morse},
applied to segments and then by exhaustion to rays, gives a common
tracking bound for the forward rays and the hyperbolic rays from
the same initial points to $v_{j,h_j}^+$. Along a subsequence on
which these endpoints converge, the hyperbolic rays converge locally
to the ray toward the limiting endpoint. The original rays converge
on compact time intervals by the geodesic equation. The tracking
bound passes to the limit, since points within bounded distance of
a bounded segment have bounded parameters on either ray by uniform
metric comparison and minimization. Thus the limiting endpoint is
$v_h^+$. The backward rays give $v_h^-$.
~~~

Use [GE-S4-track](GE-S4-track.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:74-89.

## Lean correspondence

Candidate `GrassmannianYangyang.jointEndpointContinuity` uses the subspace of metric, lifted footpoint and radially identified initial vector triples satisfying the incidence and no-conjugate-points conditions. It gives a single continuous map into ordered distinct circle pairs. The values are identified by the past and future limits of the lifted flow line through each initial condition.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_db0dc52b99e9 | scope: statement | verdict: pass | campaign/reviews/currents-lifted-endpoints-statement-v1.md
