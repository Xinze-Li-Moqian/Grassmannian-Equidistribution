---
id: GE-C3.2
kind: corollary
status: statement-frozen
source: "§3 cor:negative (overleaf/sections/03-conjugate-points.tex:67) · overleaf/sections/03-conjugate-points.tex:67-71 · paper/sections/03-conjugate-points.tex:68-72 · paper/sections/03-conjugate-points.tex:74-81"
package: support
statement_inputs: [GE-D1-metric, GE-D1-flow, GE-D1-orbit, GE-D1-projected, GE-D1-base, GE-D1-normal, GE-D1-region, GE-D1-jacobi, GE-D1-sphere]
proof_inputs: [GE-L3.1, GE-S3-cluster, GE-S3-hit]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.conjugateMember
lean_module: GrassmannianYangyang.Frozen.Paper.ConjugateMember
lean_fingerprint: n1:00000000eb863235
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

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.corollary32` from `formalization/GrassmannianEquidistribution/Paper/Section03/Corollary_3_2/Proof.lean:59` at `836d63c`.
- Adapt `ExternalInputs.negative` from `formalization/ExternalInputs/SupportApplications.lean:45` at `836d63c`.

Registered scope of the proposed route includes `ExternalInputs.blpExpansion`, `ExternalInputs.blpSingularSupport`, `ExternalInputs.blpSmoothProjection`, `ExternalInputs.blpSzego`, `ExternalInputs.liouville`, `ExternalInputs.morseIndex`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_c12f887f4da6 | scope: statement | verdict: pass | campaign/reviews/support-first-statement-v1.md
