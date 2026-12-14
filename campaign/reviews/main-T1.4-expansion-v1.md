# main-T1.4-expansion-v1: expansion review of GE-T1.4

- Reviewer: Dispatch `ctx_432b17b6bead`, Task `task_ca0b2f83c6d0` (Orca session `096c2f5a-a51c-4272-bd56-005114fcdcec`; terminal handle `structworker_5a3b534d-857e-4404-864c-4b9333fc60f0`), antigravity / Gemini 4 Neon (Medium) (`gemini-4-neon-medium`) / default, role reviewer, stage expansion. Authored nothing in package `main`. No proof contribution, no scratch, no compiler runs.
- Assigning lead / orchestrator: `dispatch:ctx_dfc79ede02f1` (coordinator session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`). Independent copy target: intake `dispatch:ctx_6b3063b291d6` (fallback paper coordinator Run `run:run_cef001381d97`).
- Date: 2026-12-14. Scope: expansion.
- Candidate commit: `a5c48803071660c5228e380bb3ba1658d9ff61f0`. The working-tree copy of `blueprint/nodes/GE-T1.4.md` matched the candidate commit blob byte-for-byte before the Review log line was appended.

## Candidate hashes

Pasted from `campaign_ops.py receipt-hashes --commit a5c48803071660c5228e380bb3ba1658d9ff61f0 blueprint/nodes/GE-T1.4.md`:

```
commit a5c48803071660c5228e380bb3ba1658d9ff61f0
sha256 ce4e24abc10a4e4a9d2aae32ad1eb08887808b14684bd6419506ee4765791c0d  blueprint/nodes/GE-T1.4.md
```

This matches the hash in the brief.

## Mechanical checks (executed)

- `python3 .../check_blueprint.py --proof-layout GE-T1.4` (from repo root): exit 0, `ok GE-T1.4: Proof layout as the sketch gate requires`.
- `cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-T1.4.md`: exit 0, `OK ../blueprint/nodes/GE-T1.4.md: 3 name(s) resolved, 0 unresolved` / `OK check-names: 1 file(s), 3 distinct name(s), 3 found in sources, 0 by Lean probe, 0 unresolved`.
- `cd formalization_Yangyang && python3 .../check_blueprint.py --root ../blueprint --review <ID>` (exit 0 for every ID): inspected unelided elaborated Lean statements (and definition bodies where applicable) for `GE-T1.4`, `GE-S5-residual`, `GE-S5-distinct`, `GE-S6-empty`, `GE-S2-cont`, `GE-D4-chi`, `GE-D2-radial`, `GE-D2-ref`, `GE-S5-move`, and `GE-P5.3`.

## GE-T1.4: PASS

Frozen target `GrassmannianYangyang.theorem14` (`GrassmannianYangyang.Frozen.Paper.Theorem14`, fingerprint `n1:0000000035db2f95`):
- Hypotheses: `{B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]`.
- Conclusion: `∀ᶠ g : ↥O in residual ↥O, ∃ γ : ℕ → MarkedOrbit g.val, Function.Injective (fun j ↦ baseProjection g.val '' (geodesicFlow g.val).orbit (γ j).point) ∧ Tendsto (fun j ↦ symmetrizedOrbit (reversal g.val) (γ j)) atTop (𝓝 (liouville g.val))`, where `O = interior (Set.ofPred fun g ↦ NoConjugatePoints g)`.

### Step-by-step verification

- **Step 1 (empty domains and Euler characteristic split):** Correct.
  - If `SmoothMetric B M` is empty, `↥O` is empty and the `∀ᶠ` goal holds by `Filter.Eventually.of_forall` and elimination.
  - Otherwise split on `surfaceEuler B M : ℤ` (`GE-D4-chi`). If `0 ≤ surfaceEuler B M`, `GE-S6-empty` (`emptyInteriorOfNonnegativeEuler`, exact same binders) gives `O = ∅`, so `↥O` is again empty and elimination closes the goal.
  - If `surfaceEuler B M < 0`, pick a single `r : SmoothMetric B M` from `Nonempty (SmoothMetric B M)`. No witness in `O` is needed.
  - Matches `paper/sections/06-conclusion.tex:3-16`; the explicit empty-metric-type and single-reference-metric handling is properly documented in `Open issues` as `[filled]`.

- **Step 2 (transported measures and open dense approximation sets):** Correct.
  - With `r : SmoothMetric B M` fixed and `χ : surfaceEuler B M < 0`, `ProbabilityMeasure (UnitSphere r)` is metrizable (compact metrizable `UnitSphere r`, via `Mathlib.MeasureTheory.Measure.LevyProkhorovMetric` and `metrizableSpaceMetric`), supplying `d := dist` satisfying the continuity (`hc`), nonnegativity/definiteness (`hz`), symmetry (`hs`), and triangle-inequality (`ht`) hypotheses of `GE-S5-residual` (`residualApproximation`).
  - `GE-S5-residual` takes the exact same binders and `O` subtype as `theorem14` and directly yields `(∀ n : ℕ, IsOpen (E n) ∧ Dense (E n))` together with individual convergence `Tendsto (fun n ↦ referenceOrbit r h.val (a n)) atTop (𝓝 ((liouville h.val).map (radial h.val r)))` for every `h ∈ ⋂ n, E n`.
  - The node's summary of openness (via `GE-S5-move` and `GE-S2-cont`) and density (via `GE-P5.3` and `GE-S2-cont`) accurately reflects `paper/sections/05-selection.tex:118-125,205-216` and the internal proof of `GE-S5-residual`.

- **Step 3 (residual intersection, radial return, and distinct subsequence extraction):** Correct.
  - Since each `E n` is open and dense in `↥O`, `residual_of_dense_open` and `Filter.eventually_countable_forall` give `∀ᶠ g : ↥O in residual ↥O, g ∈ ⋂ n, E n` (no `BaireSpace` instance is needed for membership in `residual`).
  - For each `g ∈ ⋂ n, E n`, `GE-S5-residual` gives `a : ℕ → MarkedOrbit g.val` with `referenceOrbit r g.val (a n) → (liouville g.val).map (radial g.val r)` on `UnitSphere r`.
  - From the Lean bodies of `GE-D2-radial` (`g.radial r : UnitSphere g ≃ₜ UnitSphere r`, inverse `r.radial g`) and `GE-D2-ref` (`referenceOrbit r g a = (symmetrizedOrbit g.reverse a).map (g.radial r)`), pushing forward by the continuous map `radial r g.val` (`ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous`) and simplifying with `radial_probability_inverse` yields `symmetrizedOrbit (reversal g.val) (a n) → liouville g.val` on `UnitSphere g.val`.
  - Applying `GE-S5-distinct` (`distinctOrbitImages g.val hχ g.property a ht`, exact matching binders and subtype) yields `k : ℕ → ℕ` with `StrictMono k` and `Function.Injective (fun n ↦ baseProjection g.val '' (geodesicFlow g.val).orbit (a (k n)).point)`. Setting `γ j := a (k j)` preserves weak convergence via `ht.comp hk.tendsto_atTop`.
  - Matches `paper/sections/05-selection.tex:218-224` and `paper/sections/01-introduction.tex:163-170` (`overleaf/sections/01-introduction.tex:113-120`); skipping the optional passage to primitive representatives is valid because `MarkedOrbit` permits iterates and the frozen statement requires only injective base images.

- **Reuse-map citation:** Apt. `GrassmannianEquidistribution.theorem14_of_selection` in `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Proof.lean:31-55` (together with `Residual.lean:45,64-66`) implements the exact same radial transport-back (`referenceOrbit`, `radial_probability_inverse`), `residual_of_dense_open` / `eventually_countable_forall`, and distinct-subsequence extraction (`distinct_subsequence`).

## Findings (non-blocking nits)

- **N-1 (Step 2, metric construction):** Naming `Mathlib.MeasureTheory.Measure.LevyProkhorovMetric` and `metrizableSpaceMetric` (as in the cited `Proof.lean:7` and `Residual.lean:45`) would make the instantiation of `(d, hc, hz, hs, ht)` in `residualApproximation` completely explicit for the sketcher.
- **N-2 (Step 2 / `proof_inputs`):** Because `GE-S5-residual` already encapsulates `GE-S2-cont`, `GE-S5-move`, and `GE-P5.3` and returns both `IsOpen (E n) ∧ Dense (E n)` and weak convergence on `⋂ n, E n`, `GE-T1.4`'s sketch does not need to invoke `GE-S2-cont` directly (its presence in `proof_inputs` is harmlessly redundant) or re-derive weak convergence from `1/(j+1)`.
- **N-3 (`proof_inputs`):** `GE-D4-chi`, `GE-D2-radial`, and `GE-D2-ref` are referenced in Steps 1 and 3; they are not listed in `GE-T1.4`'s own `proof_inputs`, but are transitively exposed via `public import` through `GE-S6-empty` and `GE-S5-residual`.

## Verdict

- `GE-T1.4`: **PASS**

## Not checked

- No Lean compilation or proof-sketch build was executed.
- The internal proofs of `GE-S5-residual`, `GE-S5-distinct`, `GE-S6-empty`, `GE-S2-cont`, `GE-S5-move`, and `GE-P5.3` were not audited here (only their frozen statements, definition bodies, and node metadata were checked).
- `paper/main.pdf` was not visually compared against the `.tex` source files.
- Conditional-stub closure was not independently re-audited.
