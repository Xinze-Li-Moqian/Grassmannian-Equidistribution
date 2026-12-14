---
id: GE-L3-local
kind: lemma
status: audited
source: "§3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · overleaf/sections/03-conjugate-points.tex:101-109 · paper/sections/02-preliminaries.tex:168-171 · paper/sections/02-preliminaries.tex:173-247"
package: cycles
statement_inputs: [GE-D2-jet, GE-D2-return]
proof_inputs: [GE-S3-trace]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.localHyperbolicCycle
lean_module: GrassmannianYangyang.Frozen.Paper.LocalHyperbolicCycle
lean_fingerprint: n1:00000000bd02de50
provider_target: GrassmannianYangyang.Provider.localHyperbolicCycle
provider_module: GrassmannianYangyang.Provider.Paper.LocalHyperbolicCycle
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-L3-local: Local lemma · Hyperbolic cycles near an elliptic point

## Statement

Let $\Phi$ be a smooth area-preserving local diffeomorphism of a
surface with an irrational elliptic fixed point and nonzero first
Birkhoff coefficient there. Suppose that whenever $\Phi^q(w)=w$
with $q\ge1$ and the cycle stays in the chart, $D_w\Phi^q$ has no
eigenvalue $1$. Then every neighborhood of the fixed point contains
an entire hyperbolic cycle of $\Phi$ distinct from the fixed point.

## Conventions

Use exactly the elliptic normal-form clause of GE-D2-jet, in a smooth area chart with Φ(z)=exp(i(α+b|z|²/2))z+E(z), b≠0, and vanishing Taylor coefficients of E through order three. Irrationality implies the required order-four nonresonance.

Use an irrational elliptic fixed point at zero with nonzero real twist b, rotation α, and area coordinate z=√(2s/q)e^{iθ}. Write J=[π/|b|,5π/|b|]. All O-bounds on compact annuli are uniform in θ and large integers q.

Work on a symplectic transverse disk in cubic normal coordinates. Require every prefix to stay in the chart and nondegeneracy at the closing iterate.

See [GE-D2-jet](GE-D2-jet.md), [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Follow paper/sections/02-preliminaries.tex:168–180,233–246. Adapt `GrassmannianEquidistribution.Elliptic.small_cycle` and `GrassmannianEquidistribution.Elliptic.hyperbolic_cycles` using the uniform bound on an entire cycle and the real trace criterion.

### Step 1: Apply the estimate in the supplied normal coordinates

Justification: Fix the area chart D and the given F, α, b. The order-zero jet identity gives F(0)=0. Use [GE-S3-trace](GE-S3-trace.md) with the supplied vanishing derivatives through order three, nonzero twist, irrational phase, smoothness and determinant one on D. Pass the nondegeneracy assumption for each closing iterate unchanged, including its full list of prefix conditions. Obtain a fixed C>0 and the asserted closing points for every sufficiently large q.

### Step 2: Fit all prefixes in the requested neighborhood

Justification: Given U∈𝓝(0), take ε>0 with the open ε-ball contained in U. Choose q in the preceding eventual range with q>0 and C/√q<ε, possible since √q tends to infinity. For its witness x retain x≠0 and closes q x. Every j<q satisfies ‖F^[j]x‖≤C/√q<ε, so F^[j]x lies in U and also in D by closes. A cycle containing zero would stay there by F(0)=0 and could not return to x≠0.

### Step 3: Verify the trace criterion

Justification: The signed trace is greater than two, so its absolute value is greater than two as required. Along these prefixes the derivative product has determinant one by the chain rule. Its characteristic polynomial λ²−tr λ+1 therefore has distinct positive reciprocal real roots straddling one. The least positive period divides q by Euclidean division, and its derivative raised to the corresponding power is the q-step derivative. A unit-modulus multiplier would persist under powering, so the cycle is hyperbolic also at its least period.

## Lean correspondence

The uniform radius estimate for every sufficiently large q and the strict signed trace bound replace the limiting phase argument and the multiplier conclusion. Pass to the absolute trace in the frozen target.

The provider intersects the eventual GE-S3-trace witnesses with the eventual bound on the radius, using convergence of C/√q to zero. It keeps the closing predicate, including all prefixes in the chart, and fits those prefixes in the requested neighborhood. The absolute trace is the frozen endpoint of the trace argument.

- Adapt `GrassmannianEquidistribution.Elliptic.hyperbolic_cycles` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Proof.lean:89` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Elliptic.small_cycle` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Proof.lean:25` at `836d63c`.

## Open issues

- [note] The generic jet supplier must deliver this chart convention. The local argument takes the chart as an input.

## Review log
- 2026-12-13 | reviewer: ctx_7b1d96c37203 | scope: statement | verdict: pass | campaign/reviews/cycles-bridges-statement-v1.md
- 2026-12-14 | reviewer: ctx_2615565a1713 | scope: expansion | verdict: pass | campaign/reviews/cycles-local-expansion-v1.md
- 2026-12-14 | reviewer: ctx_fc38ad9439d7 | scope: acceptance | verdict: pass | campaign/reviews/cycles-local-acceptance-v1.md
