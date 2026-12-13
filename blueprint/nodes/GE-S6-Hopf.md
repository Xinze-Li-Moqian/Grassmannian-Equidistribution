---
id: GE-S6-Hopf
kind: step
status: statement-frozen
source: "§6 thm:individual (overleaf/sections/01-introduction.tex:113) · paper/sections/06-conclusion.tex:3-7 · audit/CLOSING_LEMMA.md:234-238"
package: conclusion
statement_inputs: [GE-D1-region, GE-D1-area, GE-D1-metric]
proof_inputs: [GE-S2-segment, GE-S2-liouville]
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

Outline. Integrate the nonnegative normal index over Liouville probability using long rescaled cutoffs. Divide by the cutoff squared norm to obtain the sign. In the equality case multiply the cutoff by 1+εK_g along the orbit. After taking the long-time limit the linear term is −2ε times the mean square curvature while derivative costs are quadratic. Let ε decrease to zero and use full support.

Use audit/CLOSING_LEMMA.md III.H lines 234–238. Along each lifted geodesic apply GE-S2-segment to $b(t)=\rho(t/T)f(\varphi_t z)$ with a nonzero smooth compactly supported cutoff. Integrate in $z$ by GE-S2-liouville. The cross term integrates to zero. Divide by $T\int\rho^2$ and let $T\to\infty$ to get $\int ((Xf)^2-Kf^2)\,dm_g\ge0$. Set $f=1$ for the sign. At equality use $1+sK$ for both signs of $s$ to obtain $\int K^2\,dm_g=0$, hence flatness by full support. Parallel normals on segments suffice on either orientation type.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

- [note] The audit proof replaces the citation to Hopf p. 47.

## Review log
- 2026-12-13 | reviewer: ctx_602d5f6d18ac | scope: statement | verdict: pass | campaign/reviews/conclusion-eight-statements.md
