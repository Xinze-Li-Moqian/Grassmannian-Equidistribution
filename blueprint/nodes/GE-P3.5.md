---
id: GE-P3.5
kind: proposition
status: accepted
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · overleaf/sections/03-conjugate-points.tex:112-115 · paper/sections/03-conjugate-points.tex:203-206 · paper/sections/03-conjugate-points.tex:208-329"
package: density
statement_inputs: [GE-D1-region, GE-D1-admissible, GE-D1-liouville, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S3-mark, GE-S3-open, GE-S3-approx, GE-S3-descend, GE-S2-closed, GE-S3-model, GE-S3-select, GE-S3-hyper, GE-L2.12, GE-D1-flow, GE-D1-orbit, GE-D2-KS, GE-D2-cover, GE-D2-index, GE-D2-jet, GE-D2-radial, GE-L2.3, GE-D1-base, GE-D1-jacobi]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.proposition35
lean_module: GrassmannianYangyang.Frozen.Paper.Proposition35
provider_target: GrassmannianYangyang.Provider.proposition35
provider_module: GrassmannianYangyang.Provider.Paper.Proposition35
layer: paper
lean_fingerprint: n1:00000000be9e3482
---

# GE-P3.5: Proposition 3.5 · Density of rigidity

## Statement

The set $\{g\in\mathcal C:\mathcal P_g=\{\mathfrak{m}_{g}\}\}$
is dense in $\mathcal C$.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. No orientability hypothesis. Residual means a meagre complement in the indicated smooth metric space. Use real continuous tests, or equivalently their complexifications by real and imaginary parts. All marked periods are positive, with full multiplicity.

See [GE-D1-region](GE-D1-region.md), [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Work on a compatible embedded analytic model, choose a smooth marked metric in an arbitrary relatively open part of the conjugate locus, then approximate the metric and apply analytic rigidity. Transport the dense locus back by the smooth metric homeomorphism.

### Step 1: Choose and transport to an embedded analytic model

Justification: At paper lines 309–311 choose the compatible analytic manifold $N$, the smooth diffeomorphism $\Phi:M\to N$, and the analytic embedding with injective tangent map from [GE-S3-model](GE-S3-model.md). Transport compactness, Hausdorffness, second countability and connectedness to $N$ by the diffeomorphism, and equip $N$ with its Borel measurable structure. The smooth metric pullback by $\Phi$ is a homeomorphism with inverse pullback by $\Phi^{-1}$. The metric-isometric tangent lift preserves unit speed, conjugates the flow and reversals and preserves normal index tests by curvature pullback and unchanged time. Using the Morse index characterization on both manifolds, absence of negative tests is preserved in both directions, hence the homeomorphism identifies the conjugate loci. These are the transport calculations of the original `TransferIndex.lean` and `Transfer.lean`.

### Step 2: Select the tested hyperbolic mark in an arbitrary open set on the model

Justification: Let $W$ be a nonempty relatively open set in the conjugate locus on $N$. The conjugate locus is open by [GE-S2-closed](GE-S2-closed.md), so the image of $W$ under subtype inclusion is open in the full smooth space. Apply [GE-S3-select](GE-S3-select.md) there to obtain a metric $g_0$, a prime marked orbit and one smooth compactly supported negative test $b$, together with generic jets and transverse intersections. Use [GE-S3-hyper](GE-S3-hyper.md) at $g_0$ to choose a hyperbolic mark with the same strictly negative test. [GE-L2.12](GE-L2.12.md) combines the selected jets and transverse intersections into the Kupka–Smale property. Apply [GE-S3-mark](GE-S3-mark.md) to this mark to get the designated oriented witness: the original mark if orientable, or the tested lift on the prescribed cover if nonorientable. This implements paper lines 208–265 on the smooth metrics of the model.

### Step 3: Approximate within the open set where the tested mark exists

Justification: By [GE-S3-open](GE-S3-open.md), the downstairs marked locus is open in the smooth metric topology and contains $g_0$. Intersect it with the ambient image of $W$. The smooth metric topology is induced by the product of compact-open chart derivative tests of all finite orders. A basic open set about $g_0$ inside this intersection uses finitely many such coordinates. Choose $r$ as the maximum of their orders and $2$, and use the same finite tests to obtain a chart $C^r$ neighborhood contained in the intersection. Apply [GE-S3-approx](GE-S3-approx.md) in the atlas of $N$ with the very embedding from Step 1. The resulting analytic metric belongs to the intersection, so it has the designated mark with a smooth compactly supported strict test. Step 4 uses that witness at the approximant.

### Step 4: Obtain uniqueness on the model and transfer to the original manifold

Justification: Apply [GE-S3-descend](GE-S3-descend.md) at the analytic approximant using the mark and test supplied by membership in the marked open locus. Its conclusion is exact uniqueness downstairs on $N$. The tangent lift of $\Phi$ is a probability-space isomorphism under pushforward. It conjugates flow and reversal and intertwines the base maps, and normalized area is carried to normalized area by the isometry. Hence it identifies admissible probabilities bijectively. It also carries the Liouville law to Liouville since normalized area and angular fibre probability are preserved by the isometry. Thus the metric pullback homeomorphism preserves singleton admissibility and carries density on the model conjugate locus back to the original one. The construction proves density by meeting every nonempty relatively open set.

## Lean correspondence

Port the assembly in the original `Proof.lean:34` with its explicit reductions in `Density.lean`, `Marked.lean`, `Approximation.lean` and `Transfer.lean` under `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/`. The density provider applies the frozen project results for the constituent steps. It proves the conjugate-locus transport from the curvature pullback identity, the conjugacy of the geodesic flows, and the frozen compact-test criterion. The admissible and Liouville transport uses the geometry of change of atlas.

## Open issues

- [note] Use the smooth generic stage before analytic approximation. No genericity upstairs or preservation of genericity after approximation is available.
- [filled] The frozen GE-S3-approx v2 receives the embedding chosen in Step 1 on the same analytic atlas as the approximating metric.

## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
- 2026-12-13 | reviewer: ctx_fbd791b21a55 | scope: expansion | verdict: pass | campaign/reviews/density-expansion-density-and-approx.md
- 2026-12-14 | reviewer: ctx_921cb4df706d | scope: acceptance | verdict: pass | campaign/reviews/lead-3-proposition35-acceptance.md
