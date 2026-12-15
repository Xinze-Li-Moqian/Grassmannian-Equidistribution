---
id: GE-S6-Hopf
kind: step
status: audited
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
provider_target: GrassmannianYangyang.Provider.hopfCurvature
provider_module: GrassmannianYangyang.Provider.Paper.HopfCurvature
layer: paper
audited_by: 20261215T0519Z-ddfa5701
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

### Step 1: The averaged index inequality holds for tests lifted from the base

Justification: Apply [GE-S6-hopfIndex](GE-S6-hopfIndex.md) to the fixed metric $g$ without conjugate points and a smooth real $f$ on $M$. With $F=f\circ\pi$ and $D_f(z)=df_{\pi z}(z)$, it gives the nonnegative integral of $D_f^2-(K\circ\pi)F^2$ against $m_g$. The child proves this by the segment inequality, Liouville invariance, and a rescaled compactly supported time cutoff. Independently, the base marginal clause of [GE-S2-liouville](GE-S2-liouville.md) gives $\pi_*m_g=dA_g/A_g$, where $A_g=dA_g(M)$ is finite and positive.

### Step 2: Total Gaussian curvature is nonpositive

Justification: For $f=1$, $F=1$ and $D_f=0$, so Step 1 gives $\int K\circ\pi\,dm_g\le0$. The marginal identity of Step 1 equates this integral to $A_g^{-1}\int_M K\,dA_g$. Here $A_g>0$ by full support of metric area on the nonempty surface and $A_g<\infty$ by compactness. Multiplying by $A_g$ gives the asserted sign, and equality in the unnormalized integral gives equality in the normalized integral.

### Step 3: Equality forces the curvature to vanish at every point

Justification: Assume the integral in Step 2 is zero. For any $s\in\mathbb R$ use $f_s=1+sK$, a smooth real function, with $D_{f_s}=sD_K$. Set $B=\int(K\circ\pi)^2\,dm_g\ge0$ and $A=\int(D_K^2-(K\circ\pi)^3)\,dm_g$. Expanding Step 1 and using the zero mean of $K\circ\pi$ gives $0\le -2sB+s^2 A$ for all $s$. If $B>0$, the choice $s=B/(|A|+1)>0$ gives $sA\le s|A|<B$, so the right-hand side is strictly negative. Thus $B=0$. By the base marginal, $K^2$ has integral zero against normalized area. If $K(x)\ne0$ at some $x$, continuity gives an open neighborhood on which $K^2$ is bounded below by a positive constant. Full support gives this neighborhood positive normalized area, contradicting the zero integral. Hence $K\equiv0$.

## Lean correspondence

The provider `GrassmannianYangyang.Provider.hopfCurvature` applies the frozen averaged-index inequality to $1+sK$, extracts the sign and equality from the resulting real quadratic, and uses the Liouville marginal to recover the unnormalized area integral. Full support of area then gives pointwise vanishing. Both the parent and its averaged-index child are accepted conditional on GE-X-liouville and GE-X-morseIndex.

## Open issues

- [filled] The argument in audit/CLOSING_LEMMA.md III.H replaces the citation to Hopf p. 47 in paper/sections/06-conclusion.tex:4–7. Step 3 makes the audit's equality argument explicit by evaluating the averaged index on $1+sK$ and ruling out a positive mean square.

## Review log
- 2026-12-13 | reviewer: ctx_602d5f6d18ac | scope: statement | verdict: pass | campaign/reviews/conclusion-eight-statements.md
- 2026-12-13 | reviewer: ctx_27fdd043f0ee | scope: expansion | verdict: pass | campaign/reviews/conclusion-hopf-expansion.md
- 2026-12-13 | reviewer: ctx_dee397afccc0 | scope: acceptance | verdict: pass | campaign/reviews/conclusion-hopf-acceptance.md
