---
id: GE-S4-max
kind: step
status: scaffold
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:359-370"
package: angular
statement_inputs: [GE-D1-angle, GE-D1-area, GE-D4-mass]
proof_inputs: [GE-S4-sine, GE-S2-disint]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S4-max: Sharp fibre inequality and equality

## Statement

For reversal-invariant probability conditionals the even Fourier squared moduli give the deficit from 2/π. Equality forces Haar by vanishing odd modes and Fourier uniqueness. Integrate over unnormalized area and conclude equality of measures in the maximal case.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D1-angle](GE-D1-angle.md), [GE-D1-area](GE-D1-area.md), [GE-D4-mass](GE-D4-mass.md).

## Proof

Outline. Use [GE-S4-sine](GE-S4-sine.md), [GE-S2-disint](GE-S2-disint.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:359-370.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.hasSum_sineAverage_self` from `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/AngularFourier.lean:80` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.meanSine_bound_and_rigidity` from `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/FiberBound.lean:48` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.angularEnergy_bound` from `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/AreaBound.lean:86` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.angularEnergy_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/AreaBound.lean:47` at `836d63c`.

## Open issues



## Review log
