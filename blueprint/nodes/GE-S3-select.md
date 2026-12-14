---
id: GE-S3-select
kind: step
status: accepted
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:208-227"
package: density
statement_inputs: [GE-D1-region, GE-D2-index, GE-D2-KS, GE-D2-jet, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere, GE-D2-radial]
proof_inputs: [GE-S3-baire, GE-S1-generic, GE-C3.2, GE-T2.11, GE-L2.12, GE-L2.3, GE-S2-closed, GE-S3-selectJets, GE-D1-base, GE-D1-jacobi, GE-D1-normal, GE-D1-projected]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.selectPrimeMark
lean_module: GrassmannianYangyang.Frozen.Paper.SelectPrimeMark
provider_target: GrassmannianYangyang.Provider.selectPrimeMark
provider_module: GrassmannianYangyang.Provider.Paper.SelectPrimeMark
layer: paper
lean_fingerprint: n1:0000000030ecbc6e
---

# GE-S3-select: Smooth generic selection with a fixed test

## Statement

In every nonempty relatively open set in C select a smooth metric with generic jets and transversality and a prime orbit with a negative compact test. Keep that test even when its support spans several periods.

The selected metric, periodic mark and single test can be chosen together in each such open set, with strict negativity stable in a C² neighborhood.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-region](GE-D1-region.md), [GE-D2-index](GE-D2-index.md), [GE-D2-KS](GE-D2-KS.md), [GE-D2-jet](GE-D2-jet.md).

## Proof

Outline. Meet the two smooth residual conditions inside the open conjugate locus, then choose the conjugate periodic member and preserve its test at its prime phase.

### Step 1: Meet both residual conditions in the prescribed open set

Justification: Intersect the ambient open set $U$ with the conjugate locus, open by [GE-S2-closed](GE-S2-closed.md). It is nonempty by the metric in the hypothesis. [GE-S1-generic](GE-S1-generic.md) gives the residual set of smooth metrics admitting a single marked sequence satisfying base-equidistribution. [GE-S3-selectJets](GE-S3-selectJets.md) states that the smooth metrics with both the project generic return jets and transverse intersections are residual, using the chart smooth topology. Apply [GE-S3-baire](GE-S3-baire.md) to the sequence of residual sets using these two sets at indices $0,1$ and the whole metric space at later indices. Choose a metric $h$ from the resulting intersection.

### Step 2: Take the conjugate periodic member and its prime representative

Justification: At $h$, [GE-C3.2](GE-C3.2.md) applied to the chosen base-equidistributed sequence and the fact that $h$ is in the conjugate locus gives a periodic marked point whose full geodesic has conjugate times. Replace its marked period by the minimal positive period via the primitive periodic trajectory construction. This keeps its initial point, so the same parametrized geodesic still has conjugate points. Apply the first conjunct of [GE-L2.3](GE-L2.3.md) to obtain $b$ smooth with compact support and strict negative normal index at that same point. The function $b$ lives on the entire real line and its support is retained.

### Step 3: Extract the product neighborhood with fixed test

Justification: The persistence conjunct of [GE-L2.3](GE-L2.3.md), at $h$ with the test $b$, supplies strict negativity in the neighborhood filter of the pair consisting of $h$ in chart $C^2$ topology and the marked point on $S_hM$. Choose a product rectangle contained in this neighborhood. Its sphere factor is the required $V$ and its metric factor gives the eventual quantifier uniform over all $z$ in $V$. The index is evaluated at $R_{h,k}z$ on the sphere of the nearby metric $k$, exactly as in the frozen claim.

## Lean correspondence

Port the residual selection, choice of trajectory and phase-preserving primitive construction from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Selection.lean:49–77`. The current target additionally exposes the fixed test's product neighborhood supplied by the frozen index criterion.

## Open issues

- [note] The registered Contreras chart-to-flow translation has its own package-internal child, GE-S3-selectJets.



## Review log

- 2026-12-13 | reviewer: ctx_139ee486ebd4 | scope: statement | verdict: pass | campaign/reviews/density-statement-v2.md
- 2026-12-13 | reviewer: ctx_aad9ef20ea61 | scope: expansion | verdict: pass | campaign/reviews/density-expansion-selection-and-c2.md
- 2026-12-14 | reviewer: ctx_266e1feed8a4 | scope: acceptance | verdict: pass | campaign/reviews/lead-3-select-prime-acceptance.md
