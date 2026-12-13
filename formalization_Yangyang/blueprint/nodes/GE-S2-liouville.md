---
id: GE-S2-liouville
kind: step
status: scaffold
source: "§2 lem:closed-graph (overleaf/sections/02-preliminaries.tex:23) · overleaf/sections/02-preliminaries.tex:29-33 · paper/sections/02-preliminaries.tex:11-13"
package: measures
statement_inputs: [GE-D1-admissible, GE-D1-liouville]
proof_inputs: [GE-X-liouville, GE-L2.2]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-liouville: Liouville membership without orientability

## Statement

Liouville probability belongs to the admissible fibre at each metric. On a nonorientable base apply invariance on the connected cover and push down.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Use [GE-X-liouville](GE-X-liouville.md), [GE-L2.2](GE-L2.2.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:11-13.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.liouville_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Invariance.lean:37` at `836d63c`.
- Adapt `ExternalInputs.liouville_mem` from `formalization/ExternalInputs/SupportApplications.lean:29` at `836d63c`.

## Open issues



## Review log
