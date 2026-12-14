---
id: GE-S3-gap
kind: step
status: statement-frozen
source: "§3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · overleaf/sections/03-conjugate-points.tex:24-44 · paper/sections/03-conjugate-points.tex:22-48"
package: support
statement_inputs: [GE-D2-mode, GE-D1-admissible, GE-D1-metric, GE-D1-sphere, GE-D1-liouville, GE-D1-base, GE-D1-area, GE-D1-normal]
proof_inputs: [GE-S2-disint, GE-L2.7]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.gapIdentity
lean_module: GrassmannianYangyang.Frozen.Paper.GapIdentity
lean_fingerprint: n1:0000000035cc083f
---

# GE-S3-gap: Boundary value on a support gap

## Statement

On a product gap the conditionals give the angular interval zero mass almost everywhere. Away from its ends the Abel integral identifies F with the integral of i cot((θ−φ)/2), with vertical derivative obtained under the integral.

In any product gap U×J where F is smooth, for each J′ compactly contained in J, F(x,θ)=i∫cot((θ−φ)/2)dμ_x(φ) for almost every x∈U and all θ∈J′, also after one angular derivative.

## Conventions

Let μ∈P_g be an invariant, reversal-symmetric probability projecting to normalized area. In oriented charts F has constant coefficient 1 and positive coefficients twice those of μ, with no negative modes. Support is closed support in S_gM.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-mode](GE-D2-mode.md), [GE-D1-admissible](GE-D1-admissible.md).

## Proof

Outline. Use F=1+2p with p the strict positive projection. On compact subintervals of J the kernel and its θ derivative converge uniformly off J. Equality as distributions gives equality almost everywhere for each representative. Fubini and angular continuity give both identities for all angles on one full-measure base set, by a countable exhaustion (paper/sections/03-conjugate-points.tex:22–48).

Reference argument (paper/sections/03-conjugate-points.tex:22–48).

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
~~~

Use GE-S2-disint to discard the null set of basepoints. GE-L2.7 gives the Abel integral and uniform convergence of the kernel and its first angular derivative on every compact subarc of the gap. Pass to the distributional limit and differentiate under the integral.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Surface.pairing_on_gap` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Pairing.lean:99` at `836d63c`.
- Import `GrassmannianEquidistribution.angularIntegral_distribution_eq` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/BoundaryValue.lean:104` at `836d63c`.
- Import `GrassmannianEquidistribution.Surface.derivative_pairing_on_gap` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/FiberIntegration.lean:76` at `836d63c`.

## Open issues

- [note] Use test-pairing convergence and the first derivative directly. The all-orders formulation of Lemma 2.7 is a separate target.

## Review log
- 2026-12-13 | reviewer: ctx_ea8b13a4ec25 | scope: statement | verdict: pass | campaign/reviews/support-gap-statement-v1.md
