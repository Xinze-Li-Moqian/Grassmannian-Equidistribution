---
id: GE-D4-mass
kind: definition
status: statement-specified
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

In angular coordinates dL_g=dA_g dθ/(2π), with L_g(S_gM)=A_g.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-area](GE-D1-area.md), [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

- Import `GrassmannianEquidistribution.SmoothMetric.unnormalizedLiouville` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Unnormalized.lean:29` at `836d63c`.

## Open issues



## Review log
