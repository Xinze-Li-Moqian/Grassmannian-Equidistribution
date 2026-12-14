---
id: GE-L3.1
kind: lemma
status: statement-frozen
source: "§3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · overleaf/sections/03-conjugate-points.tex:3-9 · paper/sections/03-conjugate-points.tex:3-12 · paper/sections/03-conjugate-points.tex:14-66"
package: support
statement_inputs: [GE-D1-admissible, GE-D1-jacobi, GE-D1-flow, GE-D1-metric, GE-D1-sphere, GE-D1-base]
proof_inputs: [GE-S3-J, GE-S3-cover, GE-S3-regular, GE-L2.4, GE-L2.2]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.supportInclusion
lean_module: GrassmannianYangyang.Frozen.Paper.SupportInclusion
lean_fingerprint: n1:0000000000978e76
---

# GE-L3.1: Lemma 3.1 · Support on conjugate directions

## Statement

For every $g\in\mathrm{Met}^\infty(M)$ and every $\mu\in\mathcal P_g$,
$$
  \{(x,v)\in S_gM : \gamma_{x,v}\text{ has conjugate points}\}
  \subseteq \mathrm{supp}\mu.
$$

## Conventions

Let μ∈P_g be an invariant, reversal-symmetric probability projecting to normalized area. In oriented charts F has constant coefficient 1 and positive coefficients twice those of μ, with no negative modes. Support is closed support in S_gM.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-jacobi](GE-D1-jacobi.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:15–65).

~~~tex
Assume first that $M$ is oriented and form $F$ as in
\eqref{eq:herglotz}. Suppose that $z\notin\supp\mu$ and that
$\gamma_z$ has conjugate points. The complement of the support is
open and invariant. Since $F_0=1$ and $F_1=0$, the regularity
theorem in Section~\ref{sec:fourier} makes $F$ smooth near every
point of the orbit of $z$.

Around any such point take a product chart $U\times J$ in this
smooth locus disjoint from the support. For almost every $x\in U$
we have $\mu_x(J)=0$. By \eqref{eq:disintegration}, for $0<r<1$
the angular Abel means of $F$ are
\[
 1+2\sum_{k\ge1}r^ka_k(x)e^{ik\theta}
   =\int\frac{1+r e^{i(\theta-\phi)}}
              {1-r e^{i(\theta-\phi)}}\,d\mu_x(\phi).
\]
The left side tends to $F$ in distributions by rapid decay of
the test coefficients. On every $J'\Subset J$ the denominator on
the right stays uniformly away from zero for $\phi\notin J$ as
$r\uparrow1$. The kernel and its angular derivatives thus converge
uniformly there. Bounded convergence therefore identifies the limit
in distributions with the boundary value of the integral on
$U\times J'$. Both representatives are smooth in the angle for
almost every $x$. Thus for almost every $x$ the identity and its
angular derivative hold for every $\theta\in J'$, giving
\begin{equation}\label{eq:gap}
 \begin{aligned}
 F(x,\theta)&=i\int\cot\!\left(\frac{\theta-\phi}{2}\right)
                                  d\mu_x(\phi),\\
 V\operatorname{Im} F(x,\theta)
   &=-\frac12\int\csc^2\!\left(\frac{\theta-\phi}{2}\right)
                                  d\mu_x(\phi)\le-\frac12 .
 \end{aligned}
\end{equation}
The inequality uses that $\mu_x$ has mass one. By smoothness it
holds everywhere along the orbit.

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

On a nonorientable surface, use the lift of $\mu$ from
Section~\ref{sec:measures}. Conjugate points lift by local isometry
and the image of the lifted support lies in $\supp\mu$.
~~~

Use [GE-S3-J](GE-S3-J.md), [GE-S3-cover](GE-S3-cover.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:14-66.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.lemma31` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Proof.lean:36` at `836d63c`.
- Adapt `ExternalInputs.support` from `formalization/ExternalInputs/SupportApplications.lean:33` at `836d63c`.

Registered scope of the proposed route includes `ExternalInputs.blpExpansion`, `ExternalInputs.blpSingularSupport`, `ExternalInputs.blpSmoothProjection`, `ExternalInputs.blpSzego`, `ExternalInputs.liouville`, `ExternalInputs.morseIndex`.

## Open issues

- [note] The Overleaf proof stops at line 63. Use the reference gap inequality and orientation descent.

## Review log
- 2026-12-13 | reviewer: ctx_c12f887f4da6 | scope: statement | verdict: pass | campaign/reviews/support-first-statement-v1.md
