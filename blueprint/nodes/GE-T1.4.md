---
id: GE-T1.4
kind: theorem
status: accepted
source: "§1 thm:individual (overleaf/sections/01-introduction.tex:113) · overleaf/sections/01-introduction.tex:113-120 · paper/sections/01-introduction.tex:163-170 · paper/sections/05-selection.tex:205-225 · paper/sections/06-conclusion.tex:3-16"
package: main
statement_inputs: [GE-D1-region, GE-D1-flow, GE-D1-base, GE-D1-orbit, GE-D1-reverse, GE-D1-sym, GE-D1-liouville, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S5-residual, GE-S5-distinct, GE-S6-empty, GE-S2-cont, GE-D2-radial, GE-D2-ref, GE-D4-chi]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.theorem14
lean_module: GrassmannianYangyang.Frozen.Paper.Theorem14
provider_target: GrassmannianYangyang.Provider.theorem14
provider_module: GrassmannianYangyang.Provider.Paper.Theorem14
layer: paper
lean_fingerprint: n1:0000000035db2f95
---

# GE-T1.4: Theorem 1.4 · Individual orbits on O

## Statement

There is a residual subset of $\mathcal O$ such that for every metric
$g$ in this subset there exists a sequence of geometrically distinct
closed geodesics $\gamma_j$ with
$$
 \eta_{\gamma_j}\rightharpoonup \mathfrak{m}_{g} .
$$

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. No orientability hypothesis. Residual means a meagre complement in the indicated smooth metric space. Use real continuous tests, or equivalently their complexifications by real and imaginary parts. All marked periods are positive, with full multiplicity. Distinct means distinct image sets in M. No averaging over different orbits occurs in this limit.

See [GE-D1-region](GE-D1-region.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-base](GE-D1-base.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-reverse](GE-D1-reverse.md), [GE-D1-sym](GE-D1-sym.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Discharge empty domains first. In the negative Euler case use [GE-S5-residual](GE-S5-residual.md) on one reference sphere, transport each limiting sequence back to its own metric and apply [GE-S5-distinct](GE-S5-distinct.md). This proves paper/sections/01-introduction.tex:163–170 in the relative residual filter on O.

### Step 1: A reference metric is needed only in the nonempty negative Euler case

Justification: If the type of smooth metrics is empty then its subtype O is empty. On an empty subtype the conclusion holds pointwise by elimination, hence eventually in the residual filter. Otherwise split on χ(M) from GE-D4-chi. If χ(M)≥0, [GE-S6-empty](GE-S6-empty.md) gives O=∅ and the same argument applies (paper/sections/06-conclusion.tex:3–16). For χ(M)<0 choose one smooth metric r from the nonempty type. It need not lie in O. No witness in O or global orbit choice is needed to make this choice.

### Step 2: The relative open dense sets use the same transported measures

Justification: Set Y=SᵣM and choose a metric d inducing weak convergence of probabilities on compact metrizable Y, as in paper/sections/02-preliminaries.tex:4–9. For h∈O let mʳ(h) be the pushforward of m_h by radial(h,r), and let μʳ(h,a)=referenceOrbit(r,h,a). By [GE-S2-cont](GE-S2-cont.md) restricted to O, mʳ is continuous. For each k≥1 use GE-S5-residual with this r and the condition d(μʳ(h,a),mʳ(h))<1/k for some single marked a. Its children supply the following two arguments (paper/sections/05-selection.tex:118–125,205–216).

At a witness (g,a), let ε be one third of the positive slack in that inequality. GE-S5-move at r, g, a and the ε-ball about μʳ(g,a) supplies a nearby marked witness for each sufficiently close h∈O. The other ε-ball about mʳ(g) contains mʳ(h) eventually. The triangle inequality gives openness. For density, GE-P5.3 at g gives hⱼ→g in O and μʳ(hⱼ,aⱼ)→mʳ(g). Continuity gives mʳ(hⱼ)→mʳ(g), hence the distance tends to zero and every relative neighborhood of g meets the kth locus. This is exactly the selection and motion reduction at formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Proof.lean:31–55.

### Step 3: Individual convergence returns to the actual sphere and survives extraction

Justification: The countable intersection of these relative open dense sets has meagre complement in O. At any g in the intersection choose aⱼ witnessing k=j+1 for every j≥0. The error bound 1/(j+1) gives μʳ(g,aⱼ)→mʳ(g). At this fixed g push the whole convergence forward by the single continuous map radial(r,g). By GE-D2-radial the two radial maps are inverse, so GE-D2-ref gives precisely η_{aⱼ}→m_g on S_gM. Apply GE-S5-distinct there. Its strictly increasing subsequence retains the limit and makes the sets of basepoints along the full flow orbits pairwise distinct, precisely the injectivity in the frozen conclusion (paper/sections/05-selection.tex:218–224). The optional passage to primitive representatives is unnecessary.

## Lean correspondence

Draft `GrassmannianYangyang.theorem14` in `GrassmannianYangyang.Frozen.Paper.Theorem14`. Source conclusion on the relative interior domain for every Euler characteristic. The selection and persistence premises belong in the proof. Geometric distinctness is injectivity of base images.

- Adapt `GrassmannianEquidistribution.theorem14_of_selection` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Proof.lean:31` at `836d63c`.
- Provider implementation: `GrassmannianYangyang.Provider.theorem14` in `GrassmannianYangyang.Provider.Paper.Theorem14`, assembling `GE-S6-empty` (`GrassmannianYangyang.emptyInteriorOfNonnegativeEuler`), `GE-S5-residual` (`GrassmannianYangyang.residualApproximation`), and `GE-S5-distinct` (`GrassmannianYangyang.distinctOrbitImages`).

## Open issues

- [filled] The two empty-domain branches require no reference. The negative branch takes one r for all metrics and uses GE-P5.3 and GE-S5-move through GE-S5-residual. The motion result concerns each local witness separately. No additional child or global continuous section is needed for this node.

## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
- 2026-12-14 | reviewer: ctx_432b17b6bead | scope: expansion | verdict: pass | campaign/reviews/main-T1.4-expansion-v1.md
- 2026-12-14 | reviewer: ctx_2ca4b1e092dd | scope: acceptance | verdict: pass | campaign/reviews/lead1-theorem14-acceptance-v1.md
