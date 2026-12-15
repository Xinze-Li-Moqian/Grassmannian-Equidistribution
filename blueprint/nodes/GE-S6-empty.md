---
id: GE-S6-empty
kind: step
status: audited
source: "§6 thm:individual (overleaf/sections/01-introduction.tex:113) · overleaf/sections/06-conclusion.tex:3-3 · paper/sections/06-conclusion.tex:3-16"
package: conclusion
statement_inputs: [GE-D4-chi, GE-D1-region, GE-D1-metric]
proof_inputs: [GE-S6-Hopf, GE-S6-GB, GE-S6-flat, GE-D1-area]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.emptyInteriorOfNonnegativeEuler
lean_module: GrassmannianYangyang.Frozen.Paper.EmptyInteriorOfNonnegativeEuler
lean_fingerprint: n1:00000000cbb814b0
provider_target: GrassmannianYangyang.Provider.emptyInteriorOfNonnegativeEuler
provider_module: GrassmannianYangyang.Provider.Paper.EmptyInteriorOfNonnegativeEuler
layer: paper
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S6-empty: No interior in nonnegative Euler characteristic

## Statement

If χ(M)≥0 then O is empty. Positive characteristic excludes N, and in the zero case every metric in N is flat. Thus individual convergence on O is vacuous.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D4-chi](GE-D4-chi.md), [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Combine the sign and equality case of Hopf's inequality with Gauss–Bonnet to put the no-conjugate-points locus inside the flat locus. Apply monotonicity of interior and the conformal perturbation result. The argument follows paper/sections/06-conclusion.tex:3–16.

### Step 1: A metric without conjugate points forces zero Euler characteristic and zero total curvature

Justification: Fix a smooth metric $g$ on the compact connected surface $M$ and assume $g\in\mathcal N$. For its Gaussian curvature $K_g=\tfrac12\operatorname{Scal}_g$ and metric area $dA_g$, [GE-S6-Hopf](GE-S6-Hopf.md) gives $I_g=\int_M K_g\,dA_g\le 0$. [GE-S6-GB](GE-S6-GB.md), in the normalization of Gaussian curvature and for either orientation type, gives $I_g=2\pi\chi(M)$. Push the nonnegative integer Euler characteristic to the reals. Since $2\pi>0$, a strictly positive Euler characteristic would give $I_g>0$, contradicting Hopf's inequality. Thus $\chi(M)=0$ and $I_g=0$ whenever such a $g$ exists.

### Step 2: The no-conjugate-points locus is contained in the flat locus

Justification: For every $g\in\mathcal N$, Step 1 gives equality in [GE-S6-Hopf](GE-S6-Hopf.md). Its equality clause yields $K_g(x)=0$ for every $x\in M$. Since $\operatorname{Scal}_g(x)=2K_g(x)$, $g$ is flat in the surface curvature convention of [GE-S6-flat](GE-S6-flat.md). This proves the inclusion for all $g$ and also covers the case when $\mathcal N$ is empty.

### Step 3: The interior of the no-conjugate-points locus is empty

Justification: If $g$ were in $\mathcal O=\operatorname{int}\mathcal N$, then $g$ would be flat by Step 2 and the open neighborhood $\mathcal O$ of $g$ would consist of flat metrics by the same step. Apply [GE-S6-flat](GE-S6-flat.md) to $g$ and that neighborhood to obtain a nonflat metric in $\mathcal O$, a contradiction. Hence $\mathcal O=\varnothing$.

## Lean correspondence

The provider `GrassmannianYangyang.Provider.emptyInteriorOfNonnegativeEuler` combines the Hopf sign and equality clause with Gauss–Bonnet to force zero curvature for every metric in the locus. It uses the flatness perturbation at a hypothetical point of the interior. The proof depends on the frozen external Gauss–Bonnet stub and the Hopf and flatness proofs.


## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
- 2026-12-13 | reviewer: ctx_74c87fce152d | scope: acceptance | verdict: pass | campaign/reviews/conclusion-flat-empty-acceptance.md
