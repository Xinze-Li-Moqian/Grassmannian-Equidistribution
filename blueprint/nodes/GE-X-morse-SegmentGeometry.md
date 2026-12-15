---
id: GE-X-morse-SegmentGeometry
kind: lemma
status: statement-frozen
source: "Isometries.thy, geodesic_segment_dist, geodesic_subsegment_exists, geodesic_segment_topology"
package: literature
statement_inputs: [GE-X-morse-SegmentBetween]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.segmentGeometry
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.SegmentGeometry
lean_fingerprint: n1:0000000090d315ad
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

Outline. Work with a witness parametrization of the segment. Its unit-speed formula gives compactness, parameter recovery, and parametrized subsegments.

### Step 1: Derive compactness and the coordinate formula

Justification: Take a segment map $c$ witnessing $G=c([0,d(x,y)])$. The unit-speed condition makes it one-Lipschitz on this interval, so its image is compact. The endpoint identities show $x,y\in G$. Given $u,v\in G$, choose corresponding parameters $s,t$ in the interval. The unit-speed condition comparing each with parameter zero gives $d(x,u)=s$, $d(x,v)=t$. Comparing $s$ with $t$ gives the claimed coordinate formula for $d(u,v)$.

### Step 2: Restrict and orient the segment between any two points

Justification: If $s\le t$, use the total map $r\mapsto c(s+r)$ on the parameter interval $[0,t-s]$. Its endpoints are $u,v$, its interval length is $d(u,v)$ by Step 1, and its distances are absolute parameter differences. If $t<s$, use $r\mapsto c(s-r)$ on $[0,s-t]$. In each case the shifted parameters lie in the original interval, so the resulting image lies in $G$. The first case covers $s=t$, including a singleton segment. [AFP Isometries.thy, geodesic_segment_dist and geodesic_subsegment_exists](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L335).

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 185 Lean lines. Planned dependencies are [SegmentBetween](GE-X-morse-SegmentBetween.md).

## Open issues

- [note] The statement is frozen and the provider proof remains open.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
