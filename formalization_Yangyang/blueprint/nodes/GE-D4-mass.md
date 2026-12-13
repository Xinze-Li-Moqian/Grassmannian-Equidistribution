---
id: GE-D4-mass
kind: definition
status: scaffold
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · overleaf/sections/04-currents.tex:31-35 · paper/sections/04-currents.tex:130-134"
package: currents
statement_inputs: [GE-D1-area, GE-D1-liouville]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-D4-mass: Unnormalized Liouville measure

## Statement

Multiply Liouville probability by total area, so its footpoint measure is dA_g.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-area](GE-D1-area.md), [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

- Import `GrassmannianEquidistribution.SmoothMetric.unnormalizedLiouville` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Unnormalized.lean:29` at `836d63c`.

## Open issues



## Review log
