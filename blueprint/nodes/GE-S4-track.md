---
id: GE-S4-track
kind: step
status: audited
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:65-71 · paper/sections/04-currents.tex:78-85"
package: currents
statement_inputs: [GE-D1-region, GE-D4-current, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S4-min, GE-X-morseTracking, GE-S4-coverComparison, GE-S4-diskGeometry, GE-S4-trackLimits]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
lean_target: GrassmannianYangyang.uniformHyperbolicTracking
lean_module: GrassmannianYangyang.Frozen.Paper.UniformHyperbolicTracking
provider_target: GrassmannianYangyang.Provider.uniformHyperbolicTracking
provider_module: GrassmannianYangyang.Provider.Paper.UniformHyperbolicTracking
layer: paper
lean_fingerprint: n1:0000000003eb1283
audited_by: 20261215T0519Z-ddfa5701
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

Outline. Obtain the common metric comparison and a Gromov-product constant for the fixed disk. Apply the compact-segment Morse bound in that disk. Use explicit hyperbolic geodesics to exhaust both rays and the whole line, then identify their ordered ideal ends (paper/sections/04-currents.tex:65–85).

### Step 1: Obtain a single comparison factor for the family

Justification: The sequence together with its limit is compact in the smooth metric topology. On its product with the compact auxiliary unit sphere bundle, evaluation of the squared norm in the varying metric is continuous and strictly positive. Its minimum $m$ and maximum $M_0$ satisfy $0<m\le M_0<\infty$. Homogeneity extends the square-root bounds to all tangent vectors. Set $\lambda=\max(1,\sqrt{M_0},1/\sqrt m)$. Pullback by the common covering preserves both norm comparisons. Integrating speeds and taking infima of path lengths gives the two Lipschitz bounds with the same factor for the lifted distances. The continuous lift specified in the theorem is a unit-speed geodesic for the lifted metric because the covering is a local Riemannian isometry. Apply [GE-S4-min](GE-S4-min.md) to get exact lifted distance $|s-t|$ along it. The metric identity for the chosen auxiliary disk converts the comparisons into the required quasigeodesic inequalities.

### Step 2: Establish the disk geometry and the hyperbolicity constant

Justification: Transfer the auxiliary lifted metric to the disk by the given homeomorphism. The explicit distance is finite and nonnegative, and its topology is the disk topology. For $a$ in the disk put $m_a(z)=(z-a)/(1-\bar a z)$. The denominator stays nonzero on the closed disk. The identities
\[
|m_a(x)-m_a(y)|=\frac{(1-|a|^2)|x-y|}{|1-\bar a x|\,|1-\bar a y|},
\qquad
1-|m_a(x)|^2=\frac{(1-|a|^2)(1-|x|^2)}{|1-\bar a x|^2}
\]
follow by subtraction and expansion of squared norms. They imply invariance of the disk distance. The parametrization $t\mapsto m_a^{-1}(\tanh(t/2)u)$, where $|u|=1$, has unit speed in the distance sense. Indeed, substitute along the radial diameter in the distance formula and use $\tanh(t/2)-\tanh(s/2)=\sinh((t-s)/2)/(\cosh(t/2)\cosh(s/2))$. Every ordered pair of distinct disk points lies on such a parametrization, using the direction of the second point after moving the first to zero. The family is continuous in its center, direction and time. Its ends are $m_a^{-1}(\pm u)$. Any unit-speed disk ray from the same center has this form. After moving the center to zero, its distance from zero determines the norm $\tanh(t/2)$ at each $t$. Its distance identity for positive times then gives equality in the Euclidean reverse triangle inequality of the two radial points. Thus both points are on the same radial half-line. The end of the ray determines its direction. Closed finite-radius disk balls are compact, since after moving the center to zero they are the closed Euclidean disks of radius $\tanh(R/2)<1$.

At base point zero write $A_x=1-|x|^2$, $r_x=1-|x|$, $u_{xy}=|x-y|$ and $m_{xy}=\max(u_{xy},r_x,r_y)$. The distance formula gives
\[
\exp\bigl(-(x,y)_0\bigr)=
\frac{u_{xy}+\sqrt{u_{xy}^2+A_x A_y}}{(1+|x|)(1+|y|)}.
\]
This is at most $4m_{xy}$ by $A_x\le 2r_x$ and the square-root triangle bound. It is at least $m_{xy}/8$. The numerator is at least $u_{xy}$ and $\sqrt{r_xr_y}$. If the smaller radius deficit is at least half the larger, the square root controls half the larger. Otherwise $u_{xy}\ge|r_x-r_y|$ controls it. The denominator is at most four. Since $m_{xz}\le 2\max(m_{xy},m_{yz})$, these inequalities give
\[
\exp\bigl(-(x,z)_0\bigr)
\le 64\max\bigl(\exp\bigl(-(x,y)_0\bigr),\exp\bigl(-(y,z)_0\bigr)\bigr).
\]
Taking logarithms and moving a general base point to zero via $m_a$ gives the frozen Gromov-product inequality with $\delta=\log 64\ge0$.

### Step 3: Apply the segment theorem and recover matching points

Justification: Between the endpoints of every compact subinterval of the lifted path take the unit-speed disk segment from Step 2. The induced disk metric and Step 2 satisfy the exact hypotheses of [GE-X-morseTracking](GE-X-morseTracking.md). Step 1 supplies its two inequalities with additive constant zero. The resulting bound is $D=92\lambda^2\delta$. Both images are compact, so the infimum of distance to either image is attained. Thus every point in either compact image has an actual matching point in the other image at distance at most $D$.

### Step 4: Exhaust each half-line based at the initial point

Justification: Apply Step 3 to $s\mapsto c(\varepsilon s)$ on $[0,n]$ for each sign. The segment from $c(0)$ has length at least $n/\lambda$. Extract a subsequence of its directions on the compact circle. The limiting unit-speed ray comes from the limiting direction in Step 2 and starts at $c(0)$. For fixed $s\ge0$, a matching segment parameter is between zero and $D+\lambda s$. For fixed $t\ge0$ on the disk ray, once the segments contain that parameter, a matching parameter of the lifted half-path is between zero and $\lambda(D+t)$. In each direction extract a convergent subsequence of the matching parameters in that compact interval. Continuity of the distance and of the parametrizations then gives both inequalities with the original $D$.

### Step 5: Exhaust the whole line with centers in a compact disk ball

Justification: Apply Step 3 on $[-n,n]$. On each chord choose a point within $D$ of $c(0)$, and center its unit-speed parametrization there with increasing time from the first endpoint to the second. Its two interval lengths from the chosen center are each at least $n/\lambda-D$. The centers lie in a compact disk ball and the directions in the compact circle. Extract a subsequence converging in the product of those sets and take the whole line from Step 2. For fixed lifted parameter $s$, a matching disk parameter has absolute value at most $2D+\lambda|s|$. For fixed disk parameter $t$, a matching lifted parameter has absolute value at most $\lambda(2D+|t|)$. Extract subsequences of the matching parameters inside their compact intervals as in Step 4. The two resulting distance inequalities use the same $D$.

### Step 6: Identify and distinguish the ends

Justification: Points at disk distance at most $D$ have Euclidean separation at most $\sinh(D/2)\sqrt{(1-|x|^2)(1-|y|^2)}$. This tends to zero when either of them tends to the boundary. For $c(\varepsilon s)$ as $s\to\infty$, the matched parameter on the auxiliary ray is at least $s/\lambda-D$. Hence the lifted half-path tends to that ray's ideal end. If the two ends agreed, the two explicit rays from $c(0)$ would coincide by Step 2. At arbitrarily large parameter $t$ on that ray, match points on both lifted half-paths by Step 4. Each matching half-path parameter is at least $(t-D)/\lambda$. Their distance is at most $2D$, contradicting the lower bound on the sum of their parameters in Step 1. The ends are therefore distinct.

For either end of the full disk line, take parameters tending to that end and reverse-match points on the lifted line by Step 5. The matching parameters have absolute values tending to infinity, so a subsequence has one sign and tends to the corresponding lifted end. The bounded-distance estimate gives the same boundary limit for the disk line. Its two explicit ends are distinct, so the unordered end sets agree. Reverse the full line if needed to obtain the frozen ordering. The unit-speed identity and both tracking inequalities are preserved by reversal, and the two rays keep their prescribed starting point and sign.

## Lean correspondence

Candidate `GrassmannianYangyang.uniformHyperbolicTracking` uses a fixed auxiliary disk isometry with Poincaré distance. One common constant gives the quasigeodesic inequalities for the limit metric and the sequence. A common Gromov-product hyperbolicity constant gives the bound `92λ²δ`. The full line and each half-line are within that bound in both directions from their hyperbolic counterparts, with the rays based at the common initial point and the two ordered endpoint limits distinct.

## Open issues

- [filled] Step 2 derives the hyperbolicity constant and geodesic parametrizations from the explicit disk distance. No ray or whole-line tracking is assumed in the compact-segment Morse input.
- [filled] Steps 3–6 justify attained matches, compactness of both matching parameters, exact retention of the constant and ordered, distinct endpoints.
- [filled] The provider combines the frozen uniform comparison, explicit disk geometry and compactness exhaustion. It obtains exact compact Morse matches by attainment of the distance to a compact set in both matching directions.

## Review log
- 2026-12-13 | reviewer: ctx_db0dc52b99e9 | scope: statement | verdict: pass | campaign/reviews/currents-lifted-endpoints-statement-v1.md
- 2026-12-13 | reviewer: ctx_d1e76c50f872 | scope: expansion | verdict: pass | campaign/reviews/currents-lifted-endpoints-expansion-v1.md
- 2026-12-14 | reviewer: ctx_b9fef256a2ef | scope: acceptance | verdict: pass | campaign/reviews/currents-uniform-tracking-acceptance-v1.md
