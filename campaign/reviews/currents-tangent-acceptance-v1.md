# Currents · `GE-S4-tangent` — scoped acceptance review

2026-12-14. Independent noncontributing acceptance reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_d0ff32779237`, Dispatch `ctx_4d3224ed20cb`, session `orca_session_id:5f1fc17e-9aed-4652-995a-21664328016c`, terminal `structworker_dfb9fe8c-d956-4811-9055-2aa973f972dc`. Assigning lead: Lead 6 (`run:run_458a0e90ef7b`, source Task `task_0ea9d6c105ee`, Dispatch `ctx_e7f43c5d0ffd`). Independent report copy addressed to intake `dispatch:ctx_6b3063b291d6` (fallback paper coordinator `run:run_cef001381d97`).

## Per-node verdict

- `GE-S4-tangent` (`GrassmannianYangyang.mixedTangenciesNull`): **PASS** (conditional on external stub `GE-X-morseTracking`; proved modulo cited result frozen as `by sorry`, not complete)

## Candidate and evidence receipts

Candidate commit: `f434aef6a25f89fda3a779778f2b1bdd3ce5355a` (`Record scoped integration for linked mixed-metric tangencies` on `formalize-thm11`). Coordinator link commit: `ced780cdd910468060c3bb5f56a90d3149b20f63`; provider commit: `a2cbb8a09a4c337c4ba89a1e6504477146d9ede4`.

Candidate and pinned files (computed by `campaign_ops.py receipt-hashes --commit f434aef6a25f89fda3a779778f2b1bdd3ce5355a ...`):

```
commit f434aef6a25f89fda3a779778f2b1bdd3ce5355a
sha256 8f34c9e864353e68b1f538bb26bff4fe7db158e206a14013d12ec21809993262  blueprint/nodes/GE-S4-tangent.md
sha256 5f22573c1ddcca331e5943de808799bdf3a45afc1e0b19885f3ce5e6005d784a  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MixedTangenciesNull.lean
sha256 eda2c40a29705efff97759996c1e9648b1083c473a80e5e491ed75ad3b7e93fc  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/MixedTangenciesNull.lean
sha256 9d0bea1711a6a7db0f611daa87dd512e8e9872ef97639ad854706dc8a5deebbd  formalization_Yangyang/GrassmannianYangyang/Library/Measures/LiouvilleChart.lean
sha256 734eea321214441fcd880b7cdd8714bd559f50781f84b577af4514dfdee39fb3  campaign/reviews/currents-tangent-integration-v1.json
sha256 4d8fc2418bad807d2b7425f0e2c3b95087d3365ae07adfedd18d6b9c0802ed05  campaign/reviews/currents-tangent-expansion-v2.md
sha256 d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
sha256 4838da1c151ca9534d3168e16b67d3115c20e648193ac0c087fcab5d4c1ac55  blueprint/nodes/GE-X-morseTracking.md
sha256 97a9708cc9a4a351589cfc5f7852f79cc99eb27e4fc1871a415dfb6e348bd1b4  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalMorseTracking.lean
```

Reused mechanical integration evidence: `campaign/reviews/currents-tangent-integration-v1.json` (SHA-256 `734eea321214441fcd880b7cdd8714bd559f50781f84b577af4514dfdee39fb3`, verdict `PASS`, `lean: proved`, live fingerprint `n1:0000000065ad518b`, `holes: PASS`, `quality: PASS`, `joint-import: PASS`, `importers: PASS`, `freeze-to-current: PASS`, `review-chronology: PASS`, `provider-chronology: PASS`, `import-closure: PASS`, `config-pins: PASS`; every recorded module/node/evidence SHA-256 matches the candidate blobs above).

Mechanical checks run during this review (no Lake build):

- `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --review GE-S4-tangent`: exit code `0`, `# GE-S4-tangent: GrassmannianYangyang.mixedTangenciesNull  [statement checked]`, conditional on `GE-X-morseTracking`.
- `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/currents-tangent-expansion-v2.md ../campaign/reviews/currents-tangent-integration-v1.json`: exit code `0`, `OK check-names: 2 file(s), 12 distinct name(s), 12 found in sources, 0 by Lean probe, 0 unresolved`.
- `git log --stat --oneline -n 20 f434aef6a25f89fda3a779778f2b1bdd3ce5355a -- blueprint/nodes/GE-S4-tangent.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MixedTangenciesNull.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/MixedTangenciesNull.lean formalization_Yangyang/GrassmannianYangyang/Library/Measures/LiouvilleChart.lean`: confirmed chronological ordering (statement review `d191e9976` → freeze `800007aaf` → expansion reviews `e877d1d08`, `56ce294b4` → helper `fc98f38c5` → provider `a2cbb8a09` → link `ced780cdd`).

## Finding-by-finding review

### 1. Source fidelity and frozen statement (`paper/sections/04-currents.tex:219-225`)

- **Source passage:** `paper/sections/04-currents.tex:219-225` states that for an actual lifted `g`-line and an actual lifted `h`-line, linked endpoints force a meeting (possibly multiple); for a fixed `g`-line the tangent `h`-lines have transverse Liouville measure zero (in the 2-dimensional space of `h`-lines they are the image of the smooth 1-parameter family of tangent initial data); hence almost every linked pair contributes at least one transverse crossing.
- **Frozen Lean statement (`GrassmannianYangyang.mixedTangenciesNull`):** Matches the source faithfully for a closed, connected, smooth 2-manifold with metrics `g, h, k : SmoothMetric B M`, `NoConjugatePoints g`, `NoConjugatePoints h`, Poincaré-disk universal cover `e, p`, and Vieta endpoint space `E`. It concludes both (a) forward meeting `∃ s t : ℝ, c s = d t` for linked lifted lines and (b) for any transverse representative `τ` of `liouvilleCurrent h p hp C` with measurable `ends` and `initial`, outer nullity `τ tangentLines = 0` and almost-everywhere transverse crossing `∀ᵐ d ∂τ, (x, ends d) ∈ linked → ∃ s t : ℝ, c s = d t ∧ ¬tangent (initial d) s t`, where `tangent` tests equality of `radial g h (geodesicFlow g s v)` with `geodesicFlow h t w` or `reversal h (geodesicFlow h t w)`.
- **Checker notes (division-by-zero, `Real.sqrt`):** Both occur solely in the Poincaré distance formula `2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)))` for `z, w ∈ Metric.ball 0 1`, where `‖z‖ < 1` and `‖w‖ < 1` guarantee `(1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2) > 0`. Both usages are strictly positive and intended.
- **Consumer fit (`GE-S4-count`):** The almost-everywhere transverse crossing conclusion directly matches Step 2 of `blueprint/nodes/GE-S4-count.md`.

### 2. Forward mixed-metric crosscut intersection

- `tracked_source_injective` (`Provider/Paper/MixedTangenciesNull.lean:459-498`) applies `GrassmannianYangyang.uniformHyperbolicTracking` (`GE-S4-track`) to the constant sequence `fun _ ↦ g`, obtaining the lower quasigeodesic bound `|t - s| / scale ≤ d (c s) (c t)` with `1 ≤ scale`, which yields `Injective c`.
- `exists_disk_crosscut` (`lines 159-221`) compactifies `ℝ` to `unitInterval` via `EReal` and constructs a `Path.IsCrosscut (Metric.ball 0 1)` with interior image `range (fun t ↦ (c t).val)`.
- `linked_mem_of_endpoints`, `arc_linking`, and `disk_crossing_of_det` (`lines 266-455`) show that `(x, y) ∈ (currentIntersection action).1` forces the endpoints of `d` to lie on opposite boundary arcs of the crosscut; hence `d` eventually enters both disjoint open cells `Wα` and `Wβ` of `Metric.ball 0 1 \ range τ`, and connectedness of `range d` yields `∃ s t : ℝ, c s = d t`. No uniqueness or injectivity of `d` is assumed or needed.

### 3. Nullity of the two signed tangency saturations in local Liouville coordinates

- `mixed_smooth_radial_orbit`, `mixed_smooth_reverse`, and `mixed_smooth_saturation` (`lines 726-769`) prove that `plus s = radial g h (geodesicFlow g s v)`, `minus s = reversal h (plus s)`, and their two `geodesicFlow h` saturations (`ℝ × ℝ → UnitSphere h`) are smooth into the ambient tangent bundle.
- `compact_neighborhood_null_phase_image` and `smooth_phase_range_null` (`lines 586-679`) cover `ℝ × ℝ` by countably many compact balls mapped into local orthonormal-frame polar half-charts, verify smoothness of the chart readout via `GrassmannianYangyang.Library.Measures.contMDiffAt_local_polar_read`, show the 2-parameter image in 3-dimensional `B × ℝ` is Haar-null via `addHaar_image_eq_zero_of_finrank_lt` (Hausdorff dimension `< 3`), and apply `GrassmannianYangyang.Library.Measures.local_liouville_polar_apply` to conclude that the union `S` of both saturated ranges is Borel and `(unnormalizedLiouville h : Measure (UnitSphere h)) S = 0`.
- This matches the revised expansion PASS (`campaign/reviews/currents-tangent-expansion-v2.md`) and uses `Library.Measures.LiouvilleChart` in the exact case stated.

### 4. Transfer to outer transverse measure via locally lifted path-time product and unit time rectangle

- `mixed_initial_eq_of_projected_paths` and `mixed_sheet_lift_of_initial` (`lines 533-582`) show that the supplied `initial` agrees `τ`-a.e. with the witness `other` from `(endpointCurrent h p hp).2.1 (unnormalizedLiouville h) τ` (recovering initial velocity at `t = 0`), so the pushforward `((τ.prod volume).map phase)` satisfies the local sheet lift identity `endpointCurrent.1`.
- `mixed_sheet_preimage_null` (`lines 683-712`) covers the second-countable disk by countably many open `p`-injective sheets to show `((τ.prod volume).map phase) (Prod.snd ⁻¹' S) = 0`.
- `mixed_tangent_lines_null` (`lines 775-835`) uses the flow group law `geodesicFlow h (u - t) (geodesicFlow h t (initial d)) = geodesicFlow h u (initial d)` and `h.reverse_involutive` to place `T ×ˢ Icc (0 : ℝ) 1` inside the measurable null preimage `phase ⁻¹' (Prod.snd ⁻¹' S)`. By `measure_mono_null` and `Measure.prod_prod` (requiring only `SigmaFinite τ` and no measurability of `T`), `τ T = 0`.

### 5. Exclusive proof input and conditional external stub

- **Exclusive proof input:** `Provider/Paper/MixedTangenciesNull.lean` imports `GrassmannianYangyang.Frozen.Paper.UniformHyperbolicTracking` (`GE-S4-track`) as its sole non-statement-input blueprint dependency, matching `proof_inputs: [GE-S4-track]`.
- **Conditional external stub:** `GE-S4-tangent` is conditional solely on `GE-X-morseTracking` (transitively via `GE-S4-track`). `blueprint/nodes/GE-X-morseTracking.md` is marked `external: true`, and `GrassmannianYangyang.externalMorseTracking` (`ExternalMorseTracking.lean`) faithfully formalizes Gouëzel–Shchur arXiv:1810.04579 Theorem 1.1 with `by sorry`. No other `sorry`, `admit`, or custom axiom exists in the target's modules (`holes: PASS` in the integration manifest).
- **API & clarity:** Clean decomposition with all internal lemmas `private`, no unnamed instances, and exact frozen-to-provider linkage. (`_hh : NoConjugatePoints h` is unused in the proof because only injectivity of `c` and the supplied transverse lift of `h` are needed; keeping `hh` in the frozen statement matches `lem:length-bound`.)

## What was not checked

- No Lake build or remote verification run was executed (reused scoped integration manifest `campaign/reviews/currents-tangent-integration-v1.json` as instructed).
- Full transitive axiom closure (`--deep` / `remote_verify.py`) is deferred to the milestone verification run.
