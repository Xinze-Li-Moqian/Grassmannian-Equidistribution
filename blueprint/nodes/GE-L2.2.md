---
id: GE-L2.2
kind: lemma
status: audited
source: "§2 lem:orientation-lift (overleaf/sections/02-preliminaries.tex:36) · overleaf/sections/02-preliminaries.tex:36-59 · paper/sections/02-preliminaries.tex:26-38"
package: measures
statement_inputs: [GE-D2-cover, GE-D1-admissible, GE-D1-normal, GE-D1-liouville, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-area]
proof_inputs: [GE-S2-sheet, GE-D1-flow, GE-D1-reverse]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.orientationDoubleCover
lean_module: GrassmannianYangyang.Frozen.Paper.OrientationDoubleCover
provider_target: GrassmannianYangyang.Provider.orientationDoubleCover
provider_module: GrassmannianYangyang.Provider.Paper.OrientationDoubleCover
layer: paper
lean_fingerprint: n1:000000007d61133b
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-L2.2: Lemma 2.2 · Orientation double cover

## Statement

Suppose $M$ is nonorientable. Let $p:\widehat M\to M$ be its connected
orientation double cover, $\widehat g=p^*g$ and
$\Pi:S_{\widehat g}\widehat M\to S_gM$ the induced covering.
For $\mu\in\mathcal P_g$ the equal-weight lift defined on continuous
tests $\psi$ by
$$
 \int_{S_{\widehat g}\widehat M}\psi\,d\widehat\mu
 =\int_{S_gM}\frac12
   \sum_{\Pi(\widehat x,\widehat v)=(x,v)}
       \psi(\widehat x,\widehat v)\,d\mu(x,v)
$$
belongs to $\mathcal P_{\widehat g}$. With $\widehat\pi$ the base
projection upstairs,
$$
 \widehat\pi_*\widehat\mu
 =\frac{dA_{\widehat g}}{2A_g}
 =\frac{dA_{\widehat g}}{A_{\widehat g}},\qquad
 \Pi_*\widehat\mu=\mu,\qquad
 \Pi_*\mathfrak{m}_{\widehat g}=\mathfrak{m}_{g}.
$$
In particular, uniqueness of the admissible probability upstairs
implies uniqueness downstairs.

## Conventions

Project addition (needed by GE-S2-liouville): besides lifting μ ∈ P_g to μ̂ ∈ P_ĝ, pushforward along the local isometry Π sends every ν ∈ P_ĝ to Π_*ν ∈ P_g; this descends m_ĝ ∈ P_ĝ to m_g ∈ P_g. If the Lean statement includes it as a conjunct, the statement review checks it as this labelled addition.

Identify Y=S_{g_*}M with S_gM by R_g(x,v)=(x,v/|v|_g). Write π for projection, ι for reversal, A_g for total area, m_g for Liouville probability and P_g for invariant, reversal-symmetric probabilities projecting to dA_g/A_g.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-cover](GE-D2-cover.md), [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-normal](GE-D1-normal.md), [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Assemble the orientation double cover lift, base-marginal identity, area doubling, and Liouville pushforward from [GE-S2-sheet](GE-S2-sheet.md), combine with the pushforward of admissible probabilities along the local isometry $\Pi$, and deduce that admissible uniqueness upstairs descends to admissible uniqueness downstairs.

### Step 1: Assemble lifting, base marginal, area doubling, and Liouville pushforward from GE-S2-sheet

Justification: Apply [GE-S2-sheet](GE-S2-sheet.md) (`orientationSheetLift g`). For any $\mu \in \mathcal P_g$, its conjuncts directly provide $\widehat\mu \in \mathcal P_{\widehat g}$, $\widehat\pi_*\widehat\mu = dA_{\widehat g}/A_{\widehat g}$ (since $\mu \in \mathcal P_g$ satisfies $\pi_*\mu = dA_g/A_g$), and $\Pi_*\widehat\mu = \mu$, together with $A_{\widehat g} = 2 A_g$ and $\Pi_* m_{\widehat g} = m_g$.

### Step 2: Establish pushforward of admissible probabilities along $\Pi$

Justification: By `OrientationLift.map_admissible g` (using the flow, reversal, and base-area intertwining of the local Riemannian isometry $\Pi$), every $\nu \in \mathcal P_{\widehat g}$ pushes forward to $\Pi_*\nu \in \mathcal P_g$.

### Step 3: Deduce descent of admissible uniqueness

Justification: Assume $\mathcal P_{\widehat g} = \{m_{\widehat g}\}$. For any $\mu \in \mathcal P_g$, Step 1 yields $\widehat\mu \in \mathcal P_{\widehat g}$, hence $\widehat\mu = m_{\widehat g}$; pushing down by $\Pi$ gives $\mu = \Pi_*\widehat\mu = \Pi_* m_{\widehat g} = m_g$. Conversely, $m_{\widehat g} \in \mathcal P_{\widehat g}$ pushes down by Step 2 and Step 1 to $m_g = \Pi_* m_{\widehat g} \in \mathcal P_g$. Therefore $\mathcal P_g = \{m_g\}$.

The detailed argument is located at paper/sections/02-preliminaries.tex:26-38.

## Lean correspondence

Frozen candidate `GrassmannianYangyang.orientationDoubleCover` in `GrassmannianYangyang.Frozen.Paper.OrientationDoubleCover`. Strict library implementation using `GrassmannianYangyang.orientationCover`, including the labelled project addition `map_admissible` needed by `GE-S2-liouville`.

- Import `GrassmannianEquidistribution.OrientationLift.lift_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean:52` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.map_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean:66` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.map_liouville` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean:86` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.uniqueness_descends` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean:95` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_91f5356f21ee | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch2.md
- 2026-12-13 | reviewer: ctx_640927fc2069 | scope: acceptance | verdict: pass | campaign/reviews/measures-acceptance-v1-cover.md
