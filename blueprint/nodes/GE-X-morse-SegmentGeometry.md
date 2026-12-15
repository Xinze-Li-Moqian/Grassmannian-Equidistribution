---
id: GE-X-morse-SegmentGeometry
kind: lemma
status: audited
source: "Isometries.thy, geodesic_segment_dist, geodesic_subsegment_exists, geodesic_segment_topology"
package: literature
statement_inputs: [GE-X-morse-SegmentBetween]
proof_inputs: [GE-X-morse-SegmentMap]
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.segmentGeometry
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.SegmentGeometry
lean_fingerprint: n1:0000000090d315ad
provider_target: GrassmannianYangyang.Library.Hyperbolic.segmentGeometry
provider_module: GrassmannianYangyang.Library.Hyperbolic.SegmentGeometry
layer: library
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morse-SegmentGeometry: Compactness, coordinates, and subsegments

## Statement

Isometries.thy, geodesic_segment_dist, geodesic_subsegment_exists, geodesic_segment_topology. Compactness, end-coordinate identities, and subsegments. [AFP Isometries.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L335).

```lean
theorem segmentGeometry {X : Type*} [MetricSpace X] {G : Set X} {x y : X}
    (hG : SegmentBetween G x y) :
    IsCompact G ∧ x ∈ G ∧ y ∈ G ∧
    (∀ u v : X, u ∈ G → v ∈ G →
      dist u v = |dist x u - dist x v| ∧
        ∃ H : Set X, H ⊆ G ∧ SegmentBetween H u v)
```

## Conventions

The subsegment is oriented from the first stated point to the second. The endpoint-coordinate identity uses the original initial endpoint x.

## Proof

Outline. Unpack a unit-speed parametrization witnessing `SegmentBetween` for $G$ from $x$ to $y$. Continuity of the parametrization yields compactness of $G$, evaluating at $0$ and $d(x, y)$ gives endpoint membership and parameter recovery $d(x, c(t)) = t$, the isometry identity gives the endpoint-coordinate distance formula, and shifting or reversing the parameter interval constructs an oriented subsegment between any two points of $G$.

### Step 1: Compactness, endpoint membership, and the endpoint-coordinate distance formula

Justification: Unpack $c : \mathbb{R} \to X$ satisfying `SegmentMap` from $x$ to $y$ with $G = c([0, d(x, y)])$ from [SegmentBetween](GE-X-morse-SegmentBetween.md). For all $s, t \in [0, d(x, y)]$, the unit-speed identity $d(c(s), c(t)) = |s - t|$ gives `ContinuousOn` for $c$ on $[0, d(x, y)]$. Since $[0, d(x, y)]$ is compact by `isCompact_Icc`, its image $G$ satisfies `IsCompact`, matching *geodesic_segment_topology* in [AFP Isometries.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L661). Because $0 \le d(x, y)$, both $0$ and $d(x, y)$ lie in $[0, d(x, y)]$, and the endpoint identities $c(0) = x$ and $c(d(x, y)) = y$ give $x \in G$ and $y \in G$, matching *geodesic_segment_endpoints* (line 313). For any $t \in [0, d(x, y)]$, comparing $0$ with $t$ gives $d(x, c(t)) = d(c(0), c(t)) = |0 - t| = t$. Consequently, for any $u = c(s)$ and $v = c(t)$ in $G$ with $s, t \in [0, d(x, y)]$, we obtain $d(u, v) = |s - t| = |d(x, u) - d(x, v)|$, matching *geodesic_segment_dist* (line 335) and *dist_along_geodesic_wrt_endpoint* (line 528).

### Step 2: Oriented geodesic subsegments between any two points of the segment

Justification: Retain $u = c(s)$ and $v = c(t)$ with $s, t \in [0, d(x, y)]$. Split on whether $s \le t$ or $t \le s$:
- If $s \le t$, then $d(u, v) = |s - t| = t - s$. Set $c'(r) = c(s + r)$ and $H = c'([0, d(u, v)])$. For every $r \in [0, t - s]$, we have $0 \le s \le s + r \le t \le d(x, y)$, so $s + r \in [0, d(x, y)]$ and $H \subseteq G$. Moreover, $c'(0) = c(s) = u$, $c'(d(u, v)) = c(s + (t - s)) = c(t) = v$, and for $r_1, r_2 \in [0, t - s]$ we have $d(c'(r_1), c'(r_2)) = |(s + r_1) - (s + r_2)| = |r_1 - r_2|$, proving `SegmentBetween` for $H$ from $u$ to $v$.
- If $t \le s$, then $d(u, v) = |s - t| = s - t$. Set $c'(r) = c(s - r)$ and $H = c'([0, d(u, v)])$. For every $r \in [0, s - t]$, we have $0 \le t \le s - r \le s \le d(x, y)$, so $s - r \in [0, d(x, y)]$ and $H \subseteq G$. Again $c'(0) = c(s) = u$, $c'(d(u, v)) = c(s - (s - t)) = c(t) = v$, and for $r_1, r_2 \in [0, s - t]$ we have $d(c'(r_1), c'(r_2)) = |(s - r_1) - (s - r_2)| = |r_2 - r_1| = |r_1 - r_2|$, proving `SegmentBetween` for $H$ from $u$ to $v$.

Both branches cover the degenerate case $s = t$, yielding the singleton subsegment $\{u\}$, and match *geodesic_subsegment_exists* in [AFP Isometries.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L615).

## Lean correspondence

- Frozen statement: `GrassmannianYangyang.Hyperbolic.segmentGeometry` in `GrassmannianYangyang.Frozen.Hyperbolic.SegmentGeometry`.
- Library provider: `GrassmannianYangyang.Library.Hyperbolic.segmentGeometry` in `GrassmannianYangyang.Library.Hyperbolic.SegmentGeometry` (layer `library`).
- Exported library API: `GrassmannianYangyang.Library.Hyperbolic.isCompact_of_segmentBetween`, `GrassmannianYangyang.Library.Hyperbolic.left_mem_of_segmentBetween`, `GrassmannianYangyang.Library.Hyperbolic.right_mem_of_segmentBetween`, `GrassmannianYangyang.Library.Hyperbolic.dist_eq_abs_sub_of_segmentBetween`, `GrassmannianYangyang.Library.Hyperbolic.exists_subsegment_of_segmentBetween`, and `GrassmannianYangyang.Library.Hyperbolic.segmentGeometry`.
- Proof dependencies: uses the frozen statement input `GrassmannianYangyang.Hyperbolic.SegmentBetween` and its underlying frozen definition `GrassmannianYangyang.Hyperbolic.SegmentMap` (`GE-X-morse-SegmentMap`, required in `proof_inputs` because unfolding `SegmentBetween` introduces `SegmentMap` in the proof term), together with Mathlib's `Metric.continuousOn_iff`, `isCompact_Icc`, `IsCompact.image_of_continuousOn`, and real order/absolute-value lemmas. (names-exception)
- Upstream candidate: all exported component lemmas are general metric-space geodesic-segment facts suitable for reuse across hyperbolic and metric geometry.

## Open issues

- [note] The library provider proves the frozen statement directly from `SegmentBetween` by unfolding it to `SegmentMap`; `check_blueprint.py --lean` therefore requires `GE-X-morse-SegmentMap` in `proof_inputs` (owned by the coordinator). (names-exception)
- [filled] Alongside the three AFP lemmas cited in the header (*geodesic_segment_dist*, *geodesic_subsegment_exists*, *geodesic_segment_topology*), endpoint membership matches *geodesic_segment_endpoints* (line 313) and the endpoint-coordinate distance identity matches *dist_along_geodesic_wrt_endpoint* (line 528) in `Isometries.thy`; the direct shifted/reversed parametrization avoids introducing AFP's auxiliary Hilbert-choice *geodesic_segment_param* definition. (names-exception)

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
- 2026-12-14 | reviewer: ctx_313a699af6ec | scope: acceptance | verdict: pass | campaign/reviews/lead-21-segment-geometry-acceptance.md
