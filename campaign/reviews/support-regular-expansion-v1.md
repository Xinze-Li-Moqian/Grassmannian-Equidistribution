# Support · GE-S3-regular expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_77ab58166f28`, Dispatch `ctx_ee7586211337`, session `orca_session_id:7dc03c95-8fd9-4976-8cf3-008ab6f5a0c5`, terminal `structworker_5a78f74e-c0aa-4bbd-8e34-72b3aadbfb94` (assigning lead coordinator session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`). Authored nothing in `support`.

## Per-node verdict

- `GE-S3-regular` (`GrassmannianYangyang.regular`, fingerprint `n1:000000005798b881`): **FAIL**

## Candidate receipt

```
commit c43aacdf79911412e5e9cd20e437fc401fad5fcb
sha256 b39aae32a40c7a95eaad42fcb2df1135775a13bfc330f8464f40a9a3f916c96d  blueprint/nodes/GE-S3-regular.md
(computed by: campaign_ops.py receipt-hashes --commit c43aacdf79911412e5e9cd20e437fc401fad5fcb blueprint/nodes/GE-S3-regular.md)
```

Working-tree blob of `blueprint/nodes/GE-S3-regular.md` matched `c43aacdf79911412e5e9cd20e437fc401fad5fcb` (`git diff c43aacdf79911412e5e9cd20e437fc401fad5fcb -- blueprint/nodes/GE-S3-regular.md` was empty prior to appending the Review log line).

Mechanical layout check:
- `python3 .../check_blueprint.py --proof-layout GE-S3-regular` → exit 0: `ok GE-S3-regular: Proof layout as the sketch gate requires`.
- `python3 .../check_blueprint.py --root ../blueprint --review <ID>` (from `formalization_Yangyang`) succeeded (exit 0) for `GE-S3-regular`, `GE-L2.6`, `GE-T2.8`, and `GE-L2.3`.

## Finding-by-finding review

Checked `blueprint/nodes/GE-S3-regular.md` against:
- Frozen Lean statements (`--review` output and `.lean` files): `GE-S3-regular` (`Regular.lean`), `GE-L2.6` (`PositiveModes.lean`), `GE-T2.8` (`ExternalSingularSupport.lean`), `GE-L2.3` (`IndexCriterion.lean`), `GE-D1-admissible` (`Admissible.lean`), `GE-D2-mode` (`VerticalModes.lean`), `GE-D1-liouville` (`Liouville.lean`), `GE-D1-flow` (`GeodesicFlow.lean`), `GE-D1-base` (`BaseProjection.lean`), `GE-D1-jacobi` (`HasConjugatePoints.lean`), and `GE-X-liouville` (`ExternalLiouville.lean`).
- Base library definitions: `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/{Tests,Functional,Transport,Bump}.lean`, `Paper/Definitions/Measures/Liouville.lean`, `Paper/External/Liouville.lean`, `Paper/Section02/Lemma_2_6/Generator.lean`, `Paper/Section02/Disintegration/Proof.lean`, and `Paper/Section03/Lemma_3_1/{RegularLocus,Separation,Representative,Differentiation,StrongTransport,Oriented}.lean`.
- Source passages: `paper/sections/03-conjugate-points.tex:14-20` and `overleaf/sections/03-conjugate-points.tex:10-62`.

### Blocking finding (FAIL)

1. **Step 5 relies on Liouville flow invariance without `GE-X-liouville` in `proof_inputs` (or any proof of it).**
   - Step 5 asserts: *"Invariance of Liouville probability gives ∫X(Ff) dm=0 by differentiation on the compact bundle. Equivalently this invariance follows from preservation of Hamiltonian volume and energy on the unit level."*
   - In the Lean statement `GrassmannianYangyang.regular`, the final conjunct `∀ w ∈ W, flowDerivative F w = 0` is proved from `WeakFirstIntegral o u` and `RepresentsOn o (liouville g) u F W` via integration by parts (`Surface.RepresentsOn.flowDerivative_zero`, `StrongTransport.lean:46`), which requires `hi : ∀ t, (liouville g : Measure S).map (geodesicFlow g t) = liouville g` (used by `Surface.integral_flowDerivative_zero`, `Generator.lean:72`).
   - **None of the listed `proof_inputs` (`GE-L2.6`, `GE-T2.8`, `GE-L2.3`) or `statement_inputs` supplies flow invariance of `liouville g`:**
     - `GE-L2.6` (`positiveModes`) gives `(∀ u, Low u → Positive u) ∧ (∀ μ ∈ admissible g, Low (pairing μ.toMeasure))`. It does not state `liouville g ∈ admissible g` or `WeakFirstIntegral o (pairing (liouville g))`.
     - `GE-T2.8` (`externalSingularSupport`) gives closedness, flow invariance, and absence of conjugate points on `singularSupport o m₀ u`.
     - `GE-L2.3` (`indexCriterion`) gives the index criterion and openness/invariance of conjugate directions.
   - In this campaign, Liouville flow invariance is the registered external stub `GE-X-liouville` (`GrassmannianYangyang.externalLiouville : External.Liouville B M`, matching `SmoothMetric.liouville_admissible_oriented` in `Paper/External/Liouville.lean:70` and `Oriented.lean:55-58`, and cited directly in `GE-S2-Szego` Step 3). Under the blueprint sketch checker (`modules/blueprint/README.md`, "Sketches"), a provider fails if it reaches any frozen declaration not in `proof_inputs ∪ statement_inputs`. Thus a worker cannot formalize Step 5 using `GE-X-liouville` without adding `GE-X-liouville` to `proof_inputs` of `GE-S3-regular` and citing `[GE-X-liouville](GE-X-liouville.md)` in Step 5. (Note: adding `GE-X-liouville` to `proof_inputs` does not enlarge `GE-S3-regular`'s `conditional_on` set, which already includes `GE-X-liouville` transitively via `GE-L2.6 → GE-S2-Szego → GE-X-liouville`.)
   - The parenthetical sentence *"Equivalently this invariance follows from preservation of Hamiltonian volume and energy on the unit level"* is not an expanded proof and has no backing theorem in Mathlib, TauCeti, or `formalization/`; it merely restates the literature theorem frozen as `GE-X-liouville`.

### Step-by-step verification

- **Step 1 (Choose a single invariant distribution) — OK.**
  Matches `GE-L2.6` (`positiveModes`) and `GE-D2-mode` (`verticalModes`) exactly: the admissible clause gives `Low (pairing μ.toMeasure)`, the positive-mode clause gives `u` with `IsDistribution o u`, `WeakFirstIntegral o u`, `HasMode o u 0 (pairing (liouville g))`, `HasMode o u 1 (fun _ ↦ 0)`, and the partial-sum limit `pairing (liouville g) f + 2 * ∑ k ∈ range n, (verticalModes g o (pairing μ.toMeasure)).2.1 (k + 1) f → u f`. Unfolding `verticalModes` and distributing `2` over `Finset.range n` matches the `Tendsto` clause of `recOn` in `Regular.lean:44-47`.
- **Step 2 (Exclude the entire orbit from the singular support) — OK.**
  Matches `GE-T2.8` (`externalSingularSupport`) with `a = fun _ ↦ 1` and `b = fun _ ↦ 0` (`smoothTest_const 1`, `smoothTest_const 0`; `functionPairing m₀ (fun _ ↦ 1) = pairing m₀` and `functionPairing m₀ (fun _ ↦ 0) = 0`), plus `GE-L2.3` (`indexCriterion`, third conjunct: `IsOpen {z | conjugate g z}` and `conjugate g (geodesicFlow g t z) ↔ conjugate g z`). Every orbit point lies in `C` and outside `singularSupport o m₀ u`.
- **Step 3 (Separate the measure support) — OK.**
  Matches `GE-D1-admissible` (`h.flowInvariant`) and `GE-D1-flow` (`geodesicFlow g t` is a homeomorphism with inverse `geodesicFlow g (-t)`). Shows `∀ t, geodesicFlow g t z ∉ μ.toMeasure.support`, and sets `W = C ∩ (μ.toMeasure.support)ᶜ`, which is open, contains the orbit, is disjoint from `μ.toMeasure.support`, and lies in `(singularSupport o m₀ u)ᶜ`.
- **Step 4 (Glue the smooth representatives on W) — OK (with minor advisory note).**
  Sound against `singularSupport`, `RepresentsOn`, `SmoothAtDirection`, and `liouville_open_pos` (`Measure.IsOpenPosMeasure`). Local agreement on overlaps uses the phase-rotation positive-bump separation argument (`zero_of_local_tests`), defining `F` smoothly on `W` (and arbitrarily off `W`). Upgrading local `RepresentsOn` to global `RepresentsOn o (liouville g) u F W` via a smooth partition of unity over compact `K = tsupport f ⊆ W` is valid: covering `K` by finitely many `exists_direction_bump` bumps `ψ_i` supported in local representing neighborhoods `U_i ⊆ W` and setting `f_i = f · ψ_i / ∑ ψ_j` (0 off `K`) gives `SmoothTest o f_i` with `tsupport f_i ⊆ U_i` and `∑ f_i = f`, so linearity of `u` and the integral yields `u f = functionPairing m F f`.
- **Step 5 (Convert weak transport into a pointwise identity) — FAIL (see Blocking finding #1 above).**
  Aside from the missing `GE-X-liouville` proof input, the remaining pieces of Step 5 (`tsupport (flowDerivative f) ⊆ tsupport f ⊆ W`, `SmoothTest o (flowDerivative f)`, global smoothness of `F * f`, product rule `flowDerivative (F * f) = flowDerivative F * f + F * flowDerivative f`, continuity of `flowDerivative F` on `W` via `continuousAt_flowDerivative`, and positive-density bump separation) are mathematically sound and match `Differentiation.lean` and `StrongTransport.lean`.

### Non-blocking / advisory findings (reuse-map & source citations)

2. **Reuse-map citations in `Lean correspondence` are incomplete for Steps 4–5 and need adaptation note for Steps 1–2.**
   - `GrassmannianEquidistribution.SmoothMetric.support_flow_iff` (`formalization/GrassmannianEquidistribution/Paper/Section02/Disintegration/Proof.lean:78` at `836d63c`) is verified at that exact line and is apt for Step 3.
   - `GrassmannianEquidistribution.SmoothMetric.admissible_regular` (`formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/RegularLocus.lean:34` at `836d63c`) is verified at that exact line, but covers only Steps 1–2 and uses the strictly-positive convention `u = 2 ∑_{k≥1} μ_k` with `HasMode o u 0 (fun _ ↦ 0)`, whereas `GE-S3-regular` (via `GE-L2.6`) uses `u = 1 + 2 ∑_{k≥1} μ_k` with `HasMode o u 0 (pairing (liouville g))` and `a = 1, b = 0`. Thus it should be marked as an adaptation reference rather than a direct import.
   - Steps 4–5 correspond to upstream lemmas in `formalization/` at `836d63c` that are omitted from `Lean correspondence`: `Surface.zero_of_local_tests` (`Section03/Lemma_3_1/Separation.lean:78`), `Surface.RepresentsOn.eq_on` and `Surface.exists_representative` (`Section03/Lemma_3_1/Representative.lean:51, 67`), `Surface.SmoothTest.flowDerivative` / `flowDerivative_support` / `smoothTest_mul_of_support` (`Section03/Lemma_3_1/Differentiation.lean:41, 71, 84`), `Surface.RepresentsOn.flowDerivative_zero` (`Section03/Lemma_3_1/StrongTransport.lean:46`), `Surface.integral_flowDerivative_zero` (`Section02/Lemma_2_6/Generator.lean:72`), and `SmoothMetric.liouville_admissible_oriented` (`External/Liouville.lean:70`). (Note also that `exists_representative` only produces local `RepresentsOn` neighborhoods; global `RepresentsOn o (liouville g) u F W` needs the finite bump partition of unity from Step 4.)
3. **Minor source line-range inaccuracy in Outline.**
   - The Outline cites `overleaf/sections/03-conjugate-points.tex:10–24`, whereas lines 10–23 cover only flow invariance of `supp μ`; the construction of `F` and application of `lem:positive-modes` and `thm:singular-support` appear at `overleaf/sections/03-conjugate-points.tex:46–62` (the front matter `source` field already lists `10-62`).

## Required fixes to pass

1. Add `GE-X-liouville` to `proof_inputs` of `blueprint/nodes/GE-S3-regular.md`, cite `[GE-X-liouville](GE-X-liouville.md)` in Step 5 to justify flow invariance of `liouville g` (via `liouville_admissible_oriented` or the normalized integral identity), and remove or clearly mark the unproved "Hamiltonian volume and energy" alternative sentence.
2. (Recommended) Update `Lean correspondence` to list the Steps 4–5 reference lemmas (and note the `1 + 2∑` adaptation of `admissible_regular`), and fix the Outline's Overleaf line citation to `10–23, 46–62`.

## What was not checked

- No Lean provider or sketch was compiled or written for `GE-S3-regular` (scope is `expansion` review prior to sketching).
- Full axiom closure and Lake builds were not run.
- `--check-names` on the prior statement review `campaign/reviews/support-gap-statement-v1.md` was run (exit 1; only 4 non-declaration tokens flagged: `formalization_Yangyang`, `μ.toMeasure.support`, `invZero`, `divByZero`; Lean probe failed on an unrelated import `TauCeti.Analysis.Calculus.TangentCon`); no unresolved Lean declaration names in cited evidence.
- No Git commit was created by this review.
