---
id: GE-L3.3
kind: lemma
status: scaffold
source: "§3 lem:analytic (overleaf/sections/03-conjugate-points.tex:74) · overleaf/sections/03-conjugate-points.tex:74-90 · paper/sections/03-conjugate-points.tex:84-103 · paper/sections/03-conjugate-points.tex:105-157"
package: analytic
statement_inputs: [GE-D2-wave, GE-D2-mode, GE-D2-index]
proof_inputs: [GE-S3-positive, GE-S3-clear]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-L3.3: Lemma 3.3 · One-sided analytic wavefront

## Statement

Let $g$ be a real-analytic metric on a closed oriented surface.
Suppose that $Xu=0$ and that in every local oriented analytic
angular chart
$$
 u(x,\theta)=\sum_{k\ge1}a_k(x)e^{ik\theta},
 \qquad \sup_{k\ge1}\|a_k\|_{L^\infty(K)}<\infty
$$
for each compact subset $K$ of the base chart. Then
$$
 \mathrm{WF}_A(u)\subseteq
 \bigl\{((x,v),\xi)\in T^*(S_gM)\setminus 0 :
   \xi(X_{(x,v)})=0,\ \xi(V_{(x,v)})>0\bigr\}.
$$
Moreover, $u$ is analytic near every $(x,v)\in S_gM$ for which
$\gamma_{x,v}$ admits a negative compactly supported index variation.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md), [GE-D2-mode](GE-D2-mode.md), [GE-D2-index](GE-D2-index.md).

## Proof

Outline. Use [GE-S3-positive](GE-S3-positive.md), [GE-S3-clear](GE-S3-clear.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:105-157.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.lemma33` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/Analytic.lean:38` at `836d63c`.

## Open issues

- [note] The proof uses the transport specialization of Lemma 2.9 and the strict square identity. It does not require a general analytic PDE theorem.

## Review log
