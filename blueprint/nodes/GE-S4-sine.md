---
id: GE-S4-sine
kind: step
status: statement-frozen
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:342-346"
package: angular
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.sineSeries
lean_module: GrassmannianYangyang.Frozen.Paper.SineSeries
lean_fingerprint: n1:000000009ab4d5de
---

# GE-S4-sine: Absolutely summable sine series

## Statement

For every real t, abs(sin t)=2/π−(4/π)Σ_{n≥1}cos(2nt)/(4n²−1), with absolute summability uniform in t.

The series converges absolutely and uniformly on ℝ.

## Conventions

For the normalized angular Haar measure the coefficients at ±2n, n≥1, are each −2/(π(4n²−1)). Pair them by absolute convergence to obtain the cosine coefficient −4/(π(4n²−1)) (paper/sections/04-currents.tex:342–346).

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

Use real angles in radians and ordinary real absolute value.

## Proof

Outline. Evenness and π-periodicity leave only cos(2nt). Integrate sin t times cos(2nt) on [0,π] by product-to-sum. The coefficients are summable, so continuous Fourier uniqueness identifies the uniform sum.

The source argument is located at paper/sections/04-currents.tex:342-346.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.hasSum_absoluteSine` from `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/AbsoluteSine.lean:111` at `836d63c`.
- Import `GrassmannianEquidistribution.summable_absoluteSineCoeff` from `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/AbsoluteSine.lean:34` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_534e4deb1cf6 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v1.md
