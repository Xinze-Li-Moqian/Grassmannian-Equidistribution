---
id: GE-S2-gap
kind: step
status: statement-frozen
source: "§2 lem:herglotz (overleaf/sections/02-preliminaries.tex:222) · overleaf/sections/02-preliminaries.tex:233-237 · paper/sections/03-conjugate-points.tex:32-39"
package: fourier
statement_inputs: [GE-D2-mode]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.gap
lean_module: GrassmannianYangyang.Frozen.Paper.Gap
lean_fingerprint: n1:00000000eb57c747
---

# GE-S2-gap: Kernel convergence away from the pole

## Statement

For J′ compactly inside J all angular derivatives converge uniformly on J′ times the complement of J by compact separation from the pole.

For every integer m≥0 convergence of the mth angular derivative of the kernel is uniform on J′×(circle∖J), where J′ is any compact subarc of the open gap J.

## Conventions

Write z=r exp(i(θ−φ)), K=(1+z)/(1−z). For each m≥0 the asserted limit is (iz∂_z)^m K evaluated at z=exp(i(θ−φ)).

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. On [0,1]×J′×(circle∖J), 1−z never vanishes. Induction gives a polynomial numerator over (1−z)^(m+1) for the mth derivative. Uniform continuity on this compact product gives uniform convergence at r=1 separately for every m. The empty product case is vacuous.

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

The source argument is located at paper/sections/03-conjugate-points.tex:32-39.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.uniform_herglotz_on_gap` from `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Boundary.lean:137` at `836d63c`.
- Adapt `GrassmannianEquidistribution.continuousAt_angularHerglotzDerivative` from `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Boundary.lean:107` at `836d63c`.

## Open issues

None at statement level. The proof obligations above remain.

## Review log
- 2026-12-13 | reviewer: ctx_250e214686f5 | scope: statement | verdict: pass | campaign/reviews/fourier-rules-statement-v1.md
