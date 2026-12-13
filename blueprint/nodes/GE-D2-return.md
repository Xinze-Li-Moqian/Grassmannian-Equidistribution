---
id: GE-D2-return
kind: definition
status: statement-specified
source: "§2 sec:dynamics (overleaf/sections/02-preliminaries.tex:297) · overleaf/sections/02-preliminaries.tex:299-305 · paper/sections/02-preliminaries.tex:151-159"
package: dynamics
statement_inputs: [GE-D1-flow, GE-D1-orbit]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-D2-return: Return multipliers and nondegeneracy

## Statement

Use the derivative of a transverse return near the marked period. Nondegenerate excludes eigenvalue 1, hyperbolic excludes unit modulus and irrational elliptic excludes roots of unity on the nonreal unit pair.

For every periodic z and T>0 with φ_T z=z, take the germ P(z′)=φ_{τ(z′)}z′ with τ(z)=T and τ near T returning z′ to the section. Multipliers are the complex eigenvalues of DP(z), independent of section by conjugacy.

## Conventions

Use the geodesic flow on S_gM. A local section is transverse to X at the marked point.

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

- Import `GrassmannianEquidistribution.SmoothMetric.NondegenerateReturn` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:45` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.HasMultiplier` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:38` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.ReturnChart` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:35` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.HyperbolicReturn` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:42` at `836d63c`.

## Open issues



## Review log
