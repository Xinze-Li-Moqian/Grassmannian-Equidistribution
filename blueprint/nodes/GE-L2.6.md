---
id: GE-L2.6
kind: lemma
status: scaffold
source: "§2 lem:positive-modes (overleaf/sections/02-preliminaries.tex:167) · overleaf/sections/02-preliminaries.tex:167-176 · overleaf/sections/02-preliminaries.tex:178-220 · paper/sections/02-preliminaries.tex:106-137"
package: fourier
statement_inputs: [GE-D2-mode, GE-D1-admissible]
proof_inputs: [GE-S2-low, GE-S2-Szego]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-L2.6: Lemma 2.6 · Positive Fourier modes

## Statement

Let $u\in\mathcal D'(S_gM)$ be real with $Xu=0$, $u_0=1$ and $u_1=0$.
Set
$$
 F=1+2\sum_{k\ge1}u_k.
$$
Then $\Re F=u$, $XF=0$, $F_0=1$ and $F_1=0$.
In particular, the hypotheses hold for $u=\mu$ whenever
$\mu\in\mathcal P_g$.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-mode](GE-D2-mode.md), [GE-D1-admissible](GE-D1-admissible.md).

## Proof

Outline. Use [GE-S2-low](GE-S2-low.md), [GE-S2-Szego](GE-S2-Szego.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:106-137.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.positive_modes` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Proof.lean:38` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.positive_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Series.lean:34` at `836d63c`.

## Open issues

- [note] Overleaf uses u for the original real distribution. The reference uses u for the strictly positive part and F=1+2u. The strict theorem also takes PSU invariance.

## Review log
