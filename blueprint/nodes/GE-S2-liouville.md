---
id: GE-S2-liouville
kind: step
status: audited
source: "§2 lem:closed-graph (overleaf/sections/02-preliminaries.tex:23) · overleaf/sections/02-preliminaries.tex:29-33 · paper/sections/02-preliminaries.tex:11-13"
package: measures
statement_inputs: [GE-D1-admissible, GE-D1-liouville, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-X-liouville, GE-L2.2, GE-D1-area, GE-D1-base, GE-D1-normal, GE-D2-cover]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.liouvilleMemAdmissible
lean_module: GrassmannianYangyang.Frozen.Paper.LiouvilleAdmissible
provider_target: GrassmannianYangyang.Provider.liouvilleMemAdmissible
provider_module: GrassmannianYangyang.Provider.Paper.LiouvilleAdmissible
layer: paper
lean_fingerprint: n1:0000000059e2c468
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S2-liouville: Liouville membership without orientability

## Statement

Liouville probability belongs to the admissible fibre at each metric. On a nonorientable base apply invariance on the connected cover and push down.

For every smooth g, m_g∈P_g.

## Conventions

Identify Y=S_{g_*}M with S_gM by R_g(x,v)=(x,v/|v|_g). Write π for projection, ι for reversal, A_g for total area, m_g for Liouville probability and P_g for invariant, reversal-symmetric probabilities projecting to dA_g/A_g.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Split into orientable and nonorientable cases for the closed connected surface $M$. On an orientable surface apply the frozen external stub [GE-X-liouville](GE-X-liouville.md) directly; on a nonorientable surface apply [GE-X-liouville](GE-X-liouville.md) to the connected orientation double cover $(\widehat M, \widehat g)$ and push admissibility and Liouville probability downstairs via [GE-L2.2](GE-L2.2.md).

### Step 1: Handle the orientable case directly from GE-X-liouville

Justification: If $M$ is orientable (`TauCeti.Orientable 𝓘(ℝ, B) M`), `SmoothMetric.orientation_of_orientable` supplies an orientation $o$ on $M$. Combining $o$ with the frozen external stub [GE-X-liouville](GE-X-liouville.md) (`externalLiouville B M`) in `SmoothMetric.liouville_admissible_oriented` proves $m_g \in \mathcal P_g$ (reversal invariance and normalized area projection hold unconditionally from the angular definition of $m_g$, and flow invariance follows from unnormalized Liouville invariance).

### Step 2: Lift to the connected orientation double cover in the nonorientable case

Justification: If $M$ is nonorientable, since $M$ is connected, `OrientationLift.connected` proves that the orientation double cover $\widehat M = \mathrm{OrientationCover}(\mathcal I(\mathbb R, B), M)$ is connected (hence nonempty) and carries its canonical orientation `OrientationLift.canonical B M`. Instantiating the two-universe frozen external stub [GE-X-liouville](GE-X-liouville.md) at `(B, OrientationCover 𝓘(ℝ, B) M)` in `SmoothMetric.liouville_admissible_oriented` yields $m_{\widehat g} \in \mathcal P_{\widehat g}$.

### Step 3: Push admissibility and Liouville probability downstairs via GE-L2.2

Justification: Apply [GE-L2.2](GE-L2.2.md) (`orientationDoubleCover g`). Its Liouville pushforward conjunct identifies $m_g = \Pi_* m_{\widehat g}$, and its admissible pushforward conjunct sends $m_{\widehat g} \in \mathcal P_{\widehat g}$ to $\Pi_* m_{\widehat g} \in \mathcal P_g$, concluding $m_g \in \mathcal P_g$.

The detailed argument is located at paper/sections/02-preliminaries.tex:11-13.

## Lean correspondence

Frozen candidate `GrassmannianYangyang.liouvilleMemAdmissible` in `GrassmannianYangyang.Frozen.Paper.LiouvilleAdmissible`. Relative to registered literature inputs (`GE-X-liouville`) and `GE-L2.2`.

- Import `GrassmannianEquidistribution.SmoothMetric.liouville_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Invariance.lean:37` at `836d63c`.
- Adapt `ExternalInputs.liouville_mem` from `formalization/ExternalInputs/SupportApplications.lean:29` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_96513bc5d4e0 | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch1.md
- 2026-12-13 | reviewer: ctx_640927fc2069 | scope: acceptance | verdict: pass | campaign/reviews/measures-acceptance-v1-cover.md
