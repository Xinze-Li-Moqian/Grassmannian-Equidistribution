---
id: GE-S6-nofocal
kind: step
status: accepted
source: "§6 sec:conclusion (overleaf/sections/06-conclusion.tex:1) · overleaf/sections/06-conclusion.tex:7-7 · paper/sections/01-introduction.tex:119-123 · paper/sections/06-conclusion.tex:100-106"
package: special
statement_inputs: [GE-D1-orbitLaw, GE-D1-liouville, GE-D4-chi, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base, GE-D1-orbit, GE-D1-reverse, GE-D1-sym]
proof_inputs: [GE-S6-null, GE-S6-spec, GE-S6-lift, GE-L2.2, GE-S4-hyp, GE-S6-quotient, GE-D1-admissible, GE-D1-area, GE-D1-normal, GE-D2-cover]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.noFocalApproximation
lean_module: GrassmannianYangyang.Frozen.Paper.NoFocalApproximation
lean_fingerprint: n1:00000000fd1af32c
provider_target: GrassmannianYangyang.Provider.noFocalApproximation
provider_module: GrassmannianYangyang.Provider.Paper.NoFocalApproximation
layer: paper
---

# GE-S6-nofocal: Single-orbit approximation without focal points

## Statement

For a fixed no-focal-points metric with χ<0, lifted periodic probabilities tend to Liouville by singleton fibres almost everywhere. Project the orientation cover when needed. The assertion holds before and after symmetrization.

Thus there exists a sequence of single periodic orbit probabilities converging weakly to m_g, also after symmetrization, for each fixed such metric, oriented or otherwise.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-orbitLaw](GE-D1-orbitLaw.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D4-chi](GE-D4-chi.md).

## Proof

Outline. Approximate the projected Liouville law and recover the original law by uniqueness over singleton fibres (paper/sections/06-conclusion.tex:48–106). The individual convergence here precedes the averaging implication in GrassmannianEquidistribution.projectedEquidistributed_of_individual.

### Step 1: Fix one quotient in the oriented case

Justification: First assume orientability. Choose a base point and apply [GE-S4-hyp](GE-S4-hyp.md) with the negative Euler characteristic. Compose the inverse disk homeomorphism with the universal projection and extend arbitrarily off the disk, obtaining the required surjective covering on the open disk. The auxiliary metric serves only to give that covering. Use the original $g$ and its scalar no-focal hypothesis in [GE-S6-quotient](GE-S6-quotient.md). Fix the resulting compact metric flow, surjection $q$, fibre relation and singleton-or-interval conclusion throughout. Equip the quotient with its Borel structure and put $ν=q_*m_g$.

### Step 2: Lift a sequence of single periodic laws

Justification: Choose a countable uniformly dense sequence of real continuous functions on the compact metric quotient. At stage $n$ apply [GE-S6-spec](GE-S6-spec.md) with the first $n+1$ functions and tolerance $1/(n+1)$ to the quotient from Step 1. Its one point and positive period $T_n$ give simultaneous approximation. By [GE-S6-lift](GE-S6-lift.md), using the interval conclusion, choose a vector in that fibre fixed at exactly $T_n$. Bundle it as a marked orbit, using the nonstationarity conclusion of GE-S6-lift since a stationary vector would project to a stationary point. Its normalized orbit law pushes to the selected periodic law by the time-preserving equality inside the integral. Convergence on the dense list implies weak convergence to $ν$, since replacing a continuous test by a uniform approximant costs at most twice the uniform error for two probabilities.

### Step 3: Prove uniqueness of the limit before symmetrization

Justification: Every subsequence of the lifted laws has a weakly convergent further subsequence by compact metrizability of probabilities on the compact metrizable unit bundle. Continuity of pushforward puts its limit over $ν$. By [GE-S6-null](GE-S6-null.md), $ν$ gives full mass to singleton fibres. For each continuous real test upstairs take its maximum and minimum on each nonempty compact fibre. The maximum has closed superlevel sets since they are continuous images of compact superlevel sets upstairs. Likewise the minimum has closed sublevel sets. These bounded Borel functions agree $ν$-almost everywhere. Their integrals squeeze the integral of the original test for every probability over $ν$, including $m_g$. Thus every subsequential limit equals $m_g$. A subsequence outside any given neighborhood would contradict this, proving convergence.

### Step 4: Descend and symmetrize

Justification: In the nonorientable case the orientation double cover is connected (two components would give a section), oriented and compact, with a countable basis from the two sheets over evenly covered basis opens. Lifting the cells of a finite surface decomposition doubles Euler characteristic. The pullback local isometry preserves geodesic time and scalar curvature, so the scalar equation upstairs is the one for the projected initial data, with the same no-focal inequality. Apply Steps 1–3 upstairs. Project each orbit with unchanged positive marked period, using flow intertwining by the local isometry. Its normalized law is the pushforward of the upstairs law, whose limit projects to $m_g$ by [GE-L2.2](GE-L2.2.md). In either orientation case reversal is continuous and preserves $m_g$ by the half turn of each uniform circle. Testing the same sequence against the average of a function and its reverse proves the second convergence.

## Lean correspondence

The provider obtains the disk covering from `GrassmannianYangyang.auxiliaryHyperbolicModel` and fixes the quotient given by `GrassmannianYangyang.stripQuotient`. It uses `GrassmannianYangyang.quotientSpecification` on finite prefixes of a dense continuous test family. Each period lifts at the same time by `GrassmannianYangyang.periodicFibreLift`. The marked orbit probabilities then push forward to the corresponding quotient probabilities, and uniform approximation extends the convergence to all continuous tests.

The uniqueness argument uses closed test sets. A closed set and the preimage of its compact image differ only above the exceptional fibres from `GrassmannianYangyang.nullFibres`. Any two probabilities over the projected Liouville law therefore agree on every closed set. Compactness of the space of probabilities then gives convergence upstairs: the image of the closed complement of a neighborhood of Liouville is compact and excludes its limiting pushforward.

For a nonorientable surface the connected orientation cover doubles Euler characteristic. Scalar curvature is preserved by the pullback local isometry, and the projected geodesic flow has the same time parameter. The provider projects each marked orbit with its full period and uses `GrassmannianYangyang.orientationDoubleCover` to identify the limiting pushforward. Averaging with reversal preserves the limit since Liouville is reversal invariant. This gives the individual convergence used before the averaging implication in formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Proof.lean:23–31.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_3995c7dc4255 | scope: statement | verdict: pass | campaign/reviews/special-fibres-statement-v1.md
- 2026-12-14 | reviewer: ctx_35606bf60a65 | scope: acceptance | verdict: pass | campaign/reviews/special-nofocal-acceptance-v1.md
