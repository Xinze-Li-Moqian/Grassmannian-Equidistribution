# selection-expansion-v7: independent expansion review of GE-S5-current

## Provenance

- **Role / Stage:** independent `reviewer`, stage `expansion`
- **Package:** `selection`
- **Agent / Model / Effort:** `antigravity` / Gemini 4 Neon (Medium) / `default`
- **Task:** `task_7d48b270d205`
- **Dispatch:** `ctx_ff0800ee77b5`
- **Orca session ID:** `orca_session_id:3bbbde1d-6906-4124-aede-a3a2e973cd16`
- **Terminal handle:** `structworker_1a0c4a12-0454-4cb6-a4c9-8faf93e2b369` (not a `term_…` handle, so Dispatch ID `ctx_ff0800ee77b5` is used in the Review log line)
- **Date:** `2026-12-14`
- **Independence:** Fresh review session; authored nothing in `selection`, made no proof contribution, wrote no Lean, and compiled nothing.

## Verdict

| Node | Declaration | Proof Layout | Verdict |
| --- | --- | --- | --- |
| `GE-S5-current` | `GrassmannianYangyang.fixedCurveCurrentSequence` | `ok` | **PASS** (oriented branch matches frozen `GE-S4-Bonahon` and section (3) of `currents-bonahon-statement-v1.md`; v6 resolutions of K2, K3, N4 preserved; two non-blocking findings F1–F2) |

## Reviewed Candidate and Checked Receipts

- **Candidate commit:** `8730286fb45360a42513ac2e2affcb9f0f1decd8` (`Publish currents-orientation-cover-expansion-v2 (GE-S4-pair PASS) and selection-expansion-v6 (GE-S5-current PASS)` on `formalize-thm11`; contained in main HEAD `2b45506fd750a13dfd1766cbc564bfc9dd9166a3`).
- **Committed blob hash** (computed by `campaign_ops.py receipt-hashes --commit 8730286fb45360a42513ac2e2affcb9f0f1decd8 blueprint/nodes/GE-S5-current.md`):
  - `e2f9f81e543294930c3e57446f73a6f7917aaca570a76d31dac1a9d6459a12dc  blueprint/nodes/GE-S5-current.md`
  - Verified identical to the working tree copy via `shasum -a 256 blueprint/nodes/GE-S5-current.md` prior to appending the Review log line.
- **Source hash** (`shasum -a 256 paper/sections/05-selection.tex`):
  - `e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123  paper/sections/05-selection.tex` (reviewed lines 127–141)
- **Proof-layout check** (project root, `check_blueprint.py --proof-layout GE-S5-current`, exit 0):
  - `ok GE-S5-current: Proof layout as the sketch gate requires`
- **Node name check** (from `formalization_Yangyang/`, `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S5-current.md`, exit 1):
  - `FAIL ../blueprint/nodes/GE-S5-current.md: 2 of 18 name(s) unresolved: coshSq (line 58); coshSq (line 60); closedLeaf (line 68)`
  - `FAIL check-names: 1 file(s), 18 distinct name(s), 16 found in sources, 0 by Lean probe, 2 unresolved` (Lean probe note: `error: import TauCeti.Analysis.Calculus.TangentCon`). See non-blocking finding F2 below.
- **Frozen statements and definitions checked:**
  - Ran `check_blueprint.py --root ../blueprint --no-build --review <ID>` from `formalization_Yangyang/` for `GE-S5-current`, `GE-S4-Bonahon`, `GE-S4-domain`, `GE-S4-density`, `GE-S4-pair`, `GE-S4-crofton`, `GE-S5-exist`, `GE-S4-orbit`, and `GE-S4-radon` (all exited 0, `[statement checked]`).
  - Read the exact Lean source files: `ExternalBonahon.lean`, `FixedCurveCurrentSequence.lean`, `IntersectionFundamentalDomain.lean`, `ClosedCurveCurrent.lean`, `CurrentIntersection.lean`, `GeodesicCurrent.lean`, `CurrentLength.lean`, `OrientationCoverCurveDensity.lean`, `OrientationCoverIntersection.lean`, `Crofton.lean`, `ClassMinimizer.lean`, `OrbitalCurrent.lean`, `EndpointCurrentRadon.lean`, and `EndpointCurrent.lean`.
  - Read `campaign/reviews/currents-bonahon-statement-v1.md` (especially section (3)), `campaign/reviews/selection-expansion-v6.md`, and the exact diff `git diff e5dd3c929a891d818ad8747ed585d4d7b69b507a..8730286fb45360a42513ac2e2affcb9f0f1decd8 -- blueprint/nodes/GE-S5-current.md`.

## Finding-by-Finding Audit

### 1. Alignment of the Revised Oriented Branch with Frozen `GE-S4-Bonahon` and Section (3) of `currents-bonahon-statement-v1.md`

All five required items from section (3) of `campaign/reviews/currents-bonahon-statement-v1.md` are faithfully and rigorously implemented against the exact frozen Lean signature `GrassmannianYangyang.externalBonahon` (`ExternalBonahon.lean:20-59`):

1. **Full deck group (`Γ := FundamentalGroup M o`) and countability:**
   - Each component of the disconnected orientation cover projects surjectively onto connected `M` by path lifting, hence has one sheet and provides a continuous section orienting `M`.
   - `[Countable Γ]` is justified directly from freeness of the deck action on the discrete fiber of `UniversalCover.proj` in the second-countable disk `Metric.ball (0 : ℂ) 1`.
   - `externalBonahon` is instantiated with `Γ := FundamentalGroup M o` and the full interior disk action `P_γ` from `deck` for `hAux`.
2. **Conjugations `Φ` and `Ψ` with all stated checks:**
   - **Klein-disk conjugation `Φ(z) = 2z / (1 + |z|²)`** (inverse `x ↦ x / (1 + √(1 - |x|²))`, extending by the identity on `S¹`) defines `d_γ = Φ ∘ P_γ ∘ Φ⁻¹ : Γ →* (D ≃ₜ D)`.
   - **Metric / `coshSq` preservation:** The algebraic identities `1 - |Φ(z)|² = (1 - |z|²)² / (1 + |z|²)²` and `coshSq(Φ(z), Φ(w)) = (1 + 2|z - w|² / ((1 - |z|²)(1 - |w|²)))² = cosh²(d_P(z, w))` are exact and match `ExternalBonahon.lean:26-27` and the Poincaré distance hypothesis of `fixedCurveCurrentSequence`. Geodesics (diameters and orthogonal circles `2u·z = 1 + |z|²`) map to Klein chords (`u·x = 1`).
   - **Positive `area` preservation:** Follows from preservation of the lifted orientation of `S` (hence of the usual disk orientation up to a constant sign on connected `D`) and mapping positively traversed geodesic triangles edge-by-edge to positively traversed image triangles.
   - **Freeness, properness, limit set, convex core, and compact quotient `K`:** Freeness comes from uniqueness of lifts and faithfulness; properness is proved cleanly via a finite subcover of `F × F` by disjoint-projection or single-chart sheet product neighborhoods; compact `K` is the finite union of lifts of closures of evenly covered base opens; the radial `coshSq` estimate `0 ≤ 1 - x_n · y_n ≤ cosh(R) √(1 - |x_n|²)` implies `|x_n - y_n|² ≤ 2(1 - x_n · y_n) → 0`, proving `Λ = S¹`, `core = Set.univ`, `0 ∈ interior core`, and `K ⊆ core` meeting every orbit.
   - **Geodesic-space conjugation `Ψ : E → L`, `Ψ(s, p) = (s / 2, -p)`** (inverse `(x, q) ↦ (2x, -q)`): Both directions are verified explicitly (`q * conj x = -x` gives `x ⊥ t` for `t² = q`, yielding distinct unit ends `x ± √(1 - |x|²) t` with sum `2x` and product `-q`). `onLine` (`q * conj(z - x) = z - x`) is verified to be chord incidence `z - x ∈ ℝ · t`, and `onLine (a_γ l) (d_γ z) ↔ onLine l z` follows from `Φ|_{S¹} = id`, boundary extension of `deck`, and endpoint compatibility of `action`.
   - **Current pushforward:** `μ ↦ μ.map Ψ` and its inverse `ν ↦ ν.map Ψ⁻¹` preserve `Measure.Regular`, invariance, and positive scaling; the `core` support condition is automatic since `core = Set.univ`; and composition with `f ∘ Ψ` / `f ∘ Ψ⁻¹` gives continuity both ways for the induced `→C_c ℝ` vague topologies.
3. **Borel fundamental set `W`:**
   - Obtained by disjointizing the finite evenly covered open cover of `S` (subtracting earlier opens) and lifting each Borel piece via the local section homeomorphisms into their chosen sheets in `D`. This directly verifies `MeasurableSet W` and `∀ x : D, ∃! y : D, y ∈ W ∧ ∃ b : Γ, y = d b x`.
4. **Comparison with `D` via `GE-S4-domain`, with no factor of two:**
   - On the open linked locus in `E × E`, the determinant sign condition in `currentIntersection` holds iff the two chords cross at a unique point in `D`, which varies continuously (nonsingular 2×2 linear system), so `D_W = (Ψ × Ψ)⁻¹(X)` is Borel and consists of linked pairs with crossing in `W`. Equivariance, uniqueness in `W`, and freeness of `d` verify that `D_W` is a valid Borel fundamental domain in `E × E`.
   - Regular measures on the compactly exhausted space `E` are σ-finite (`SFinite`), so `Measure.map_prod_map` gives `i(μ.map Ψ, ν.map Ψ) = (μ.prod ν)(D_W)`. Applying `intersectionFundamentalDomain` (`GE-S4-domain`) to `D_W, D` identifies this with `I_D(μ, ν)` with no factor of two (both `X` and `linked` keep the two lines in order). Composing `ContinuousOn` from `externalBonahon` with the continuous pushforward pair into `C ×ˢ C` and `ENNReal.toReal` at finite values yields conclusion 2.
5. **Single closed-leaf counts pulled back along `Ψ` with `Primitive γ` at multiplicity `m = 1`, keeping exhaustion and countable tests:**
   - `E` is locally compact and second countable (compact image of `S¹ × S¹` minus compact image of diagonal). Exhausting `E` by nested compact sets with interiors covering `E`, taking countable uniformly dense test families supported in each compact set plus nonnegative compactly supported cutoffs equal to `1` there, and applying clause 1 of `externalBonahon` to `C_g.val.map Ψ` on neighborhoods matching the first `n` transported tests within `1 / (n + 1)` gives `w_n = (w : ℝ) > 0` and `d_n = (leaf l).map Ψ⁻¹` with `ENNReal.ofReal w_n • d_n → C_g.val` vaguely via uniform compact mass bounds and sup-norm approximation.
   - From `closedLeaf l`, the stabilizer of `l` acts faithfully by translations on the axis (reversals fix a point, contradicting freeness); properness yields a least positive translation `γ` generating the stabilizer and fixing both ends separately. If `c ^ n = γ`, then `n > 0`, `c` commutes with `γ`, and the bounded-distance `coshSq` estimate shows `c` preserves the ideal ends of `l`, hence `c ∈ ⟨γ⟩` and `n = 1`, proving `Primitive γ`.
   - Pulling back `Measure.count.restrict (lifts l)` along the bijection `Ψ⁻¹` yields `Measure.count.restrict (range translate)`, matching `(closedCurveCurrent g o boundary).1 γ (d n)` with representative `γ` and multiplicity `m = 1` verbatim (`ClosedCurveCurrent.lean:46-50`).

### 2. Confirmation of v6 Resolutions (`K2`, `K3`, `N4`) and v6 Nit `N1`

- **K2 (certifying `d n ∈ (geodesicCurrents action).1` without properness on `E`) — STILL HOLDS:** Step 2 is unchanged from v6 and uniformly certifies `d n ∈ (geodesicCurrents action).1` in both branches via `GE-S5-exist`, `GE-S4-orbit`, and `GE-S4-radon` (exact binder and hypothesis match verified against `ClassMinimizer.lean`, `OrbitalCurrent.lean`, `EndpointCurrent.lean`, and `EndpointCurrentRadon.lean`).
- **K3 (orientable branch transfer from `GE-S4-Bonahon`) — STILL HOLDS AND STRENGTHENED:** Now fully concrete against the frozen `GrassmannianYangyang.externalBonahon` signature (audited in section 1 above).
- **N4 (`δ n ≠ 1` from `Primitive`, and `hx : projection x = o` with `subst`) — STILL HOLDS:** Both remain verbatim in Step 2 and Step 1 (connected orientation cover branch).
- **v6 Nit N1 — RESOLVED:** The connected-cover branch of Step 1 now explicitly notes why `(b × b) D ⊆ linked` (boundary homeomorphism permutes complementary arcs, preserving separation) and why `b z = b² j(γ) q` represents the `H`-orbit of `q` since `b² ∈ H`.

### 3. Source Correspondence, Proof Inputs, Reuse Map, and Sketch Readiness

- **Source (`paper/sections/05-selection.tex:127-141`):** Faithfully covers `eq:approx-current` (`w_n c_n → C_g`, `w_n > 0`) and `eq:length-limit` (`w_n ℓ_h(c_n) → ℓ_h(C_g)` for every `h ∈ N`).
- **Proof inputs:** Every step follows from the listed `proof_inputs` (`GE-S4-density`, `GE-S4-pair`, `GE-S4-crofton`, `GE-S4-Bonahon`, `GE-S4-domain`, `GE-S5-exist`, `GE-S4-orbit`, `GE-S4-radon`) and the exact frozen definitions (`geodesicCurrents`, `closedCurveCurrent`, `currentIntersection`, `currentLength`, `endpointCurrent`). Steps 3 and 4 remain unchanged and verified.
- **Reuse-map citations:** `ml: []` (none claimed; apt).
- **Sketch readiness:** The expansion is sufficiently detailed and self-contained for a Lean sketch worker to formalize every step without reading the paper.

### 4. Non-Blocking Findings

- **F1 (non-blocking — stale `Open issues` section, `blueprint/nodes/GE-S5-current.md:116-120`):**
  - Bullet 1 still refers to "Steps 1 and 3" (obsolete v5 step numbering; both density and intersection continuity are now in Step 1, while Step 3 is positive homogeneity of `currentLength`) and to "the transverse-box / unique-crossing transfer from `GE-S4-Bonahon` Conventions" (superseded by the v7 `Φ`/`Ψ`/`W` construction).
  - Bullet 2 still describes `GE-S4-Bonahon` as `statement-specified` (unfrozen) and asks for a re-check once registered, whereas `GE-S4-Bonahon` (`GrassmannianYangyang.externalBonahon`) is now `statement-frozen` (at `88f11d5ff`, fingerprint `n1:00000000dbb89592`) and this revision already uses its exact frozen signature.
  - **Impact:** Non-blocking, because the proof body itself is completely current and unambiguous, but the coordinator/orchestrator should update or clear these two bullets so they do not mislead a sketch worker.
- **F2 (non-blocking — `--check-names` local `let`-bindings, `blueprint/nodes/GE-S5-current.md:58,60,68`):**
  - `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S5-current.md` reports `coshSq` (lines 58, 60) and `closedLeaf` (line 68) as unresolved because they are local `let`-bindings inside `externalBonahon` (`ExternalBonahon.lean:26,44`) rather than top-level Lean declarations (same formatting artifact noted in `currents-bonahon-statement-v1.md`). Non-blocking; optionally remove backticks or clarify them as local `let`-bindings if clean `--check-names` output is desired.

## What Was Not Checked

- No Lean files were compiled, no `--lean` fingerprint/status check or `--deep` axiom audit was run, and no proof experiments were performed.
- Internal proof bodies of the input nodes and the `overleaf/` source file were not audited; only `paper/sections/05-selection.tex:127-141` and the frozen Lean statements/definitions of the target and inputs were checked.
