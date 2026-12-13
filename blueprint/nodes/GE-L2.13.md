---
id: GE-L2.13
kind: lemma
status: scaffold
source: "§2 lem:lifted-kupka-smale (overleaf/sections/02-preliminaries.tex:338) · overleaf/sections/02-preliminaries.tex:338-346 · paper/sections/03-conjugate-points.tex:245-259"
package: dynamics
statement_inputs: [GE-D2-cover, GE-D2-KS]
proof_inputs: [GE-S2-period, GE-S2-lift]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-L2.13: Lemma 2.13 · Lifting periodic orbits

## Statement

On a nonorientable surface the orientation lift of a Kupka--Smale
metric is Kupka--Smale, including transversality between distinct
lifts of the same hyperbolic orbit. A prime orbit of period $T$ lifts
to two prime orbits of period $T$ or one of period $2T$ according as
the time-$T$ map fixes or exchanges the lifts of a marked point.
The return germs are conjugate to $\Phi$ or $\Phi^2$, respectively,
and hyperbolicity is preserved.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-cover](GE-D2-cover.md), [GE-D2-KS](GE-D2-KS.md).

## Proof

Outline. Use [GE-S2-period](GE-S2-period.md), [GE-S2-lift](GE-S2-lift.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:245-259.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.OrientationLift.lemma213` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Proof.lean:38` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.lifted_return` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Returns.lean:35` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.prime_period` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Periods.lean:83` at `836d63c`.

## Open issues



## Review log
