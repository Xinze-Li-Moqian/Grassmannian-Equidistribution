---
id: GE-S4-disk
kind: step
status: statement-frozen
source: none
package: currents
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.hyperbolicDiskModel
lean_module: GrassmannianYangyang.Frozen.Paper.HyperbolicDiskModel
lean_fingerprint: n1:000000004e2f09dc
---

# GE-S4-disk: Poincaré disk model of the complete simply connected hyperbolic surface

## Statement

For a complete simply connected smooth boundaryless Riemannian surface of constant sectional curvature −1, there exists a homeomorphism e onto the open unit disk such that its Riemannian extended distance is ENNReal.ofReal of 2 arsinh(|e(x)−e(y)|/sqrt((1−|e(x)|²)(1−|e(y)|²))) at every pair of points.

Internal child of [GE-S4-hyp](GE-S4-hyp.md) (its sole consumer), split out from Steps 2–3 of its independently passed expansion (campaign/reviews/currents-hyperbolic-model-expansion-v1.md). Variant project: paper §4:9–13 fixes a hyperbolic metric and its disk model without constructing them.

## Conventions

Riemannian surface means real dimension two with the boundaryless model. The extended distance is the Riemannian (path-length infimum) extended distance of the metric. |·| is the Euclidean norm on ℂ ≅ ℝ². Both orientation types of e are permitted.

## Proof

Outline. Exponential coordinates at a base point give a global diffeomorphism by Cartan–Hadamard on the complete simply connected surface; the polar Jacobi equation for curvature −1 gives the metric dr² + sinh² r dθ²; the substitution r = 2 artanh ρ gives the length element 2|dz|/(1−|z|²), and the Möbius maps m_a give the two-point formula (GE-S4-hyp Steps 2–3).

## Lean correspondence

Candidate `GrassmannianYangyang.hyperbolicDiskModel` assumes completeness for the Riemannian distance, simple connectivity and constant sectional curvature −1. It gives one disk homeomorphism and the two-point identity for the path-length extended distance on the surface.

## Open issues

- [note] Created by the coordinator on the currents lead request msg_174faf662a81; sole consumer GE-S4-hyp.

## Review log
