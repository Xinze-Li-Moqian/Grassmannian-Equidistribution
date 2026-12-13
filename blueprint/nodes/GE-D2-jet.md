---
id: GE-D2-jet
kind: definition
status: statement-specified
source: "§2 thm:generic-dynamics (overleaf/sections/02-preliminaries.tex:318) · overleaf/sections/02-preliminaries.tex:318-329 · paper/sections/02-preliminaries.tex:148-159 · paper/sections/02-preliminaries.tex:183-188"
package: dynamics
statement_inputs: [GE-D2-return]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-D2-jet: Elliptic twist and simple spectra

## Statement

Require simple spectra for all iterates, and in the elliptic case a nonzero cubic Birkhoff twist coefficient in a symplectic disk chart with the order-four nonresonance.

For each elliptic germ the normal form is Φ(z)=exp(i(α+b|z|²/2))z+E(z), b real nonzero, E=O(|z|⁴), DE=O(|z|³), exp(ikα)≠1 for 1≤k≤4.

## Conventions

All return conditions refer to the prime orbit and every positive iterate. Use local symplectic coordinates on a transverse disk.

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

- Import `GrassmannianEquidistribution.SmoothMetric.GenericJets` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Twist.lean:55` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.TwistJet` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Twist.lean:47` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.SymplecticDiskReturn` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Twist.lean:37` at `836d63c`.

## Open issues



## Review log
