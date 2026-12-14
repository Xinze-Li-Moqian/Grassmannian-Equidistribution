---
id: GE-S2-sheet
kind: step
status: audited
source: "§2 lem:orientation-lift (overleaf/sections/02-preliminaries.tex:36) · overleaf/sections/02-preliminaries.tex:36-55 · paper/sections/02-preliminaries.tex:26-36"
package: measures
statement_inputs: [GE-D2-cover, GE-D1-area, GE-D1-flow, GE-D1-reverse, GE-D1-admissible, GE-D1-liouville, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-normal]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.orientationSheetLift
lean_module: GrassmannianYangyang.Frozen.Paper.SheetLift
provider_target: GrassmannianYangyang.Provider.orientationSheetLift
provider_module: GrassmannianYangyang.Provider.Paper.SheetLift
layer: paper
lean_fingerprint: n1:00000000afdba62f
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S2-sheet: Equal-weight lift and area factor

## Statement

Averaging over the two preimages on each continuous test produces a probability lifting the original. Flow and reversal intertwine and the upstairs area has twice the mass.

For every downstairs probability μ, Π∗μ̂=μ. If μ∈P_g then μ̂∈P_ĝ, and Π∗m_ĝ=m_g.

## Conventions

Identify Y=S_{g_*}M with S_gM by R_g(x,v)=(x,v/|v|_g). Write π for projection, ι for reversal, A_g for total area, m_g for Liouville probability and P_g for invariant, reversal-symmetric probabilities projecting to dA_g/A_g.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-cover](GE-D2-cover.md), [GE-D1-area](GE-D1-area.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-reverse, GE-D1-admissible, GE-D1-liouville](GE-D1-reverse.md).

## Proof

Outline. Use the two-sheeted covering structure of the orientation double cover $p : \widehat M \to M$ and its induced unit-tangent covering $\Pi : S_{\widehat g}\widehat M \to S_g M$ with deck involution $\tau_S$, which is a local Riemannian isometry. Establish the sheet-averaging integral formula, pushforward recovery, area doubling, normalized base-area lift, flow and reversal intertwining, admissibility of the lift, and pushforward of Liouville probability from `GrassmannianEquidistribution.OrientationLift`.

### Step 1: Establish the equal-weight integral formula and pushforward recovery

Justification: For every probability $\mu$ on $S_g M$, continuous test $f \in C(S_{\widehat g}\widehat M, \mathbb R)$, and right inverse $s$ of $\Pi$, `OrientationLift.lift_integral` evaluates $\int f\,d\widehat\mu = \int \frac{1}{2}(f(s z) + f(\tau_S(s z)))\,d\mu(z)$ using the two-sheeted conditional midpoint kernel. Applying `(OrientationLift.sphereTwoSheeted g).map_lift μ` gives $\Pi_*\widehat\mu = \mu$.

### Step 2: Establish the area factor of two and the lifted base marginal

Justification: Because $p : (\widehat M, \widehat g) \to (M, g)$ is a two-sheeted local Riemannian isometry, `OrientationLift.area_mass` gives $A_{\widehat g} = 2 A_g$. Naturality of the two-sheeted lift along $\widehat\pi : S_{\widehat g}\widehat M \to \widehat M$ and $\pi : S_g M \to M$ (`TwoSheeted.lift_natural`) combined with `OrientationLift.area_lift` shows that whenever $\pi_*\mu = dA_g/A_g$, the lift satisfies $\widehat\pi_*\widehat\mu = dA_{\widehat g}/A_{\widehat g}$.

### Step 3: Intertwine geodesic flow and reversal, and lift admissibility and Liouville

Justification: Local Riemannian isometry yields $\Pi \circ \varphi_t^{\widehat g} = \varphi_t^g \circ \Pi$ (`OrientationLift.sphereProjection_flow`) and $\Pi \circ \iota_{\widehat g} = \iota_g \circ \Pi$ (`OrientationLift.sphereProjection_reverse`). By naturality of the equal-weight lift with respect to flow, reversal, and base projection, `OrientationLift.lift_admissible` shows $\mu \in \mathcal P_g \implies \widehat\mu \in \mathcal P_{\widehat g}$. Finally, `OrientationLift.map_liouville` combines `map_angular` and `map_areaProbability` to give $\Pi_* m_{\widehat g} = m_g$.

The source argument is located at paper/sections/02-preliminaries.tex:26-36.

## Lean correspondence

Frozen candidate `GrassmannianYangyang.orientationSheetLift` in `GrassmannianYangyang.Frozen.Paper.SheetLift`. Strict library implementation using `GrassmannianYangyang.orientationCover`.

- Import `GrassmannianEquidistribution.OrientationLift.lift_integral` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean:43` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.area_mass` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Area.lean:40` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.area_lift` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Area.lean:79` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.sphereProjection_flow` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Directions.lean:73` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.sphereProjection_reverse` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Directions.lean:60` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.lift_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean:52` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.map_liouville` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean:86` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_91f5356f21ee | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch2.md
- 2026-12-13 | reviewer: ctx_640927fc2069 | scope: acceptance | verdict: pass | campaign/reviews/measures-acceptance-v1-cover.md
