---
id: GE-S3-J
kind: step
status: statement-frozen
source: "§3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · paper/sections/03-conjugate-points.tex:52-61"
package: support
statement_inputs: [GE-D2-index, GE-D1-admissible, GE-D2-mode, GE-D1-metric, GE-D1-sphere, GE-D1-liouville, GE-D1-base, GE-D1-flow, GE-D1-jacobi]
proof_inputs: [GE-S3-sign, GE-L2.5, GE-L2.4, GE-S3-regular, GE-S2-disint]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.positiveJacobi
lean_module: GrassmannianYangyang.Frozen.Paper.PositiveJacobi
lean_fingerprint: n1:000000008152ffa5
---

# GE-S3-J: Positive global Jacobi contradiction

## Statement

The negative vertical derivative of Im F along the entire orbit solves the scalar Jacobi equation and is at least 1/2, contradicting the negative compact test.

For every direction z outside supp μ with conjugate points, the resulting solution satisfies j(t)≥1/2 for all real t, an impossibility.

## Conventions

Let μ∈P_g be an invariant, reversal-symmetric probability projecting to normalized area. In oriented charts F has constant coefficient 1 and positive coefficients twice those of μ, with no negative modes. Support is closed support in S_gM.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-index](GE-D2-index.md), [GE-D1-admissible](GE-D1-admissible.md), [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:52–61).

~~~tex
Put $h=\operatorname{Im} F$. Since $Xh=0$ in a neighborhood of
the orbit, $dh$ annihilates $X$ and is transported by the cotangent
flow there. The calculation in Section~\ref{sec:fourier} shows that
\[
 j(t)=-dh_{\varphi_t^g z}(V)
\]
solves $j''+K_g(\gamma_z(t))j=0$. By \eqref{eq:gap} it is at least
$1/2$ for every $t\in\mathbb R$. This contradicts
\eqref{eq:positive-jacobi} and the negative variation in
\eqref{eq:index}.
~~~

Use [GE-S3-sign](GE-S3-sign.md), [GE-L2.5](GE-L2.5.md), [GE-L2.4](GE-L2.4.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:52-61.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.Surface.jacobi_on_regular_locus` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/StrongTransport.lean:78` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.lemma31_oriented` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Oriented.lean:38` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_ea8b13a4ec25 | scope: statement | verdict: pass | campaign/reviews/support-gap-statement-v1.md
