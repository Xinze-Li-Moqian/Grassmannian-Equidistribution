# Currents · `GE-S4-tangent` (v2) — scoped expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_d893a7d506f5`, Dispatch `ctx_ec6cfdb445d6`, session `orca_session_id:233f7c4e-b190-4b64-a7b6-debc9d4234f4`, terminal `structworker_544f4b2c-9c41-4e51-9a07-7a9bbc29225c`. Assigning lead: Lead 6 (`dispatch:ctx_e7f43c5d0ffd`). Independent report copy addressed to intake `dispatch:ctx_6b3063b291d6` (fallback `run:run_cef001381d97`).

## Per-node verdict

- `GE-S4-tangent` (`GrassmannianYangyang.mixedTangenciesNull`): **PASS**

## Candidate and evidence receipts

Candidate commit: `ecf5dcd3ae90c3312b862261583edcfae32b51dd` (`Expand the mixed-tangency phase nullity argument`; working-tree `blueprint/nodes/GE-S4-tangent.md` matched the candidate blob verbatim before appending the Review log line).

Candidate and pinned input files (computed by `campaign_ops.py receipt-hashes --commit ecf5dcd3ae90c3312b862261583edcfae32b51dd ...`):

```
commit ecf5dcd3ae90c3312b862261583edcfae32b51dd
sha256 10fe32b1a08af60bee2d39f4e83992462f286974d4f816151d37a09d0b4397cf  blueprint/nodes/GE-S4-tangent.md
sha256 efad294a29ec283188f4a9eb7cae084759abf5aafd5971c234932f09af750bd6  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MixedTangenciesNull.lean
sha256 f477db97732cd66b1548dc0b2c0dc9dfa0ced2880e1467b0b2cf06598e5bd6a3  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrent.lean
sha256 55a618735ee158d2117a3dce81f78f0ab1e206684361077ebcfc213470df91e8  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UnnormalizedLiouville.lean
sha256 d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
```

Library file inspected at main HEAD `c5482e4e99d81b0d0cc0c2d89b3ada9459683514` (computed by `campaign_ops.py receipt-hashes --commit c5482e4e99d81b0d0cc0c2d89b3ada9459683514 ...`):

```
commit c5482e4e99d81b0d0cc0c2d89b3ada9459683514
sha256 9d0bea1711a6a7db0f611daa87dd512e8e9872ef97639ad854706dc8a5deebbd  formalization_Yangyang/GrassmannianYangyang/Library/Measures/LiouvilleChart.lean
```

Mechanical checks run:

- `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --proof-layout GE-S4-tangent`: exit code `0`, `ok GE-S4-tangent: Proof layout as the sketch gate requires`.
- `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S4-tangent`: exit code `0`, `# GE-S4-tangent: GrassmannianYangyang.mixedTangenciesNull  [statement checked]`.

## Finding-by-finding review

### Scope (1): Correctness, sketch readiness, and source correspondence of Step 3

- **Saturated tangent families and polar-chart Liouville nullity:** Starting from the downstairs target unit vectors `w₊(s) = radial g h (geodesicFlow g s v)` and `w₋(s) = reversal h (w₊(s))`, the flow saturations `(s, u) ↦ geodesicFlow h u (w_±(s))` are smooth into `TangentBundle 𝓘(ℝ, B) M` and remain in `UnitSphere h`. Around each phase point, a base chart with a smooth local `h`-orthonormal frame and a polar half-chart satisfies the exact hypotheses of `GrassmannianYangyang.Library.Measures.contMDiffAt_local_polar_read` (lines 436–459 of `GrassmannianYangyang/Library/Measures/LiouvilleChart.lean`) and `GrassmannianYangyang.Library.Measures.local_liouville_polar_apply` (lines 342–366). Covering the pulled-back open patches of `ℝ × ℝ` by countably many compact subsets `K`, each image `T` is compact (hence Borel in T2 `UnitSphere h`), its chart image `read '' T` is compact (hence Borel in `B × ℝ`), and because `read ∘ Φ_±` is smooth on an open neighborhood of `K ⊆ ℝ²` into 3-dimensional `B × ℝ`, `read '' T` has Hausdorff dimension at most `2` and vanishes under the 3-dimensional product Haar measure `(Module.finBasis ℝ B).addHaar.prod (volume : Measure ℝ)`. By `GrassmannianYangyang.Library.Measures.local_liouville_polar_apply`, `(unnormalizedLiouville h : Measure (UnitSphere h)) T = 0` for each compact piece, so their countable union `S` is a Borel, `unnormalizedLiouville h`-null set containing both full saturations.
- **Initial-map agreement and local sheet lift:** In `GrassmannianYangyang.mixedTangenciesNull`, `(endpointCurrent h p hp).2.1 (unnormalizedLiouville h) τ` (`EndpointCurrent.lean`, lines 45–52) supplies `SigmaFinite τ`, a measurable `initial' : paths → UnitSphere h` with `∀ᵐ d ∂τ, isLiftH d (initial' d)`, and `lifted (unnormalizedLiouville h)` for the pushforward of `τ.prod volume` along `(d, u) ↦ (d u, geodesicFlow h u (initial' d))`. Since `∀ᵐ d ∂τ, isLiftH d (initial d)` also holds, on the intersection of the two full-measure sets the projected curves `t ↦ baseProjection h (geodesicFlow h t (initial d))` and `t ↦ baseProjection h (geodesicFlow h t (initial' d))` agree identically; differentiating at `t = 0` recovers the initial velocity, so `initial =ᵐ[τ] initial'`. Hence the pushforward `μ` using `initial` coincides with that using `initial'` and satisfies `lifted (unnormalizedLiouville h) μ`. On every open `p`-injective sheet `W ⊆ disk`, `lifted` (`EndpointCurrent.lean`, lines 42–44) gives `μ (W ×ˢ S) = ((unnormalizedLiouville h : Measure (UnitSphere h)).restrict (baseProjection h ⁻¹' (p '' W))) S = 0`. Since `p` is a covering map and `disk` is second-countable, countably many such sheets cover `disk`, yielding `μ (univ ×ˢ S) = 0`.
- **Finite-time rectangle and outer transverse nullity:** If a path `d` belongs to the tangent-lines set `T_tan`, then for some `s, t : ℝ`, `geodesicFlow h t (initial d)` equals `w₊(s)` or `w₋(s)` (using that `reversal h` is an involution). By the flow law, `geodesicFlow h u (initial d) = geodesicFlow h (u - t) (geodesicFlow h t (initial d)) ∈ S` for every `u : ℝ`, so `T_tan ×ˢ Icc (0 : ℝ) 1` lies inside the measurable `(τ.prod volume)`-null preimage of `univ ×ˢ S` under the measurable map `(d, u) ↦ (d u, geodesicFlow h u (initial d))`. Since `τ` and `volume` are `SigmaFinite`, `Measure.prod_prod` evaluates `(τ.prod volume) (T_tan ×ˢ Icc 0 1) = τ T_tan * volume (Icc 0 1) = τ T_tan` with no measurability assumption on `T_tan`, giving `τ T_tan = 0`.
- **Source correspondence (`paper/sections/04-currents.tex:219-225`):** The paper states that for a fixed `g`-line, the tangent `h`-lines have transverse Liouville measure zero because in the 2-dimensional space of `h`-lines they are the image of the smooth 1-parameter family of tangent initial data (using countably many flow boxes). Step 3 faithfully formalizes this exact mechanism by working in the 3-dimensional unit tangent bundle with the 2-parameter flow-saturated image (polar charts + `Library.Measures.LiouvilleChart`) and disintegrating via the supplied `τ × dt` product lift on `[0, 1]`. Every step is detailed enough for a direct Lean sketch.

### Scope (2): Completeness of `proof_inputs: [GE-S4-track]`

- **Step 1** uses only `GE-S4-track` (lower quasigeodesic bound for injectivity) and disk Jordan-curve separation.
- **Step 2** uses only statement inputs (`SmoothMetric`, `UnitSphere`, `geodesicFlow`, `radial`, `reversal`).
- **Step 3** uses only statement inputs (`endpointCurrent`, `unnormalizedLiouville`, `geodesicFlow`, `radial`, `reversal`) and the library module `Library.Measures.LiouvilleChart`. Neither `GE-S4-lift` (existence of a transverse disintegration, which `mixedTangenciesNull` already receives as a hypothesis) nor `GE-S4-densityAngle` (Crofton density, no longer used) is needed.
- **Step 4** combines Step 1 and Step 3 with the `∀ᵐ` hypotheses in `mixedTangenciesNull` to conclude the almost-everywhere transverse crossing claim.
- Therefore `proof_inputs: [GE-S4-track]` is complete.

### Scope (3): Agreement of Outline and Lean correspondence with Step 3

- **Outline** accurately summarizes Steps 1–4 and the new Step 3 (flow-saturating the two smooth families of tangent initial data in the target unit sphere, Liouville nullity of their saturated images, and converting to transverse nullity via the supplied local sheet lift and product disintegration), with no stale references to flow boxes or Crofton density.
- **Lean correspondence** accurately matches Step 3 and `GrassmannianYangyang.mixedTangenciesNull` (local polar-chart area-angle formula, Haar-null image of a differentiable lower-dimensional parametrization, product lift from the transverse predicate, initial-map agreement via uniqueness of the projected geodesic's initial velocity, and the finite time rectangle `[0, 1]` yielding the outer measure nullity claim).

## What was not checked

- Per the scoped review assignment, Steps 1, 2, and 4 (which passed prior expansion review `campaign/reviews/currents-tracking-and-comparison-expansion.md`) were not re-audited from scratch beyond their interface with Step 3 and `proof_inputs`.
- No Lean proof compilation, scratch proof experiments, or remote verification builds were run.
