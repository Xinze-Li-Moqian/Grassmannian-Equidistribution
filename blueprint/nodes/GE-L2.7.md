---
id: GE-L2.7
kind: lemma
status: statement-frozen
source: "§2 lem:herglotz (overleaf/sections/02-preliminaries.tex:222) · overleaf/sections/02-preliminaries.tex:222-237 · paper/sections/03-conjugate-points.tex:22-39"
package: fourier
statement_inputs: [GE-D2-mode, GE-D1-admissible, GE-D1-metric, GE-D1-sphere, GE-D1-liouville]
proof_inputs: [GE-S2-abel, GE-S2-gap]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.abelMeans
lean_module: GrassmannianYangyang.Frozen.Paper.AbelMeans
lean_fingerprint: n1:0000000064574d08
---

# GE-L2.7: Lemma 2.7 · Radial Herglotz formula

## Statement

Let $\mu\in\mathcal P_g$ and use the Overleaf §2 convention $u=\mu$ and
$$F=1+2\sum_{k\ge1}u_k.$$
The reference edition calls the positive sum alone $u$ and writes $F=1+2u$.
In a local oriented orthonormal frame, for almost every $y$ and
$0<r<1$ the Abel means of $F$ are
$$
 F_r(y,\theta)
 =1+2\sum_{k\ge1}r^ka_k(y)e^{ik\theta}
 =\int_{S_yM}\frac{1+r e^{i(\theta-\phi)}}{1-r e^{i(\theta-\phi)}}
       \,d\mu_y(\phi).
$$
As $r\uparrow1$, $F_r\to F$ in $\mathcal D'(S_gM)$.
If an open arc $J$ satisfies $\mu_y(J)=0$ for almost every $y$
in a base chart, then on each compact subarc $J'\Subset J$ the
kernel and each of its $\theta$-derivatives converge to their values
at $r=1$ uniformly for $\theta\in J'$ and $\phi\notin J$.

## Conventions

Choose a single probability kernel version and discard one exceptional base set for its normalization, its countably many mode identities and the given gap. No base derivatives are claimed.

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-mode](GE-D2-mode.md), [GE-D1-admissible](GE-D1-admissible.md).

## Proof

Outline. On this full-measure set geometric summation works for every r and θ. GE-S2-abel gives the distributional limit. For each fixed m use GE-S2-gap uniformly before integrating against the probability supported outside J. Its supremum bound also bounds the error after integration, independently of the basepoint.

Reference argument (paper/sections/03-conjugate-points.tex:22–50).

~~~tex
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
~~~

Use [GE-S2-abel](GE-S2-abel.md), [GE-S2-gap](GE-S2-gap.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:22-39.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.angular_abel_eq` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Abel.lean:67` at `836d63c`.
- Adapt `GrassmannianEquidistribution.angular_abel_limit` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Abel.lean:103` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Surface.angular_abel_limit` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Pairing.lean:68` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Surface.pairing_on_gap` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Pairing.lean:99` at `836d63c`.

## Open issues

The reference kernel formula is paper/sections/03-conjugate-points.tex:24–30. The earlier label refers only to the definition of F.

## Review log
- 2026-12-13 | reviewer: ctx_250e214686f5 | scope: statement | verdict: pass | campaign/reviews/fourier-rules-statement-v1.md
