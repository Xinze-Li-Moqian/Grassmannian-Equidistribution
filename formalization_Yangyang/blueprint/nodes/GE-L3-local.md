---
id: GE-L3-local
kind: lemma
status: scaffold
source: "§3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · overleaf/sections/03-conjugate-points.tex:101-109 · paper/sections/02-preliminaries.tex:168-171 · paper/sections/02-preliminaries.tex:173-247"
package: cycles
statement_inputs: [GE-D2-jet, GE-D2-return]
proof_inputs: [GE-S3-trace]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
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

Work on a symplectic transverse disk in cubic normal coordinates. Require every prefix to stay in the chart and nondegeneracy at the closing iterate.

See [GE-D2-jet](GE-D2-jet.md), [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Apply the signed primitive argument to produce a cycle in a shrinking annulus. The strict trace inequality gives hyperbolicity, and the prefix bounds keep the whole cycle in the chosen chart.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Elliptic.hyperbolic_cycles` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Proof.lean:89` at `836d63c`.
- Import `GrassmannianEquidistribution.Elliptic.small_cycle` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Proof.lean:25` at `836d63c`.

## Open issues

- [doubt] The local lemma moves from reference §2 to Overleaf §3. The normal-form proof uses a limiting phase and a signed primitive minimum. Confirm the chosen definition of first Birkhoff coefficient supplies these coordinates.

## Review log
