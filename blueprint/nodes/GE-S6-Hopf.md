---
id: GE-S6-Hopf
kind: step
status: statement-frozen
source: "§6 thm:individual (overleaf/sections/01-introduction.tex:113) · paper/sections/06-conclusion.tex:3-7 · audit/CLOSING_LEMMA.md:234-238"
package: conclusion
statement_inputs: [GE-D1-region, GE-D1-area, GE-D1-metric]
proof_inputs: [GE-S6-hopfIndex, GE-S2-liouville, GE-D1-liouville, GE-D1-sphere, GE-D1-base, GE-D1-admissible, GE-D1-normal]
owner: unassigned
interface_version: 1
difficulty: research
variant: project
ml: []
lean_target: GrassmannianYangyang.hopfCurvature
lean_module: GrassmannianYangyang.Frozen.Paper.HopfCurvature
lean_fingerprint: n1:000000002caa052e
---

# GE-S6-Hopf: Hopf inequality and equality case

## Statement

A compact surface without conjugate points has nonpositive total Gaussian curvature, with equality only for identically zero curvature. Use the segment index inequality on either orientation type.

Explicitly, ∫_M K_g dA_g≤0 and equality implies K_g≡0.

## Conventions

In the metric-space application N is the closed locus without conjugate points, C its complement and O its interior. Residual means having meagre complement relative to the indicated space.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-region](GE-D1-region.md), [GE-D1-area](GE-D1-area.md), [GE-D2-cover](GE-D2-cover.md).

## Proof

Outline. Follow audit/CLOSING_LEMMA.md III.H, lines 234–238, using tests lifted from the base. Average the segment index inequality against Liouville probability and send the time scale to infinity. A constant test gives the sign, and varying it in the curvature direction determines the equality case.

### Step 1: Every compactly supported real normal test has nonnegative index

Justification: Fix $g$ without conjugate points and put $K(x)=\operatorname{Scal}_g(x)/2$. For any unit vector $z$ and smooth compactly supported $b\colon\mathbb R\to\mathbb R$, [GE-S2-segment](GE-S2-segment.md) says that a strictly negative value of $\int ((b')^2-K(\pi\varphi_t z)b^2)\,dt$ implies two conjugate times on this complete geodesic. This contradicts [GE-D1-region](GE-D1-region.md). The normal index uses one parallel normal along each parameter line, available on either orientation type. The given orientation-free [GE-S2-liouville](GE-S2-liouville.md) supplies invariance of $m_g$ under every $\varphi_t$ and its base marginal $\pi_*m_g=dA_g/A_g$, where $A_g=dA_g(M)$ is finite and positive.

### Step 2: The flow derivative of a smooth base test is a continuous test on the unit bundle

Justification: For a smooth real function $f$ on $M$, write $F=f\circ\pi$ and put $D_f(z)=df_{\pi z}(z)$. The lifted flow is the velocity lift of a unit-speed geodesic. The chain rule gives $\frac{d}{dt}F(\varphi_t z)=D_f(\varphi_t z)$. Each orbitwise function is smooth. The map $D_f$ is continuous by smoothness of the tangent map of $f$ and restriction to the actual unit bundle. Both $F$ and $D_f$ are bounded there by compactness. The same holds for $K\circ\pi$ by smoothness of the scalar curvature.

### Step 3: The averaged index without a cutoff is nonnegative

Justification: Choose a nonzero smooth compactly supported real function $\rho$ on $\mathbb R$ and write $c_0=\int\rho^2>0$, $c_1=\int(\rho')^2\ge0$. For any real $T>0$ and unit $z$, set $b(t)=\rho(t/T)F(\varphi_t z)$. The product is smooth and supported in the dilated compact support of $\rho$; therefore Step 1 applies. Expand its derivative as $T^{-1}\rho'(t/T)F(\varphi_t z)+\rho(t/T)D_f(\varphi_t z)$. The resulting terms are continuous in $(t,z)$, supported in a compact product because the unit bundle is compact, and integrable for Lebesgue measure times $m_g$. Integrate the inequality in $z$ and use Fubini and invariance from Step 1 to replace each integral over $z$ of a function evaluated at $\varphi_t z$ with its time-zero integral. In the cross term the remaining time factor is proportional to $\int \rho'\rho=0$, by integrating $(\rho^2)'/2$ over an interval containing the support. Substitution $t=Tu$ in the two square terms now gives
$$0\le \frac{c_1}{T}\int F^2\,dm_g + Tc_0\int\bigl(D_f^2-(K\circ\pi)F^2\bigr)\,dm_g.$$
Divide by $Tc_0>0$ and let $T\to+\infty$. The first term divided by $Tc_0$ tends to zero and the second is fixed. Thus $\int(D_f^2-(K\circ\pi)F^2)\,dm_g\ge0$ for every smooth $f$ on $M$.

### Step 4: Total Gaussian curvature is nonpositive

Justification: For $f=1$, $F=1$ and $D_f=0$, so Step 3 gives $\int K\circ\pi\,dm_g\le0$. The marginal identity of Step 1 equates this integral to $A_g^{-1}\int_M K\,dA_g$. Here $A_g>0$ by full support of metric area on the nonempty surface and $A_g<\infty$ by compactness. Multiplying by $A_g$ gives the asserted sign, and equality in the unnormalized integral gives equality in the normalized integral.

### Step 5: Equality forces the curvature to vanish at every point

Justification: Assume the integral in Step 4 is zero. For any $s\in\mathbb R$ use $f_s=1+sK$, a smooth real function, with $D_{f_s}=sD_K$. Set $B=\int(K\circ\pi)^2\,dm_g\ge0$ and $A=\int(D_K^2-(K\circ\pi)^3)\,dm_g$. Expanding Step 3 and using the zero mean of $K\circ\pi$ gives $0\le -2sB+s^2 A$ for all $s$. If $B>0$, the choice $s=B/(|A|+1)>0$ gives $sA\le s|A|<B$, so the right-hand side is strictly negative. Thus $B=0$. By the base marginal, $K^2$ has integral zero against normalized area. If $K(x)\ne0$ at some $x$, continuity gives an open neighborhood on which $K^2$ is bounded below by a positive constant. Full support gives this neighborhood positive normalized area, contradicting the zero integral. Hence $K\equiv0$.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

- [filled] The argument in audit/CLOSING_LEMMA.md III.H replaces the citation to Hopf p. 47 in paper/sections/06-conclusion.tex:4–7. Step 5 makes the audit's equality argument explicit by evaluating the averaged index on $1+sK$ and ruling out a positive mean square.

## Review log
- 2026-12-13 | reviewer: ctx_602d5f6d18ac | scope: statement | verdict: pass | campaign/reviews/conclusion-eight-statements.md
- 2026-12-13 | reviewer: ctx_27fdd043f0ee | scope: expansion | verdict: pass | campaign/reviews/conclusion-hopf-expansion.md
