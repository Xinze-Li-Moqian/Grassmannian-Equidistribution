---
id: GE-S4-trackLimits
kind: step
status: audited
source: none
package: currents
statement_inputs: []
proof_inputs: [GE-S4-diskGeometry]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.trackLimits
lean_module: GrassmannianYangyang.Frozen.Paper.TrackLimits
provider_target: GrassmannianYangyang.Provider.trackLimits
provider_module: GrassmannianYangyang.Provider.Paper.TrackLimits
layer: paper
lean_fingerprint: n1:00000000a404ab6a
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S4-trackLimits: Ideal limits and full tracking of a quasi-geodesic in the Poincaré disk

## Statement

Fix a continuous real path c in the Poincaré disk, scale λ ≥ 1 and D ≥ 0, with |t−s|/λ ≤ d(c(s),c(t)) ≤ λ|t−s| for all s,t. Suppose every compact parameter interval [a,b] has a model unit-speed signed line from c(a) at time zero through c(b) at time d(c(a),c(b)), and that the two restricted images have matching points both ways at distance at most D. Then c has distinct ordered ideal limits. It is tracked in both directions with bound D by a full hyperbolic line with those ordered limits, and its positive and negative half-rays are each tracked with the same D by a comparison ray based at c(0) and with the corresponding limit.

## Conventions

Use the explicit Poincaré distance and the circle limits and signed time of GE-S4-track.

## Proof

Outline. Exhaust the two half-paths and the full path by compact intervals. Choose convergent subsequences of comparison directions, with a compact choice of centers for the whole line. Pass the exact matching bound to the limit and identify the ideal ends. This is the compactness argument in GE-S4-track Steps 4–6.

### Step 1: Describe recentered and reversed comparison lines

Justification: By [GE-S4-diskGeometry](GE-S4-diskGeometry.md), an isometric signed line through $a$ has its two half-rays given by the explicit based ray formula. Moving $a$ to zero by its Möbius map, both points at times $t$ and $-t$ for $t>0$ have radius $	anh(t/2)$. Their distance is $2t$. The disk distance formula forces equality in the Euclidean triangle inequality for their separation, hence their two directions are opposite. Thus every signed isometric line centered at a specified point is the model family with one circle direction. This applies after any recentering or time reversal of a given compact chord's full model line. The family depends jointly continuously on its center, direction and time.

### Step 2: Exhaust the two based half-paths

Justification: For the positive half-path take the compact chord for $[0,n]$. For the negative half-path take the chord for $[-n,0]$ and reverse time, starting from its endpoint over $c(0)$. In either case its length is at least $n/\lambda$. By Step 1 it is the initial segment of one based ray whose direction is on the compact unit circle. Extract a subsequence of those directions. Its limiting direction gives an auxiliary ray based at $c(0)$. For a fixed time $s\ge0$ on the lifted half-path, any matching comparison time is at most $D+\lambda s$, by the triangle inequality from the common start. For a fixed auxiliary time $t\ge0$, eventually the compact chords contain that time. A matching lifted time has bound $\lambda(D+t)$ by the lower quasigeodesic bound. In each case choose matches and extract a further subsequence of their parameters in the relevant compact interval. Continuity in center, direction and time passes the distance inequality to the limit with exactly $D$. This proves both matching inequalities along each based ray.

### Step 3: Exhaust the signed path with a compact set of centers

Justification: Apply the compact interval assertion on $[-n,n]$. On each corresponding comparison chord choose a point matched to $c(0)$ and center the signed parameter there with the original increasing direction. These centers lie in the closed disk ball of Poincaré radius $D$ about $c(0)$, compact by GE-S4-diskGeometry. The two available parameter lengths from each center are at least $n/\lambda-D$, by the lower path-distance bound between $c(0)$ and the two endpoints and its distance at most $D$ from the center. The centers and circle directions from Step 1 have a convergent subsequence. Its limiting signed line is given by the same continuous model family.

A matching signed comparison parameter for a fixed path time $s$ has absolute value at most $2D+\lambda|s|$, by comparing it with the chord center through $c(0)$ and $c(s)$. Conversely, a fixed comparison parameter $t$ eventually lies on all the centered chords in the subsequence. Its matches on the path have absolute parameter at most $\lambda(2D+|t|)$ by comparison with $c(0)$. For each test time choose a further subsequence of bounded matching parameters and apply joint continuity to obtain the corresponding match for the limiting line or the original path. The resulting bounds use exactly $D$.

### Step 4: Identify and distinguish the ideal limits

Justification: If $d(z,w)\le D$, the disk formula bounds their Euclidean separation by $\sinh(D/2)\sqrt{(1-|z|^2)(1-|w|^2)}$. This tends to zero when either point tends to the ideal circle. For path time $s\to\infty$ on either half-ray, a matched comparison time from Step 2 is at least $s/\lambda-D$, so the path half-ray tends to the corresponding comparison end. If the two ends agreed, the based auxiliary rays would be equal by GE-S4-diskGeometry. At arbitrarily large time $t$ on that ray take the two reverse matches from Step 2. Their nonnegative half-ray parameters are each at least $(t-D)/\lambda$. The distance between the corresponding positive and negative path points is at most $2D$. The lower quasigeodesic inequality bounds it below by the sum of the two parameters divided by $\lambda$, a contradiction for large $t$. Thus the path ends are distinct.

At either signed end of the comparison line from Step 3, reverse match points with comparison parameters tending to that end. The absolute path parameters tend to infinity, by the upper quasigeodesic bound and the bounded matching distance. A subsequence has fixed sign, so the path points tend to the corresponding ideal limit just proved. Euclidean closeness identifies the comparison end with that path limit. The signed line itself has two distinct ends, so the sets of ends agree. Reverse its time if necessary to obtain the prescribed past and future order. The two full-line matching inequalities are preserved, and the based half-rays of Step 2 already have the correct signs.

## Lean correspondence

The candidate fixes the explicit complex disk distance and the same signed-time conventions as GE-S4-track. The input compact chords use the Möbius line from the first point with a direction in the unit circle and with its terminal parameter equal to the endpoint distance. The conclusions give the ordered limits, whole-line matching and both based half-ray matches, with the original bound in every direction.

The provider uses a common ultrafilter refining the natural-number tail filter to take limits of the recentered chords and their compact matching parameters. Unit speed controls moving-time limits, which retain the original matching bound. The disk ray classification then gives the two ideal ends and fixes the orientation of the full line.

## Open issues

None.

## Review log
- 2026-12-13 | reviewer: ctx_57943116ca52 | scope: statement | verdict: pass | campaign/reviews/currents-disk-limits-and-boundary-statement-v1.md
- 2026-12-13 | reviewer: ctx_7d1b8f68b3f4 | scope: expansion | verdict: pass | campaign/reviews/currents-disk-tracking-exhaustion-expansion-v1.md
- 2026-12-14 | reviewer: ctx_2a059f5e8d0d | scope: acceptance | verdict: pass | campaign/reviews/currents-tracking-limits-acceptance-v1.md
