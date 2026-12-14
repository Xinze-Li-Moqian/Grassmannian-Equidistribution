---
id: GE-S2-persist
kind: step
status: accepted
source: "§2 lem:index-criterion (overleaf/sections/02-preliminaries.tex:90) · overleaf/sections/02-preliminaries.tex:90-97 · paper/sections/02-preliminaries.tex:56-60"
package: jacobi
statement_inputs: [GE-D2-index, GE-D2-radial, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-reverse]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: generalized
ml: []
lean_target: GrassmannianYangyang.normalIndexPersistence
lean_module: GrassmannianYangyang.Frozen.Paper.NormalIndexPersistence
lean_fingerprint: n1:00000000c5eabb9e
provider_target: GrassmannianYangyang.Provider.normalIndexPersistence
provider_module: GrassmannianYangyang.Provider.Paper.NormalIndexPersistence
layer: paper
audited_by: milestone-20261214T0209Z-690435c4
---

# GE-S2-persist: Fixed-test persistence and transport

## Statement

For each z ∈ S_gM and b ∈ C_c^∞(ℝ) with Iγ_z(b,b)<0, there are neighborhoods U of z and W of g (C²) such that for w ∈ U and h ∈ W the same test is negative on the h-geodesic issued from w/|w|_h. Negative-test existence is invariant under all time shifts and reversal.

## Conventions

Here γ_z(t)=π(φ_t^g z), g is smooth and K=K_g ∘ γ. Tests are real and the normal need not descend to the closed orbit. Reversal is an additional consequence of the same substitution.

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D2-index](GE-D2-index.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. With $b$ fixed, the curvature along the radially identified
geodesic varies continuously in the chart C² topology. The resulting index
integral is continuous on a common compact support. Time shifts and reversal
correspond to changes of variables in the real-line integral.

### Step 1: The fixed-test index is continuous near the reference pair

Justification: Use the given $g$ as reference. At parameter $(h,w)$, where
$w\in S_gM$, take the $h$-geodesic from $\operatorname{radial}_{g\to h}(w)$.
Continuous dependence of the spray flow and continuity of radial
normalization make the orbit basepoint continuous in $(h,w,t)$ for the
chart C² topology. Scalar curvature is continuous in $(h,x)$ in this
topology because it is calculated from the first two metric derivatives
and the inverse of the positive definite metric. The integrand is therefore
jointly continuous. Both $b$ and $b'$ vanish off the topological support of
$b$. Integration of continuous functions with that common compact support
yields the continuity stated by `continuous_normalIndex_C2` for the smooth
compact test.

### Step 2: The same test persists under nearby changes

Justification: The map $\operatorname{radial}_{g\to g}$ is the identity, so
the index at $(g,z)$ is the given negative number. The inverse image of the
open negative half-line is a neighborhood of $(g,z)$ in the chart C² metric
topology times $S_gM$. This is the required eventual inequality for the same
test $b$.

### Step 3: A time shift or reversal preserves existence of a test

Justification: At $\varphi^g_s z$, use $t\mapsto b(t+s)$. Its index equals the
original index by the flow law and translation invariance of Lebesgue
measure. At the reversed direction, use $t\mapsto b(-t)$. Reversal gives the
same curve with time replaced by $-t$. The sign on the derivative of the
reflected test disappears when squared, and reflection preserves Lebesgue
measure. The pullbacks preserve smoothness and compact support. Applying
the inverse time shift or applying reversal twice proves the converse in
each case.

## Lean correspondence

`GrassmannianYangyang.Provider.normalIndexPersistence` supplies the frozen theorem
by definitional equality. Steps 1–2 use `normalIndex_persists` in the chart C²
topology, which applies `continuous_normalIndex_C2`. Step 3 uses
`negativeIndex_flow` and `negativeIndex_reverse` for the two equivalences.

- Import `GrassmannianEquidistribution.SmoothMetric.continuous_normalIndex_C2` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Persistence.lean:33` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.normalIndex_persists` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Persistence.lean:58` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.negativeIndex_flow` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Invariance.lean:41` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.negativeIndex_reverse` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Invariance.lean:48` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_757a333626db | scope: statement | verdict: pass | campaign/reviews/jacobi-index-children-statements.md
- 2026-12-13 | reviewer: ctx_92122155f376 | scope: acceptance | verdict: pass | campaign/reviews/jacobi-five-proofs-acceptance.md
