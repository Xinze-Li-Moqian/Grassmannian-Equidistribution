---
id: GE-X-morse-ReverseTracking
kind: lemma
status: audited
source: "Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux2, reverse estimate"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-SegmentMap]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.continuousReverseTracking
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ReverseTracking
lean_fingerprint: n1:00000000d814d7c7
provider_target: GrassmannianYangyang.Library.Hyperbolic.continuousReverseTracking
provider_module: GrassmannianYangyang.Library.Hyperbolic.ReverseTracking
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-ReverseTracking: Continuous segment-to-path bound

## Statement

Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux2, reverse estimate. If the continuous image is within D of the segment, the segment is within D+δ of the image. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L2345). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem continuousReverseTracking {X : Type*} [MetricSpace X] {δ D a b : ℝ}
    (hδ : ProductBound X δ) (hD : 0 ≤ D) (hab : a ≤ b) {f c : ℝ → X}
    (hf : ContinuousOn f (Icc a b)) (hc : SegmentMap c (f a) (f b))
    (hnear : ∀ t : ℝ, t ∈ Icc a b → Metric.infDist (f t) (c '' Icc 0 (dist (f a) (f b))) ≤ D) :
    ∀ x : X, x ∈ c '' Icc 0 (dist (f a) (f b)) → Metric.infDist x (f '' Icc a b) ≤ D + δ
```

## Conventions

A continuous path with the same endpoints need only satisfy the specified one-sided bound. Compactness provides attainment on each half of the segment.

## Proof

Outline. Fix $x = c(t)$ on the geodesic segment $G = c([0, L])$ with $L = d(f(a), f(b))$, and split $G$ into the two compact subsegments $G_- = c([0, t])$ and $G_+ = c([t, L])$. Following the reverse estimate inside `Morse_Gromov_theorem_aux2` in Sébastien Gouëzel's AFP theory `Morse_Gromov_Theorem.thy` (lines 2374–2449) and Gouëzel–Shchur (arXiv:1810.04579), pull back the $D$-neighborhoods of $G_-$ and $G_+$ along the continuous path $f$ to obtain a closed cover of the connected interval $[a, b]$. Connectedness produces a parameter $s \in [a, b]$ whose image $y = f(s)$ lies within $D$ of both $G_-$ and $G_+$, hence within $D$ of points $c(t_-)$ and $c(t_+)$ bracketing $c(t)$. Applying the Gromov product bound at basepoint $x = c(t)$ to $(c(t_-), y, c(t_+))$ together with the triangle inequality gives $d(x, y) \le \max(d(c(t_-), y), d(c(t_+), y)) + \delta \le D + \delta$, which bounds $\operatorname{infDist}(x, f([a, b]))$.

### Step 1: Continuity of the segment map and compactness of the segment and its halves

Justification: Let $L = d(f(a), f(b)) \ge 0$ and fix $x \in c([0, L])$, so $x = c(t)$ for some $t \in [0, L]$. Set $G = c([0, L])$, $G_- = c([0, t])$, and $G_+ = c([t, L])$. By the definition of `SegmentMap` in [SegmentMap](GE-X-morse-SegmentMap.md), for all $u, v \in [0, L]$ we have $d(c(u), c(v)) = |u - v| = d(u, v)$. Hence $c$ is 1-Lipschitz, and therefore continuous, on $[0, L]$, and by restriction continuous on $[0, t] \subseteq [0, L]$ and $[t, L] \subseteq [0, L]$. Since $0 \le t \le L$, the real closed intervals $[0, L]$, $[0, t]$, and $[t, L]$ are compact and nonempty, so their continuous images $G$, $G_-$, and $G_+$ are compact and nonempty subsets of $X$.

### Step 2: Closed covering of $[a, b]$ by the two $D$-neighborhood preimages

Justification: Define
$$
A_- = \{s \in [a, b] \mid \operatorname{infDist}(f(s), G_-) \le D\}, \qquad
A_+ = \{s \in [a, b] \mid \operatorname{infDist}(f(s), G_+) \le D\}.
$$
Because $f$ is continuous on $[a, b]$ and $z \mapsto \operatorname{infDist}(z, G_\pm)$ is continuous on $X$, the compositions $s \mapsto \operatorname{infDist}(f(s), G_\pm)$ are continuous on $[a, b]$. Since $[a, b]$ and $(-\infty, D]$ are closed in $\mathbb{R}$, both $A_-$ and $A_+$ are closed in $\mathbb{R}$. Since $a \le b$, we have $a, b \in [a, b]$. From `SegmentMap c (f a) (f b)` we have $f(a) = c(0) \in G_-$ (as $0 \in [0, t]$) and $f(b) = c(L) \in G_+$ (as $L \in [t, L]$), so $\operatorname{infDist}(f(a), G_-) = 0 \le D$ and $\operatorname{infDist}(f(b), G_+) = 0 \le D$, giving $a \in A_-$ and $b \in A_+$. Finally, for any $s \in [a, b]$, compactness and nonemptiness of $G$ (Step 1) yield $z \in G$ with $\operatorname{infDist}(f(s), G) = d(f(s), z) \le D$ by hypothesis. Writing $z = c(u)$ with $u \in [0, L]$, either $u \le t$ (so $z \in G_-$ and $\operatorname{infDist}(f(s), G_-) \le d(f(s), z) \le D$, hence $s \in A_-$) or $t \le u$ (so $z \in G_+$ and $\operatorname{infDist}(f(s), G_+) \le d(f(s), z) \le D$, hence $s \in A_+$). Thus $[a, b] \subseteq A_- \cup A_+$.

### Step 3: Connectedness gives a path point within $D$ of both halves

Justification: Since $a \le b$, the interval $[a, b]$ is preconnected. By Step 2, $A_-$ and $A_+$ are closed sets covering $[a, b]$, and both $[a, b] \cap A_-$ (containing $a$) and $[a, b] \cap A_+$ (containing $b$) are nonempty. Therefore $[a, b] \cap (A_- \cap A_+)$ is nonempty; choose $s \in [a, b]$ with $s \in A_- \cap A_+$ and let $y = f(s)$. Since $G_-$ is compact and nonempty (Step 1), there exists $z_- \in G_-$ with $d(y, z_-) = \operatorname{infDist}(y, G_-) \le D$; write $z_- = c(t_-)$ with $t_- \in [0, t]$. Similarly, compactness and nonemptiness of $G_+$ yield $t_+ \in [t, L]$ with $d(y, c(t_+)) = \operatorname{infDist}(y, G_+) \le D$.

### Step 4: Three-point hyperbolic bound along the geodesic subsegment

Justification: For $t_- \in [0, t]$, $t_+ \in [t, L]$, and $y \in X$, write $u = c(t_-)$, $x = c(t)$, and $v = c(t_+)$. Because $0 \le t_- \le t \le t_+ \le L$, the isometry property in `SegmentMap c (f a) (f b)` gives
$$
d(x, u) = t - t_-, \qquad d(x, v) = t_+ - t, \qquad d(u, v) = t_+ - t_- = d(x, u) + d(x, v).
$$
Hence the Gromov product at basepoint $x$ satisfies $(u \mid v)_x = \frac{1}{2}(d(x, u) + d(x, v) - d(u, v)) = 0$. Applying `ProductBound X δ` from [Hyperbolic](GE-X-morse-Hyperbolic.md) at basepoint $x$ to $(u, y, v)$ gives
$$
\min\bigl((u \mid y)_x,\, (y \mid v)_x\bigr) - \delta \le (u \mid v)_x = 0,
$$
so either $(u \mid y)_x \le \delta$ or $(y \mid v)_x \le \delta$. If $(u \mid y)_x \le \delta$, expanding the Gromov product gives $d(x, u) + d(x, y) \le d(u, y) + 2\delta$; adding the triangle inequality $d(x, y) - d(x, u) \le d(u, y)$ and dividing by $2$ yields $d(x, y) \le d(u, y) + \delta$. Symmetrically, if $(y \mid v)_x \le \delta$, expanding gives $d(x, y) + d(x, v) \le d(v, y) + 2\delta$, and adding $d(x, y) - d(x, v) \le d(v, y)$ yields $d(x, y) \le d(v, y) + \delta$. In both cases,
$$
d(x, y) \le \max\bigl(d(u, y),\, d(v, y)\bigr) + \delta.
$$

### Step 5: Concluding the reverse tracking estimate

Justification: With $s \in [a, b]$, $y = f(s)$, $t_- \in [0, t]$, and $t_+ \in [t, L]$ from Step 3, we have $y \in f([a, b])$, so $\operatorname{infDist}(x, f([a, b])) \le d(x, y)$. Using Step 4 together with $d(c(t_-), y) = d(y, c(t_-)) \le D$ and $d(c(t_+), y) = d(y, c(t_+)) \le D$, we obtain
$$
\operatorname{infDist}(x, f([a, b])) \le d(x, y) \le \max\bigl(d(c(t_-), y),\, d(c(t_+), y)\bigr) + \delta \le D + \delta.
$$

## Lean correspondence

Frozen declaration: `GrassmannianYangyang.Hyperbolic.continuousReverseTracking` in `GrassmannianYangyang.Frozen.Hyperbolic.ReverseTracking`.
Library provider: `GrassmannianYangyang.Library.Hyperbolic.continuousReverseTracking` in `GrassmannianYangyang.Library.Hyperbolic.ReverseTracking` (`layer: library`).
The provider uses `GrassmannianYangyang.Hyperbolic.ProductBound` and `GrassmannianYangyang.Hyperbolic.SegmentMap` together with Mathlib's `IsCompact.exists_infDist_eq_dist`, `Metric.continuous_infDist_pt`, `Metric.infDist_le_dist_of_mem`, `Metric.infDist_zero_of_mem`, `Metric.gromovProduct_eq`, `isPreconnected_Icc`, and `isPreconnected_closed_iff`. Private helpers factor Step 1 (`continuousOn_of_segmentMap`), Step 3 (`exists_bridge_of_near_segment`), and Step 4 (`dist_le_max_dist_of_segmentMap`), and `continuousReverseTracking` assembles Steps 3–5. The general metric-space reverse tracking lemma is a candidate for upstreaming once a Gromov-hyperbolic geodesic API exists in Mathlib.

## Open issues

- [filled] The AFP prose discussion before `Morse_Gromov_theorem_aux2` mentions $D + 4\delta$ via thin triangles, whereas the formal Isabelle proof establishes the sharper bound $D + \delta$ via `dist_le_max_dist_triangle`. Step 4 proves the needed subsegment specialization directly from `ProductBound` and `SegmentMap` in two symmetric cases, matching the exact $D + \delta$ constant of the frozen statement.
- [note] Edge considered and not taken: Lead 10's planning table listed `GE-X-morse-TriangleSide` and `GE-X-morse-SegmentGeometry` as planned dependencies, but `GE-X-morse-SegmentGeometry` is not yet frozen and the required compactness and subsegment triangle-side inequality follow directly in short self-contained helpers from `SegmentMap`, `ProductBound`, and Mathlib, keeping `proof_inputs: []`.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
- 2026-12-14 | reviewer: ctx_0c125b11515e | scope: acceptance | verdict: pass | campaign/reviews/literature-morse-reverse-tracking-acceptance-v1.md
