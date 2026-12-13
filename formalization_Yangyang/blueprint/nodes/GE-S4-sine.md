---
id: GE-S4-sine
kind: step
status: scaffold
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:342-346"
package: angular
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S4-sine: Absolutely summable sine series

## Statement

For every real t, abs(sin t)=2/π−(4/π)Σ_{n≥1}cos(2nt)/(4n²−1), with absolute summability uniform in t.

## Conventions

Use real angles in radians and ordinary real absolute value.

## Proof

Outline. The source argument is located at paper/sections/04-currents.tex:342-346. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.hasSum_absoluteSine` from `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/AbsoluteSine.lean:111` at `836d63c`.
- Import `GrassmannianEquidistribution.summable_absoluteSineCoeff` from `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/AbsoluteSine.lean:34` at `836d63c`.

## Open issues



## Review log
