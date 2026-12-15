---
id: GE-S3-cover
kind: step
status: audited
source: "§3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · paper/sections/03-conjugate-points.tex:63-66"
package: support
statement_inputs: [GE-D2-cover, GE-D1-admissible, GE-D2-index, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-flow, GE-D1-jacobi]
proof_inputs: [GE-L2.2, GE-S2-segment, GE-D1-area, GE-D1-liouville, GE-D1-normal]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.liftSupport
lean_module: GrassmannianYangyang.Frozen.Paper.LiftSupport
provider_target: GrassmannianYangyang.Provider.liftSupport
provider_module: GrassmannianYangyang.Provider.Paper.LiftSupport
layer: paper
lean_fingerprint: n1:00000000f28bb470
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S3-cover: Support descent

## Statement

Local isometry lifts conjugacy, and the projected support of the lifted probability lies in the original support. Hence oriented support inclusion implies the unrestricted one.

For nonorientable M and the sheet-average lift μ̂, every lift of a conjugate direction has conjugate points and Π(supp μ̂)⊆supp μ.

## Conventions

Let μ∈P_g be an invariant, reversal-symmetric probability projecting to normalized area. In oriented charts F has constant coefficient 1 and positive coefficients twice those of μ, with no negative modes. Support is closed support in S_gM.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-cover](GE-D2-cover.md), [GE-D1-admissible](GE-D1-admissible.md), [GE-D2-index](GE-D2-index.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Expand paper/sections/03-conjugate-points.tex:63–66. Adapt `GrassmannianEquidistribution.OrientationLift.conjugateDirection` using the compact index criterion on both surfaces. Use the continuous projection and flow intertwining of `GrassmannianEquidistribution.OrientationLift.map_admissible`, obtaining the exact pushforward of the specified lift from [GE-L2.2](GE-L2.2.md).

### Step 1: Check the covering hypotheses

Justification: Let π be the orientation projection, k=π*g the prescribed metric, p its map on unit vectors and μ̂ the sheet-average lift. The base is nonempty by connectedness and every fiber has two points. The cover is Hausdorff by separating distinct base points or using disjoint sheets. Countably many evenly covered coordinate patches give second countability, and finitely many smaller patches with compact closures in such charts cover the compact base. Their closed lifts on both sheets give compactness. If the cover had a nonempty proper clopen subset, the number of its points in each fiber would be locally constant by the two sheet charts. Connectedness forces a constant count, necessarily one. Choosing that point in each fiber gives a continuous section, hence an orientation, contradicting hn. Thus the lifted surface is connected, as required for the index criterion.

### Step 2: Transport the scalar index without a change of parameter

Justification: Fix any lifted direction w. In coordinates on a sheet induced from the base, the metric coefficients agree, hence so do the Christoffel symbols, geodesic equations and scalar curvature. The projected unit-speed geodesic has initial direction p(w). Uniqueness gives p(φᵏₜw)=φᵍₜp(w) for all real t, since both flows are complete. Thus the scalar curvature divided by two along the lifted orbit agrees pointwise with that downstairs. For each smooth compactly supported real b the integrands (b′)²−Kb² agree at every t. Consequently normalIndex k w b = normalIndex g (p w) b. The scalar test on the time line requires no choice of a periodic normal frame.

### Step 3: Lift conjugate times by the negative test

Justification: Apply the forward implication of [GE-S2-segment](GE-S2-segment.md) downstairs to the conjugate-points hypothesis at p(w). Keep the resulting b, its smoothness and compact support. Step 2 makes its lifted index strictly negative. The reverse implication of [GE-S2-segment](GE-S2-segment.md) upstairs gives conjugate points for the complete geodesic from w. This works for either choice of sheet.

### Step 4: Push support down by neighborhoods

Justification: Apply the first clause of [GE-L2.2](GE-L2.2.md) to μ and its admissibility. It gives admissibility of μ̂ and the equality p_*μ̂=μ. Given w∈supp μ̂ and any open neighborhood O of p(w), continuity makes p⁻¹O an open neighborhood of w. Hence μ(O)=μ̂(p⁻¹O)>0. This proves p(w)∈supp μ and the required image inclusion. For the subsequent descent, any downstairs direction lifts by the inverse differential on a sheet. If it has conjugate points, Step 3 lets the oriented support result be applied to that lift, and the inclusion just proved projects its membership back down. The frozen conjunction itself ends before invoking oriented support.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.OrientationLift.conjugateDirection` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Index.lean:43` at `836d63c`.
- Adapt `GrassmannianEquidistribution.OrientationLift.map_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean:66` at `836d63c`.

## Open issues

- [note] The geometric transfer and measure push are available. The support consequence is used inside the proof of Lemma 3.1.

## Review log
- 2026-12-13 | reviewer: ctx_c12f887f4da6 | scope: statement | verdict: pass | campaign/reviews/support-first-statement-v1.md
- 2026-12-14 | reviewer: ctx_981f2cd27352 | scope: expansion | verdict: pass | campaign/reviews/support-cover-expansion-v1.md
- 2026-12-14 | reviewer: ctx_0e4d2e05ed05 | scope: acceptance | verdict: pass | campaign/reviews/support-cover-acceptance-v1.md
