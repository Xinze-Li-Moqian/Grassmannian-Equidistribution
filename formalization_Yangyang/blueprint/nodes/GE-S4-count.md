---
id: GE-S4-count
kind: step
status: scaffold
source: "§4 lem:length-bound (overleaf/sections/04-currents.tex:55) · paper/sections/04-currents.tex:227-238"
package: currents
statement_inputs: [GE-D4-L, GE-D4-intersection]
proof_inputs: [GE-S4-domain, GE-S4-tangent, GE-S4-densityAngle]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S4-count: Mixed intersection bound

## Statement

Count all transverse crossing triples modulo deck maps. Forgetting the point costs at least one crossing per linked pair almost everywhere. Tonelli gives density 2‖v‖_h/π per g-arclength.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-L](GE-D4-L.md), [GE-D4-intersection](GE-D4-intersection.md).

## Proof

Outline. Use [GE-S4-domain](GE-S4-domain.md), [GE-S4-tangent](GE-S4-tangent.md), [GE-S4-densityAngle](GE-S4-densityAngle.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:227-238.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

- [doubt] Mixed lines may meet more than once. Formalize measurability and the multiplicity count before changing domains.

## Review log
