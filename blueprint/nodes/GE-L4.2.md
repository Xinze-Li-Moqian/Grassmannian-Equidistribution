---
id: GE-L4.2
kind: lemma
status: audited
source: "§4 lem:length-bound (overleaf/sections/04-currents.tex:55) · overleaf/sections/04-currents.tex:55-64 · paper/sections/04-currents.tex:207-216 · paper/sections/04-currents.tex:218-241"
package: currents
statement_inputs: [GE-D4-length, GE-D4-mass, GE-D1-region, GE-D5-conformal, GE-D1-area, GE-D1-metric, GE-D1-sphere, GE-D4-L, GE-D4-current, GE-D4-intersection]
proof_inputs: [GE-S4-count, GE-D1-base]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.currentLengthBound
lean_module: GrassmannianYangyang.Frozen.Paper.CurrentLengthBound
provider_target: GrassmannianYangyang.Provider.currentLengthBound
provider_module: GrassmannianYangyang.Provider.Paper.CurrentLengthBound
layer: paper
lean_fingerprint: n1:00000000ebd18a6b
audited_by: 20261215T0519Z-ddfa5701
---

# GE-L4.2: Lemma 4.2 · Length comparison

## Statement

If $g$ and $h$ have no conjugate points, then
$$
 \ell_h(C_g)\le\int_{S_gM}|v|_h\,d\mathcal{L}_{g}(x,v).
$$
In particular, whenever $g$ and $e^{2f}g$ have no conjugate points,
$$
 \ell_{e^{2f}g}(C_g)\le\int_M e^f\,dA_g .
$$

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-length](GE-D4-length.md), [GE-D4-mass](GE-D4-mass.md), [GE-D1-region](GE-D1-region.md), [GE-D5-conformal](GE-D5-conformal.md).

## Proof

Outline. Use the ordered mixed Liouville count to obtain the length inequality. For a conformal change rewrite the target speed as a function of the footpoint and integrate it against the projected source Liouville measure (paper/sections/04-currents.tex:218–241).

### Step 1: Keep the mixed count in the extended nonnegative range

Justification: For the supplied source and target Liouville representatives use [GE-S4-count](GE-S4-count.md) in the same auxiliary disk and with the same linked-pair transversal. Its bound is $i(C_g,C_h)\le \operatorname{ofReal}\bigl((2/\pi)I\bigr)$, where $I=\int_{S_gM}|v|_h\,dL_g(v)$. The target norm is continuous on the compact source unit sphere. It is bounded and integrable against the finite source measure, and its integral is nonnegative. The right side is finite, so the intersection mass is finite before taking the real value.

### Step 2: Apply the target length definition

Justification: Convert the extended inequality to a real inequality using finiteness and the nonnegativity of $(2/\pi)I$. The frozen length in the target metric is $(\pi/2)i(C_g,C_h)$ with $C_h$ as the second factor. Multiplication preserves the inequality because $\pi>0$, and $(\pi/2)(2/\pi)=1$. The result is $\ell_h(C_g)\le I$.

### Step 3: Compute the conformal integral by projection

Justification: For $h=e^{2f}g$, the squared target norm of a $g$-unit vector over $x$ is $e^{2f(x)}$, hence its norm is $e^{f(x)}$. The probability Liouville measure projects under the footpoint map to normalized area by `GrassmannianEquidistribution.SmoothMetric.liouville_base`. Pushforward commutes with multiplication by the finite nonnegative area mass. Multiplying the normalized projection by that mass therefore gives exactly $dA_g$, using the normalization of the area probability. The integral of $e^f$ composed with the footpoint map equals the downstairs area integral of $e^f$ by the pushforward integration identity. This test is continuous and integrable by compactness and finiteness. Substituting into Step 2 gives the conformal inequality with the stated factor.

## Lean correspondence

The candidate applies the frozen real-valued length in the target metric to the source Liouville current, using one auxiliary disk and its induced action throughout. It integrates the norm in the target metric of a source unit vector against the unnormalized source measure. For a conformal change it uses the exponential of the log length scale against the source Riemannian area.

## Open issues

- [filled] The extended mixed-count inequality supplies finiteness before the real conversion.
- [filled] The provider applies the frozen mixed-count inequality with the same ordering and normalization. Its conformal calculation gives the area marginal directly from the frozen unnormalized definition.

## Review log
- 2026-12-13 | reviewer: ctx_214295c735f2 | scope: statement | verdict: pass | campaign/reviews/currents-continuity-length-orbit-statement-v1.md
- 2026-12-13 | reviewer: ctx_2e8edb3cee52 | scope: expansion | verdict: pass | campaign/reviews/currents-tracking-and-comparison-expansion.md
- 2026-12-14 | reviewer: ctx_3405a8519713 | scope: acceptance | verdict: pass | campaign/reviews/currents-length-acceptance-v1.md
