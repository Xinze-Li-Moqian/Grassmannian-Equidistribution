---
id: GE-S4-trackLimits
kind: step
status: statement-frozen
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
lean_fingerprint: n1:00000000a404ab6a
---

# GE-S4-trackLimits: Ideal limits and full tracking of a quasi-geodesic in the Poincaré disk

## Statement

Fix a continuous real path c in the Poincaré disk, scale λ ≥ 1 and D ≥ 0, with |t−s|/λ ≤ d(c(s),c(t)) ≤ λ|t−s| for all s,t. Suppose every compact parameter interval [a,b] has a model unit-speed signed line from c(a) at time zero through c(b) at time d(c(a),c(b)), and that the two restricted images have matching points both ways at distance at most D. Then c has distinct ordered ideal limits. It is tracked in both directions with bound D by a full hyperbolic line with those ordered limits, and its positive and negative half-rays are each tracked with the same D by a comparison ray based at c(0) and with the corresponding limit.

## Conventions

Use the explicit Poincaré distance and the circle limits and signed time of GE-S4-track.

## Proof

To be written by the currents lead. Internal proof child of GE-S4-track Steps 4–6 of the passed tracking expansion (paper/sections/04-currents.tex:78–85): it separates the compactness exhaustion that passes from compact segment matching to ideal limits and full-line tracking from the kernel sketch of GE-S4-track.

## Lean correspondence

The candidate fixes the explicit complex disk distance and the same signed-time conventions as GE-S4-track. The input compact chords use the Möbius line from the first point with a direction in the unit circle and with its terminal parameter equal to the endpoint distance. The conclusions give the ordered limits, whole-line matching and both based half-ray matches, with the original bound in every direction.

## Open issues

None.

## Review log
- 2026-12-13 | reviewer: ctx_57943116ca52 | scope: statement | verdict: pass | campaign/reviews/currents-disk-limits-and-boundary-statement-v1.md
