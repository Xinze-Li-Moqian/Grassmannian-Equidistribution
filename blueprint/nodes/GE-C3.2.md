---
id: GE-C3.2
kind: corollary
status: accepted
source: "§3 cor:negative (overleaf/sections/03-conjugate-points.tex:67) · overleaf/sections/03-conjugate-points.tex:67-71 · paper/sections/03-conjugate-points.tex:68-72 · paper/sections/03-conjugate-points.tex:74-81"
package: support
statement_inputs: [GE-D1-metric, GE-D1-flow, GE-D1-orbit, GE-D1-projected, GE-D1-base, GE-D1-normal, GE-D1-region, GE-D1-jacobi, GE-D1-sphere]
proof_inputs: [GE-L3.1, GE-S3-cluster, GE-S3-hit, GE-D1-admissible, GE-D1-reverse, GE-D1-sym]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.conjugateMember
lean_module: GrassmannianYangyang.Frozen.Paper.ConjugateMember
lean_fingerprint: n1:00000000eb863235
provider_target: GrassmannianYangyang.Provider.conjugateMember
provider_module: GrassmannianYangyang.Provider.Paper.ConjugateMember
layer: paper
---

# GE-C3.2: Corollary 3.2 · A conjugate closed orbit

## Statement

If $g\in\mathcal C$ admits a base-equidistributed sequence of closed
geodesics, then one member of the sequence has conjugate points
along its complete geodesic.

## Conventions

Let μ∈P_g be an invariant, reversal-symmetric probability projecting to normalized area. In oriented charts F has constant coefficient 1 and positive coefficients twice those of μ, with no negative modes. Support is closed support in S_gM.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-base](GE-D1-base.md), [GE-D1-normal](GE-D1-normal.md), [GE-D1-region](GE-D1-region.md).

## Proof

Outline. Follow paper/sections/03-conjugate-points.tex:68–81. Rewrite `GrassmannianEquidistribution.corollary32` and adapt `ExternalInputs.negative` to the explicit subsequence witness and the given marked sequence.

### Step 1: Choose a direction and a cluster

Justification: Unfold NoConjugatePoints as the universal assertion that every unit direction has a complete geodesic without conjugate points. Its negation supplies z whose complete projected orbit has conjugate points. Apply [GE-S3-cluster](GE-S3-cluster.md) to the base-equidistribution hypothesis for γ. Choose μ and its strictly increasing subsequence witnessing convergence of the symmetrized period-weighted averages, then use the universal clause of that result on this same witness to get μ∈P_g.

### Step 2: Locate z in the limiting support

Justification: Apply [GE-L3.1](GE-L3.1.md) at g to μ with this admissibility proof. Since z belongs to its conjugate-direction set, z∈supp μ. Pair this membership with the conjugate-points witness from Step 1.

### Step 3: Return an index of the original sequence

Justification: Apply [GE-S3-hit](GE-S3-hit.md) to γ, μ, the cluster witness and the support witness. The averages coincide term for term, including the range through n and the original marked periods. The resulting index j refers to γ itself, with conjugate points on the whole real-time geodesic from γ(j).point. This is exactly the desired existential claim.

## Lean correspondence

Native provider proof in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ConjugateMember.lean` (`GrassmannianYangyang.Provider.conjugateMember`), importing only the frozen geometry definitions and the three frozen proof inputs `GrassmannianYangyang.Frozen.Paper.SupportInclusion` (`GE-L3.1`), `GrassmannianYangyang.Frozen.Paper.AdmissibleClusters` (`GE-S3-cluster`), and `GrassmannianYangyang.Frozen.Paper.ConjugateHit` (`GE-S3-hit`), with no `Paper.Section03.*` or `ExternalInputs.*` imports.

- Step 1 (conjugate direction and admissible cluster): extracts a direction `z : UnitSphere g` with `HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))` from `¬ NoConjugatePoints g` by contradiction, and applies `GrassmannianYangyang.admissibleClusters` to the base-equidistribution hypothesis to obtain a cluster measure `μ ∈ admissible g`.
- Step 2 (support membership): applies `GrassmannianYangyang.supportInclusion` to `μ ∈ admissible g` to place `z ∈ (μ : Measure (UnitSphere g)).support`.
- Step 3 (hit in the original sequence): applies `GrassmannianYangyang.conjugateHit` to the cluster witness and the support witness to produce `n : ℕ` with `HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t (γ n).point))`.

Conditional strictly on the registered upstream external stubs inherited through `GE-L3.1` and `GE-S3-hit`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_c12f887f4da6 | scope: statement | verdict: pass | campaign/reviews/support-first-statement-v1.md
- 2026-12-14 | reviewer: ctx_ae3edacd4dac | scope: acceptance | verdict: pass | campaign/reviews/support-c32-acceptance-v1.md
