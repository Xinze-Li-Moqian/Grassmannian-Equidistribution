---
id: GE-S3-sign
kind: step
status: statement-frozen
source: "§3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · paper/sections/03-conjugate-points.tex:40-50"
package: support
statement_inputs: [GE-D2-mode, GE-D1-admissible, GE-D2-index, GE-D1-metric, GE-D1-sphere, GE-D1-liouville, GE-D1-base, GE-D1-area, GE-D1-normal]
proof_inputs: [GE-S3-regular, GE-S3-gap]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.derivativeSign
lean_module: GrassmannianYangyang.Frozen.Paper.DerivativeSign
lean_fingerprint: n1:00000000a520be06
---

# GE-S3-sign: Pointwise vertical sign

## Statement

The imaginary derivative is at most −1/2 because csc²≥1 and the conditional mass is one. Extend to the entire smooth gap by positivity on tests.

For every such product gap the bound V Im F≤−1/2 holds pointwise throughout, hence at every time on each orbit covered by such gaps.

## Conventions

Let μ∈P_g be an invariant, reversal-symmetric probability projecting to normalized area. In oriented charts F has constant coefficient 1 and positive coefficients twice those of μ, with no negative modes. Support is closed support in S_gM.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:40–50).

~~~tex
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

Use [GE-S3-regular](GE-S3-regular.md), [GE-S3-gap](GE-S3-gap.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:40-50.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.vertical_im_le_on_gap` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Vertical.lean:76` at `836d63c`.
- Import `GrassmannianEquidistribution.im_herglotz_derivative_le` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/GapDerivative.lean:95` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_ea8b13a4ec25 | scope: statement | verdict: pass | campaign/reviews/support-gap-statement-v1.md
