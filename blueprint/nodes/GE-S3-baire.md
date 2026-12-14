---
id: GE-S3-baire
kind: step
status: audited
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:209-214 · paper/sections/06-conclusion.tex:36-41"
package: density
statement_inputs: [GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.smoothBaire
lean_module: GrassmannianYangyang.Frozen.Paper.SmoothBaire
provider_target: GrassmannianYangyang.Provider.smoothBaire
provider_module: GrassmannianYangyang.Provider.Paper.SmoothBaire
layer: paper
lean_fingerprint: n1:000000001be372bc
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S3-baire: Baire space of smooth metrics

## Statement

Smooth metrics form a completely metrizable Baire space. Any nonempty open set meets each residual set.

In particular each nonempty open set meets any countable intersection of residual subsets.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use the chart topology on smooth metrics to get complete metrizability, then apply the Baire property to the specified countable intersection.

### Step 1: The smooth metric topology is completely metrizable

Justification: For each point use the tangent-induced trivialization of the bundle of symmetric bilinear forms, on its open base set. The trivialization at each point contains that point in its base set, so this indexed family covers the surface. TauCeti's `chartCInftyTopology_eq_frameTopology` identifies the metric topology with the frame topology for this cover. Apply `isCompletelyMetrizableSpace_frameTopology` at smooth order on the compact base. This picks a compatible complete metric on the positive cone. The paper's openness observation in the symmetric section space alone supplies Baire, and this argument also supplies the first conjunct of the frozen statement.

### Step 2: The prescribed open set meets the simultaneous residual conditions

Justification: Install complete metrizability from Step 1 to obtain `BaireSpace` by instance inference. The residual filter is closed under countable intersections, so the intersection of the given natural-number family belongs to it. Apply `dense_of_mem_residual`, then use that a dense set meets the given nonempty open set. Commuting the two factors of the intersection gives the exact order of the frozen conclusion.

## Lean correspondence

Port the proof bodies from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Topology.lean:32–47` and add the countable residual intersection in the provider.

## Open issues
- [filled] Complete metrizability of the positive metric cone and the countable residual intersection are made explicit.

## Review log

- 2026-12-13 | reviewer: ctx_630f15fb4d26 | scope: statement | verdict: pass | campaign/reviews/density-statement-v1.md
- 2026-12-13 | reviewer: ctx_df98eff1c1fb | scope: expansion | verdict: pass | campaign/reviews/density-expansion-ports-v1.md
- 2026-12-13 | reviewer: ctx_5b05d362db7f | scope: acceptance | verdict: pass | campaign/reviews/density-acceptance-v1.md
