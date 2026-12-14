---
id: GE-S4-track
kind: step
status: statement-frozen
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:65-71 · paper/sections/04-currents.tex:78-85"
package: currents
statement_inputs: [GE-D1-region, GE-D4-current, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S4-min, GE-S4-hyp, GE-X-morseTracking]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
lean_target: GrassmannianYangyang.uniformHyperbolicTracking
lean_module: GrassmannianYangyang.Frozen.Paper.UniformHyperbolicTracking
lean_fingerprint: n1:0000000003eb1283
---

# GE-S4-track: Uniform tracking and ideal endpoints

## Statement

For smoothly converging metrics and their limit all in the no-conjugate-points locus, the metrics have common comparison bounds. Every lifted geodesic is a uniform quasigeodesic with distinct ideal endpoints and bounded Hausdorff distance to its hyperbolic line. Rays track with a common bound.

There exist λ≥1 and D<∞ common to the sequence and limit so that hyperbolic distance between points at times s,t lies between |s−t|/λ and λ|s−t|, and tracking is within D in both directions.

## Conventions

Parametrize each lifted geodesic by its own unit speed. Take D=92λ²δ for a common Gromov-product hyperbolicity constant δ of the fixed plane. Compare a ray with the hyperbolic ray based at the same point.

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D1-region](GE-D1-region.md), [GE-D4-current](GE-D4-current.md).

## Proof

Outline. Apply the segment bound on [0,n] and [−n,n]. Center the chords in the second case within D of γ(0), so both ends recede at least n/λ−D. Extract locally convergent unit-speed chords by compactness of the possible central vectors. For a point in a bounded ball both possible matching parameters stay bounded by the lower distance estimates. Subsequence limits therefore preserve both bounds. The two half-ray limits cannot have the same endpoint since matching points far along a common ray would have distance at most 2D while their parameter separation tends to infinity. The full limiting line has those two ends by bounded distance and convergence in the disk compactification.

Reference argument (paper/sections/04-currents.tex:78–89).

~~~tex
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

Compactness and smooth convergence give one bilipschitz bound relative to GE-S4-hyp. By GE-S4-min each lifted segment meets GE-X-morseTracking with C = 0. Exhaust rays and lines, extracting convergent hyperbolic segments by properness. Both Hausdorff bounds survive on compact sets. Opposite ends are distinct by the lower quasigeodesic inequality.

## Lean correspondence

Candidate `GrassmannianYangyang.uniformHyperbolicTracking` uses a fixed auxiliary disk isometry with Poincaré distance. One common constant gives the quasigeodesic inequalities for the limit metric and the sequence. A common Gromov-product hyperbolicity constant gives the bound `92λ²δ`. The full line and each half-line are within that bound in both directions from their hyperbolic counterparts, with the rays based at the common initial point and the two ordered endpoint limits distinct.

## Open issues

Only the compact-segment Morse theorem is external here. Exhaustion and endpoint uniqueness are internal.

## Review log
- 2026-12-13 | reviewer: ctx_db0dc52b99e9 | scope: statement | verdict: pass | campaign/reviews/currents-lifted-endpoints-statement-v1.md
