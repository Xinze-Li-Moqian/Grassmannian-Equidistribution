---
id: GE-S3-selectJets
kind: step
status: statement-frozen
source: none
package: density
statement_inputs: [GE-D1-metric, GE-D2-jet, GE-D2-KS]
proof_inputs: [GE-T2.11, GE-X-symplecticReturn]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.selectGenericJets
lean_module: GrassmannianYangyang.Frozen.Paper.SelectGenericJets
lean_fingerprint: n1:000000005c656553
---

# GE-S3-selectJets: From Contreras chart data to the smooth generic locus

## Statement

For a closed connected smooth surface, the smooth metrics having both generic return jets and transverse intersections form a residual set. In the smooth metric topology, ∀ᶠ g : SmoothMetric B M in residual (SmoothMetric B M), GenericJets g ∧ g.TransverseIntersections.

## Conventions

Use the chart C∞ topology on smooth metrics. Specialize GE-T2.11 to smooth regularity and one transverse complex direction. On each marked orbit use the geodesic flow's actual marked period, including positive multiples. At an elliptic mark use the whole transverse plane with the canonical contact area normalized in the prescribed disk convention of GE-D2-jet. Transverse intersections include both the equal-orbit and distinct-orbit cases. Select only on the original manifold without imposing orientability.

## Proof

Outline. Apply the smooth surface case of GE-T2.11 and identify its finite derivative neighborhood topology with the chart smooth topology. Translate its unit-speed coordinate equations into the geodesic flow, its section derivatives into the multiplier convention of GE-D2-return, its normalized elliptic center jet into the smooth area disk of GE-D2-jet, and its two parameterized weak branch tangents into the transverse intersections of GE-D2-KS. Source correspondence: paper/sections/03-conjugate-points.tex:209–216 invokes the residual set from paper/sections/02-preliminaries.tex:145–159. This implementation child isolates the translation of the registered literature interface and has only GE-S3-select as a consumer.

## Lean correspondence

The target has the same metric model parameters and surface instances as GE-S3-select. The proposition is the displayed eventual conjunction with the project GenericJets and SmoothMetric.TransverseIntersections definitions; it takes no genericity premise. The proof inputs supply the cited generic dynamics data and the contact/Jacobi return comparison.

## Open issues

- [note] Preserve the smooth area disk and all positive marked periods when transferring the finite jet and weak branch data.

## Review log
