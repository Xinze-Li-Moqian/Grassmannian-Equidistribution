---
id: GE-S4-diskBoundary
kind: step
status: statement-frozen
source: none
package: currents
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.poincareDiskBoundary
lean_module: GrassmannianYangyang.Frozen.Paper.PoincareDiskBoundary
lean_fingerprint: n1:00000000bcdf0710
---

# GE-S4-diskBoundary: Boundary extension of Poincaré disk isometries

## Statement

Every bijective isometry for the Poincaré distance on the open disk extends uniquely to a homeomorphism of the closed disk preserving the boundary circle. For any group action by these isometries, the extensions and the circle restrictions are compatible group homomorphisms. Permit both orientation types.

Internal child of [GE-S4-hyp](GE-S4-hyp.md) (its sole consumer), split out from Step 4 of its independently passed expansion (campaign/reviews/currents-hyperbolic-model-expansion-v1.md). Variant project: paper §4:9–13 uses the ideal boundary circle without constructing it.

## Conventions

The Poincaré distance on the open unit disk is 2 arsinh(|z−w|/sqrt((1−|z|²)(1−|w|²))), the formula of [GE-S4-disk](GE-S4-disk.md). The closed disk carries the subspace topology of ℂ. Orientation-reversing isometries are included.

## Proof

Outline. For an isometry F put a = F(0) and G = m_a ∘ F with m_a(z) = (z−a)/(1−āz). Then G fixes 0, preserves |z| and |z−w|, hence is the restriction of an orthogonal map; both factors extend to the closed disk and preserve the circle. Uniqueness from density of the open disk gives the homomorphism laws (GE-S4-hyp Step 4).

## Lean correspondence

Candidate `GrassmannianYangyang.poincareDiskBoundary` includes the unique extension of each individual bijective Poincaré isometry and the unique compatible pair of closed-disk and circle group actions. Its open and closed disks and boundary circle are subspaces of `ℂ`, and the distance is given explicitly on the open disk.

## Open issues

- [note] Created by the coordinator on the currents lead request msg_174faf662a81; sole consumer GE-S4-hyp.

## Review log
