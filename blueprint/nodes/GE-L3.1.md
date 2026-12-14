---
id: GE-L3.1
kind: lemma
status: formalized
source: "§3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · overleaf/sections/03-conjugate-points.tex:3-9 · paper/sections/03-conjugate-points.tex:3-12 · paper/sections/03-conjugate-points.tex:14-66"
package: support
statement_inputs: [GE-D1-admissible, GE-D1-jacobi, GE-D1-flow, GE-D1-metric, GE-D1-sphere, GE-D1-base]
proof_inputs: [GE-S3-J, GE-S3-cover, GE-S3-regular, GE-L2.4, GE-L2.2, GE-D1-area, GE-D1-liouville, GE-D1-normal, GE-D2-cover, GE-D2-index]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.supportInclusion
lean_module: GrassmannianYangyang.Frozen.Paper.SupportInclusion
provider_target: GrassmannianYangyang.Provider.supportInclusion
provider_module: GrassmannianYangyang.Provider.Paper.SupportInclusion
layer: paper
lean_fingerprint: n1:0000000000978e76
---

# GE-L3.1: Lemma 3.1 · Support on conjugate directions

## Statement

For every $g\in\mathrm{Met}^\infty(M)$ and every $\mu\in\mathcal P_g$,
$$
  \{(x,v)\in S_gM : \gamma_{x,v}\text{ has conjugate points}\}
  \subseteq \mathrm{supp}\mu.
$$

## Conventions

Let μ∈P_g be an invariant, reversal-symmetric probability projecting to normalized area. In oriented charts F has constant coefficient 1 and positive coefficients twice those of μ, with no negative modes. Support is closed support in S_gM.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-jacobi](GE-D1-jacobi.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Rewrite `GrassmannianEquidistribution.SmoothMetric.lemma31` with the individual support steps, then adapt the pointwise-to-inclusion wrapper `ExternalInputs.support`. Use paper/sections/03-conjugate-points.tex:8–20,40–66. Prove the oriented implication first for an arbitrary closed connected surface so that it applies upstairs without recursion.

### Step 1: Supply the smooth representative in the oriented case

Justification: Fix an orientation, admissible μ and a direction z with conjugate points. Suppose z lies outside support. [GE-S3-regular](GE-S3-regular.md) applied to these hypotheses gives an open W containing φₜz for every t, disjoint from the support, and a function F representing the indicated series there. Retain the entire recOn witness, including convergence of the partial sums with constant term one and doubled positive modes. These are precisely the series and pairing in [GE-S3-J](GE-S3-J.md), so apply it to this F, W and the full orbit inclusion.

### Step 2: Contradict conjugacy

Justification: The resulting function j(t)=−Im(VF(φₜz)) is smooth on ℝ, is bounded below by 1/2 at every time and satisfies j″+(scalarCurvature/2)j=0 along the projected orbit. Restrict smoothness to order two, infer strict positivity and move the curvature term to the right. The second conclusion of [GE-L2.4](GE-L2.4.md) now excludes conjugate points for that same projected curve. This contradicts the starting hypothesis and proves oriented support inclusion. For orientable M choose any orientation and apply this implication.

### Step 3: Pass to the connected orientation double cover otherwise

Justification: For nonorientable M the orientation cover is connected. Indeed a proper nonempty clopen subset would have locally constant sheet count, necessarily one by connectedness downstairs, giving a continuous choice of orientation. The cover carries the canonical orientation and the pullback metric. It is compact by lifting a finite cover by relatively compact patches whose closures lie inside evenly covered sets. Sheet charts give the remaining manifold and countability hypotheses. For any z downstairs choose a point above its base and lift its unit vector by the inverse differential of the local isometry. This gives w with p(w)=z for the prescribed sphere projection p, and witnesses nonemptiness upstairs.

### Step 4: Transfer the direction and the measure together

Justification: Take the sheet-average lift μ̂ of μ. [GE-L2.2](GE-L2.2.md) gives μ̂ admissible for the pullback metric. [GE-S3-cover](GE-S3-cover.md) applied to nonorientability and the original admissibility gives both transfer of conjugate points to w and p(supp μ̂)⊆supp μ. Steps 1–2 with the canonical orientation upstairs put w in supp μ̂. Projecting gives z∈supp μ. The argument started with an arbitrary member of the conjugate-direction set, proving the required inclusion.

## Lean correspondence

Relative to registered literature inputs.

Provider implementation: `GrassmannianYangyang.Provider.supportInclusion` in `GrassmannianYangyang.Provider.Paper.SupportInclusion` follows Steps 1–4 directly: on any oriented closed connected surface, `GrassmannianYangyang.regular` (`GE-S3-regular`), `GrassmannianYangyang.positiveJacobi` (`GE-S3-J`), and `GrassmannianYangyang.positiveJacobiSolutions` (`GE-L2.4`) contradict conjugacy outside support (Steps 1–2); in the nonorientable case, `GrassmannianEquidistribution.OrientationLift.connected` and `GrassmannianEquidistribution.OrientationLift.sphereTwoSheeted` lift each conjugate direction to the connected orientation double cover with `GrassmannianEquidistribution.OrientationLift.canonical` (Step 3), while `GrassmannianYangyang.orientationDoubleCover` (`GE-L2.2`) and `GrassmannianYangyang.liftSupport` (`GE-S3-cover`) lift admissibility and descend closed support (Step 4).

- Import `GrassmannianEquidistribution.SmoothMetric.lemma31` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Proof.lean:36` at `836d63c`.
- Adapt `ExternalInputs.support` from `formalization/ExternalInputs/SupportApplications.lean:33` at `836d63c`.

Registered scope of the proposed route includes `ExternalInputs.blpExpansion`, `ExternalInputs.blpSingularSupport`, `ExternalInputs.blpSmoothProjection`, `ExternalInputs.blpSzego`, `ExternalInputs.liouville`, `ExternalInputs.morseIndex`.

## Open issues

- [note] The Overleaf proof stops at line 63. Use the reference gap inequality and orientation descent.

## Review log
- 2026-12-13 | reviewer: ctx_c12f887f4da6 | scope: statement | verdict: pass | campaign/reviews/support-first-statement-v1.md
- 2026-12-14 | reviewer: ctx_cd4027f9ae34 | scope: expansion | verdict: pass | campaign/reviews/support-L31-expansion-v1.md
- 2026-12-14 | reviewer: ctx_86c0f29a278a | scope: acceptance | verdict: pass | campaign/reviews/lead2-l31-acceptance-v1.md
