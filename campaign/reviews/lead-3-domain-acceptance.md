# Lead 3 · GE-S4-domain acceptance review

2026-12-14. Independent noncontributing acceptance reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_6d3aa18faa68`, Dispatch `ctx_6edc8a8c29d1`, session `orca_session_id:4a2d1109-b5b7-4f2f-9895-16c294a5e177`, terminal `structworker_5e937956-5aa1-4526-b317-7e913f2a1868`, assigning lead Run `run:run_6736d41a99ff` (Lead 3; source Task `task_80c9e7134526`, source Dispatch `ctx_f4d29d705b5e`). Independent report copy addressed to intake `dispatch:ctx_6b3063b291d6` (fallback paper coordinator Run `run:run_cef001381d97`).

## Per-node verdict

- `GE-S4-domain` (`GrassmannianYangyang.intersectionFundamentalDomain`, interface v1): **PASS** (unconditional; `conditional_on: {}`).

## Candidate, receipts, and mechanical checks

Candidate commit: `0fbb09a46816b540b0e191885dbfc5252657e420` (`a157: publish lead-3-domain-integration.json (GE-S4-domain integration PASS)`). Working-tree diff against `0fbb09a46816b540b0e191885dbfc5252657e420` was empty (`git diff` exit 0) for all reviewed files below prior to appending the verdict line to `blueprint/nodes/GE-S4-domain.md`.

Committed blob hashes (computed by `campaign_ops.py receipt-hashes --commit 0fbb09a46816b540b0e191885dbfc5252657e420 ...`):

```
commit 0fbb09a46816b540b0e191885dbfc5252657e420
sha256 858ea9330ef7e5d39a08a51e419b7832e1150db5afc67a5046603c968caaed7e  campaign/reviews/lead-3-domain-integration.json
sha256 70d37cee226e253e5d7d57f011d7e60fba2932b7f8736d97e1302e589bb56407  blueprint/nodes/GE-S4-domain.md
sha256 b4c6dad2e7fd32503695a6e1a5c112f9c2e05a8a20b389c5b05a49f94c22ff1b  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IntersectionFundamentalDomain.lean
sha256 4bf2f2c9932ee60a9e8997c849642eccde598e68fbd36ceef326181992428121  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/IntersectionFundamentalDomain.lean
sha256 7c4b93cdc426cd27780f4f8d12ffa0cd5d9d02b76d090cb9f602ea0ab980ffc3  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentIntersection.lean
sha256 763d08eae7c04bb2a66e15acefec2c100aa168fc4544bf35f23844af9dd0ad44  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GeodesicCurrent.lean
sha256 d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
```

Verified mechanical receipts:

- `campaign/reviews/lead-3-domain-integration.json`: `verdict: "PASS"`, `conditional_on: {}`, `lean: proved`, live/recorded fingerprint `n1:00000000936a4c3f`, both downstream importers (`GE-P5.3`, `GE-S5-limit`) preserve their recorded fingerprints, `holes`, `config-pins`, `quality`, and `joint-import` all `PASS`. All file hashes in `file-hashes` match the committed blobs at `0fbb09a46816b540b0e191885dbfc5252657e420`.
- `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/lead-3-domain-integration.json`: exit 0, `OK check-names: 1 file(s), 0 distinct name(s), 0 found in sources, 0 by Lean probe, 0 unresolved`.
- `check_blueprint.py --root ../blueprint --review GE-S4-domain`: exit 0, `[statement checked]`.
- Branch chronology (`git log --stat 0fbb09a46816b540b0e191885dbfc5252657e420 -- ...`): statement review `c15ae6df` (2026-12-13 22:49) preceded freeze `352b0e81` (2026-12-13 22:52); expansion review `8dde4178` (2026-12-13 23:03) preceded provider creation `0733838d` (2026-12-14 01:24) and provider linkage `a150` (2026-12-14 01:26). No provider or helper Lean predates the freeze.

## Finding-by-finding review

### 1. Unconditionality, frozen statement, and definition conventions — PASS

- **Unconditional proof:** `GE-S4-domain` has `proof_inputs: []` and `conditional_on: {}`. `Frozen/Paper/IntersectionFundamentalDomain.lean` delegates directly to `Provider.intersectionFundamentalDomain h o`, and `Provider/Paper/IntersectionFundamentalDomain.lean` imports only the audited frozen definitions (`CurrentIntersection`, `SmoothMetric`, transitively `GeodesicCurrent`), `Mathlib`, and `TauCeti`—no frozen theorem stubs, `sorry`, `admit`, or custom axioms.
- **Source fidelity (`paper/sections/04-currents.tex:13-22`):** The frozen statement assumes a closed connected smooth 2-manifold (`Fact (finrank ℝ B = 2)`, `CompactSpace`, `ConnectedSpace`, `T2Space`, `SecondCountableTopology`, `BorelSpace`), an auxiliary hyperbolic metric `h : SmoothMetric B M` whose lifted `riemannianEDist` agrees via `e : UniversalCover o ≃ₜ disk` with the curvature `-1` Poincaré disk metric `2 * arsinh (‖z - w‖ / √((1 - ‖z‖²)(1 - ‖w‖²)))`, and compatible homomorphisms `deck`, `boundary`, `action` on `closedDisk`, `circle`, and `E`. It proves `Nonempty Domain` (existence of a Borel transversal `S ⊆ linked` meeting every diagonal `action`-orbit uniquely) and, for all `α, β ∈ (geodesicCurrents action).1` and `D₁, D₂ : Domain`, finiteness `(currentIntersection action).2 D₁ α β ≠ ⊤` and domain independence `(currentIntersection action).2 D₁ α β = (currentIntersection action).2 D₂ α β`.
- **Linked type and ordering conventions:** In `CurrentIntersection.lean`, `E` models unordered pairs `{a, b}` of distinct points on $S^1$ via symmetric quadratic coefficients `(a + b, a * b)`, and `linked = (currentIntersection action).1` consists of ordered pairs `(x.1, x.2) : E × E` satisfying `det (b - a) (c - a) * det (b - a) (d - a) < 0`. This strictly enforces four distinct endpoints with cyclic alternation, and is symmetric in `(x.1, x.2)` so both orders of a transverse self-crossing lie in `linked` and contribute twice, matching Bonahon's convention in `paper/sections/04-currents.tex:13-22`.
- **Lean edge-case flags (divByZero, `Real.sqrt`):** Confirmed benign; both occur only in the Poincaré disk distance formula on `Metric.ball (0 : ℂ) 1`, where `(1 - ‖z‖^2) * (1 - ‖w‖^2) > 0` strictly.

### 2. Disk crossing and boundary ratio equivariance — PASS

- **Klein chord formulation (`chordEquation_iff_det`, `linked_iff_kleinCross`, `diskCross`):** For `‖a‖ = ‖b‖ = 1`, `a ≠ b`, `w + conj w * (a * b) = a + b` is shown equivalent to `chordDet (b - a) (w - a) = 0`. Defining `MeetsChord w q := w + conj w * q.val.2 = q.val.1` directly in the unordered coefficients avoids local root labeling while remaining equivalent to the expansion's Klein chord characterization. `kleinCross q := conj ((q.1.val.1 - q.2.val.1) / (q.1.val.2 - q.2.val.2))` is proved to characterize `linked` via `q ∈ linked ↔ q.1.val.2 ≠ q.2.val.2 ∧ ‖kleinCross q‖ < 1`, giving `linked_measurable` and `measurable_diskCross` via the mutually inverse Klein/Poincaré maps `toKlein` and `fromKlein` (`toKlein_fromKlein`, `fromKlein_toKlein`).
- **Boundary distance ratio equivariance (`ideal_chord_distance_identity`, `crossRatio_product`, `boundary_crossRatio_product`, `ideal_chord_transport`, `diskCross_transport`):** The algebraic identity `toKlein z + conj (toKlein z) * (a * b) = a + b ↔ |a - b|² (1 - |z|²)² = 4 |a - z|² |b - z|²` is verified cleanly via the parallelogram law on `u = (a - z)(1 - conj z * b)` and `v = (b - z)(1 - conj z * a)`. Conjugating deck isometries `(hp.deckIsometry hlocal γ).riemannianEDist_eq` through `e` and injectivity of `Real.arsinh` preserves `diskRatio z w = |z - w|² / ((1 - |z|²)(1 - |w|²))`. Taking radial approximations `radialApprox a n = (1 - 1/(n+1)) • a → a` and using continuity of `deck γ` on `closedDisk` transfers the cross-ratio product identity to ideal endpoints (`boundary_crossRatio_product`). Cancelling `|a - z|² |b - z|² ≠ 0` gives chord transport (`ideal_chord_transport`), and injectivity of `action γ` plus `fromKlein_toKlein` yields both invariance of `linked` and exact equivariance `diskCross (γ • q) = f γ (diskCross q)` (`diskCross_transport`).

### 3. Borel partition by sheets and covering pullback — PASS

- **`exists_compact_borel_section`:** Covers compact `M` by finitely many open images `U_i = p '' (A_i ∩ interior K_i)` of open injective sheets with compact closures `K_i ⊆ UniversalCover o`, disjointifies `piece i = U_i \ ⋃_{j < i} U_j`, and forms `W = ⋃_i (V_i ∩ p ⁻¹' piece i) ⊆ ⋃_i K_i`. Uniqueness in each fiber follows from taking the minimal index `i` with `y ∈ U_i` and injectivity of `p` on `A_i`.
- **`domain_over_cover` and `crossing_orbit_data`:** Pulls `W` back along `cross = e.symm ∘ diskCross` to `D = linked ∩ cross ⁻¹' W`. Exactness of `UniversalCover.proj` fibers as deck orbits (`UniversalCover.proj_eq_iff_mem_orbit`), `UniversalCover.proj_smul`, equivariance of `cross`, and deck freeness (`IsCancelSMul Γ U`) establish that `D` is a Borel transversal to the diagonal `Γ`-action on `linked` with `cross '' D ⊆ K` compact, and that the diagonal `Γ`-action on `linked` is free.

### 4. Compact incidence bound — PASS

- **`domainEnds_locallyCompact`:** Identifies `DomainEnds` homeomorphically with the open subset `{x | x.1 ^ 2 ≠ 4 * x.2}` of the compact image of `S¹ × S¹` under `(a, b) ↦ (a + b, a * b)`, giving `LocallyCompactSpace DomainEnds`.
- **`compact_endpoints_over_disk` and `linked_endpoints_bound`:** For compact `K ⊆ DomainDisk`, the incidence set `L = {(z, a, b) ∈ K × S¹ × S¹ | toKlein z + conj (toKlein z) * (a * b) = a + b}` is closed in a compact space, hence compact. On `L`, `a ≠ b` follows from `ideal_chord_distance_identity` (since `|a - z| > 0` for `|z| < 1 = |a|`). The continuous projection `L → DomainEnds` has compact image `C`, and every `q ∈ linked` with `diskCross q ∈ K` satisfies `q ∈ C ×ˢ C`.

### 5. Countability, measure independence, and finiteness — PASS

- **`countable_deck_of_cover`:** Uses `SecondCountableTopology (UniversalCover o)` (via `e`), discreteness of the covering fiber `(hp (p z₀)).discreteTopology_fiber`, `countable_of_Lindelof_of_discrete`, and `IsCancelSMul Γ U` to prove `Countable (FundamentalGroup M o)`.
- **`deckDomain_measure_eq` and `current_domains_finite`:** For `α, β ∈ (geodesicCurrents action).1`, regularity (`Measure.Regular`) on locally compact second-countable `DomainEnds` gives `SigmaFinite` and finite mass on compact `C`, so `(α.val.prod β.val) (C ×ˢ C) = α.val C * β.val C < ⊤` and `(α.val.prod β.val) D.val ≠ ⊤`. Product measure invariance under `action γ × action γ` restricts to `ν = (α.val.prod β.val).restrict linked`; every Borel transversal in `Domain` satisfies Mathlib's `IsFundamentalDomain Γ V ν`, so `IsFundamentalDomain.measure_eq` yields `(currentIntersection action).2 D₁ α β = (currentIntersection action).2 D₂ α β` and hence finiteness for every `D₁ : Domain`.

### 6. Quality and non-blocking notes

- All helper definitions and theorems in `Provider/Paper/IntersectionFundamentalDomain.lean` are `private`, with no leaked global instances and clear modular structure.
- Non-blocking quality warning from `lead-3-domain-integration.json`: `file_long@1085` (1085 lines > 1000). Acceptable as-is; no API or soundness impact.

## What was not checked

- Did not re-run `lake build`, `integration_check.py`, `quality_report.py`, or a separate `#print axioms` Lean probe; relied on the verified committed manifest `campaign/reviews/lead-3-domain-integration.json` (which passed `node-gates`, `lean`, `fingerprints`, `importers`, `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality`, `joint-import`, `holes`, and `config-pins`) and Lead 3's reported separate axiom check (`propext`, `Classical.choice`, `Quot.sound`). Full remote build and axiom audit remain with the milestone `remote_verify.py` check.
- Did not commit any files or change node status; report and verdict line remain uncommitted in the working tree for intake/coordinator publication.
