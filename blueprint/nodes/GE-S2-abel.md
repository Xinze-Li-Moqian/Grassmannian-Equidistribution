---
id: GE-S2-abel
kind: step
status: statement-frozen
source: "§2 lem:herglotz (overleaf/sections/02-preliminaries.tex:222) · overleaf/sections/02-preliminaries.tex:222-233 · paper/sections/03-conjugate-points.tex:22-32"
package: fourier
statement_inputs: [GE-D2-mode, GE-D1-admissible, GE-D1-metric, GE-D1-sphere, GE-D1-liouville]
proof_inputs: [GE-S2-disint]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.abel
lean_module: GrassmannianYangyang.Frozen.Paper.Abel
lean_fingerprint: n1:00000000f0040484
---

# GE-S2-abel: Abel integral and limit

## Statement

For each probability conditional and 0<r<1 sum the geometric series under the integral. Rapid decay on tests yields distributional convergence as r tends up to one.

For every r∈(0,1), F_r=∫(1+r e^{i(θ−φ)})/(1−r e^{i(θ−φ)})dμ_x(φ) almost everywhere and F_r→F distributionally as r↑1.

## Conventions

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-mode](GE-D2-mode.md), [GE-D1-admissible](GE-D1-admissible.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:22–50).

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

Use [GE-S2-disint](GE-S2-disint.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:22-32.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.angular_abel_eq` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Abel.lean:67` at `836d63c`.
- Import `GrassmannianEquidistribution.angular_abel_pairing` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Abel.lean:76` at `836d63c`.
- Import `GrassmannianEquidistribution.angular_abel_limit` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Abel.lean:103` at `836d63c`.
- Import `GrassmannianEquidistribution.Surface.angular_abel_limit` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Pairing.lean:68` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_5dd555bf6c72 | scope: statement | verdict: pass | campaign/reviews/fourier-positive-statement-v1.md
