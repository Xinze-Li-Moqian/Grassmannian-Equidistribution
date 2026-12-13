---
id: GE-S2-gap
kind: step
status: statement-specified
source: "§2 lem:herglotz (overleaf/sections/02-preliminaries.tex:222) · overleaf/sections/02-preliminaries.tex:233-237 · paper/sections/03-conjugate-points.tex:32-39"
package: fourier
statement_inputs: [GE-D2-mode]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-gap: Kernel convergence away from the pole

## Statement

For J′ compactly inside J all angular derivatives converge uniformly on J′ times the complement of J by compact separation from the pole.

For every integer m≥0 convergence of the mth angular derivative of the kernel is uniform on J′×(circle∖J), where J′ is any compact subarc of the open gap J.

## Conventions

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:31–39).

~~~tex
The left side tends to $F$ in distributions by rapid decay of
the test coefficients. On every $J'\Subset J$ the denominator on
the right stays uniformly away from zero for $\phi\notin J$ as
$r\uparrow1$. The kernel and its angular derivatives thus converge
uniformly there. Bounded convergence therefore identifies the limit
in distributions with the boundary value of the integral on
$U\times J'$. Both representatives are smooth in the angle for
almost every $x$. Thus for almost every $x$ the identity and its
angular derivative hold for every $\theta\in J'$, giving
~~~

The source argument is located at paper/sections/03-conjugate-points.tex:32-39.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.uniform_herglotz_on_gap` from `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Boundary.lean:137` at `836d63c`.
- Adapt `GrassmannianEquidistribution.continuousAt_angularHerglotzDerivative` from `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Boundary.lean:107` at `836d63c`.

## Open issues

- [doubt] Check the full all-derivatives assertion separately from the first derivative needed in §3.

## Review log
