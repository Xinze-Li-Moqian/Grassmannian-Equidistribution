# selection-expansion-v6: independent expansion review of GE-S5-current

## Provenance

- **Role / Stage:** independent `reviewer`, stage `expansion`
- **Package:** `selection`
- **Agent / Model / Effort:** `antigravity` / Gemini 4 Neon (Medium) / `default`
- **Task:** `task_5bba395bcd78`
- **Dispatch:** `ctx_d1835086c832`
- **Orca session ID:** `orca_session_id:a585e8a1-bfdb-421c-9d94-923f54e0fc22`
- **Terminal handle:** `structworker_897313b2-e1ac-4f5e-b45f-f719ab10dd3b` (not a `term_…` handle, so the Dispatch id `ctx_d1835086c832` is used in the Review log line)
- **Date:** `2026-12-14`
- **Independence:** Fresh review session; authored nothing in `selection`, made no proof contribution, wrote no Lean, and compiled nothing.

## Verdict

| Node | Declaration | Proof Layout | Verdict |
| --- | --- | --- | --- |
| `GE-S5-current` | `GrassmannianYangyang.fixedCurveCurrentSequence` | `ok` | **PASS** (v5 findings K2, K3, N4 resolved; nits N1–N2 and unfrozen `GE-S4-Bonahon` re-check note) |

## Reviewed Candidate and Checked Receipts

- **Candidate commit:** `e5dd3c929a891d818ad8747ed585d4d7b69b507a` (`orchestrator: revise GE-S5-current expansion for K2 and K3`). Main checkout HEAD at review time: `c6c45570b65bab3823f2350342d7445905a15a32`. `git diff e5dd3c929a891d818ad8747ed585d4d7b69b507a -- blueprint/nodes/GE-S5-current.md` was empty prior to appending the Review log line.
- **Committed blob hash** (computed by `campaign_ops.py receipt-hashes --commit e5dd3c929a891d818ad8747ed585d4d7b69b507a blueprint/nodes/GE-S5-current.md`):
  - `588e8abe2a5ec6814c516c17fd7b2ca890f6327ce7371ccb723f39023831d1eb` — `blueprint/nodes/GE-S5-current.md`
- **Source hash** (`shasum -a 256 paper/sections/05-selection.tex`):
  - `e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123` — `paper/sections/05-selection.tex` (reviewed lines 127–141)
- **Proof-layout check** (project root, `check_blueprint.py --proof-layout GE-S5-current`, exit 0):
  - `ok GE-S5-current: Proof layout as the sketch gate requires`
- **Node name check** (from `formalization_Yangyang/`, `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S5-current.md`, exit 0):
  - `OK check-names: 1 file(s), 13 distinct name(s), 13 found in sources, 0 by Lean probe, 0 unresolved`
- **Frozen statements and definitions checked:**
  - Ran `check_blueprint.py --root ../blueprint --no-build --review <ID>` from `formalization_Yangyang/` for `GE-S5-current`, `GE-S4-density`, `GE-S4-pair`, `GE-S4-crofton`, `GE-S4-domain`, `GE-S5-exist`, `GE-S4-orbit`, and `GE-S4-radon` (all exited 0, `[statement checked]`).
  - Read the exact Lean source files for all eight theorems above plus the frozen definitions `ClosedCurveCurrent.lean`, `GeodesicCurrent.lean`, `CurrentIntersection.lean`, `CurrentLength.lean`, `EndpointCurrent.lean`, `OrientationCover.lean`, and `Represents.lean`.
  - Read `blueprint/nodes/GE-S4-Bonahon.md` and prior review `campaign/reviews/selection-expansion-v5.md`.

## Finding-by-Finding Comparison Against v5 and Full Step Audit

### 1. Resolution of v5 findings (`K2`, `K3`, `N4`)

- **v5 K2 (blocking: `down n ∈ (geodesicCurrents action).1` in the nonorientable branch) — RESOLVED.**
  - `GE-S5-exist`, `GE-S4-orbit`, and `GE-S4-radon` are now in `proof_inputs`.
  - Step 2 certifies `d n ∈ (geodesicCurrents action).1` uniformly in both orientation branches without relying on proper discontinuity on `E`:
    1. From `(closedCurveCurrent g o boundary).1 (δ n) (d n)`, it proves `δ n ≠ 1` directly from `Primitive` (`b₀ ^ m = 1` with `0 < m` implies `b₀ ^ (m + 1) = b₀`, contradicting `m + 1 = 1`).
    2. With `hgN := interior_subset hg` (`NoConjugatePoints g`), `classMinimizer g (δ n)` (`GE-S5-exist`) supplies `γ' : MarkedOrbit g` with `g.represents (δ n) γ'` (hence `Represents g (δ n) γ'` by `Or.inl`), giving `(closedCurveCurrent g o boundary).2 γ' (d n)`.
    3. `orbitalCurrent g hAux hgN o` (`GE-S4-orbit`) matches the exact disk/covering/deck/boundary data of `fixedCurveCurrentSequence` and yields `H : (endpointCurrent g p hp).2.2 ν (d n)` for `ν := Real.toNNReal γ'.period • (symmetrizedOrbit (reversal g) γ').toFiniteMeasure`.
    4. Unfolding `endpointCurrent` (`EndpointCurrent.lean:53-55`), the second and third conjuncts of `H` are verbatim `(ν : Measure (UnitSphere g)).map (reversal g) = ν` and `∀ t : ℝ, (ν : Measure (UnitSphere g)).map (geodesicFlow g t) = ν`.
    5. Specializing the second clause of `endpointCurrentRadon g hAux hgN o` (`GE-S4-radon`, `EndpointCurrentRadon.lean:66-71`) to the same disk/covering/deck/boundary/action data and applying its universal conjunct at `d n` with `H` yields `d n ∈ (geodesicCurrents action).1`, including both `Measure.Regular` and `action`-invariance.
- **v5 N4 (nit: `δ n ≠ 1` from `Primitive`, and `hx : projection x = o` with `subst`) — RESOLVED.**
  - Both fixes are explicitly present in Step 2 (`Primitive` proof of `δ n ≠ 1`) and Step 1 (choosing `x` with `hx : projection x = o` and substituting `hx` before forming the based data).
- **v5 K3 (orientable branch transfer from `GE-S4-Bonahon`) — RESOLVED AT EXPANSION LEVEL.**
  - Step 1 now gives a complete, self-contained four-bullet local proof of conclusions 1 and 2 in the disconnected-cover (orientable) case directly from `GE-S4-Bonahon` (Propositions 4.4–4.5) and `GE-S4-domain`, detailed below.

### 2. Audit of Every Step Against Frozen Inputs and Source

- **Source correspondence (`paper/sections/05-selection.tex:127-141`):** Faithfully expands `eq:approx-current` (`w_n c_n → C_g`, `w_n > 0`) and `eq:length-limit` (`w_n ℓ_h(c_n) → ℓ_h(C_g)` for all `h ∈ N`). No reuse-map citations (`ml: []`).
- **Step 1 — Connected orientation cover branch:**
  - Correctly derives `SecondCountableTopology` on `Cover` from the two local sheets over a countable basis of evenly covered open sets, substitutes `hx : projection x = o`, and constructs the index-2 normal subgroup `H = range j` and second-coset representative `b ∉ range j` with `Γ = H ∪ bH`.
  - Applies `orientationCoverCurveDensity` (`GE-S4-density`) with exact matching binders/hypotheses (`ConnectedSpace Cover`, `SecondCountableTopology Cover`, `hAux`, `x`, `e`, `deck`, `boundary`, `action`, `b`) to `Cg`, setting `w_n = w_up_n / 2`, `δ_n = j (γ_n)`, `d_n = down n`. Notes correctly that `(closedCurveCurrent hAux o boundary).1` is definitionally independent of the metric (`ClosedCurveCurrent.lean:47-51`), so it equals `(closedCurveCurrent g o boundary).1`.
  - Constructs the upstairs domain `D ∪ (b × b) D` and justifies triviality of the stabilizer of a linked ordered pair from the unique disk crossing and freeness of the deck action on the disk (avoiding any uncovered citation to `GE-S4-domain` for freeness). Applies `orientationCoverIntersection` (`GE-S4-pair`) with `D` and the upstairs domain, and composes its joint continuity into `ℝ≥0∞` with `ENNReal.toReal` at finite values (finiteness from `GE-S4-domain` / `orientationCoverIntersection`).
- **Step 1 — Disconnected orientation cover branch (new local proof of oriented endpoint transfer):**
  - Path lifting shows each connected component of the 2-sheeted orientation cover maps surjectively onto connected `M`, hence has one sheet and provides a continuous section orienting `M`. The auxiliary hyperbolic disk isometry makes `(M, hAux)` a closed connected oriented hyperbolic surface with `χ(M) < 0` and full convex core, matching `GE-S4-Bonahon`.
  - **Bullet 1 (transverse ↔ endpoint correspondence):** Lifting small transversals of the unoriented geodesic foliation in `P(M)` to open endpoint charts in `E`, gluing via a disjointized countable subcover, recovering local Radon regularity on locally compact second-countable `E`, and transferring compactly supported continuous tests via finite partitions of unity gives a scaling-preserving homeomorphism between Bonahon's transverse measures and `A = (geodesicCurrents action).1` with the vague topology.
  - **Bullet 2 (closed leaves ↔ `closedCurveCurrent`):** Cyclic translation stabilizer generated by the primitive traversal `b_0` (discreteness from properness on the disk; no reversal because a reflection of the axis fixes a point; no proper root because a root commutes with `b_0`, preserves its axis, and gives a shorter translation), fixed distinct ends, counting on distinct translates `range translate`, and multiplicity `m` scaling match `(closedCurveCurrent g o boundary).1` verbatim.
  - **Bullet 3 (sequential extraction from Prop. 4.4):** Compact exhaustion of `E` with interiors covering `E`, nonnegative compactly supported cutoffs equal to `1` on each exhaustion set, countable uniformly dense test families on each compact support, matching the first `n` integrals within `1 / (n + 1)` via Bonahon Prop. 4.4, uniform compact mass bounds (including the finitely many initial terms), and sup-norm approximation yield vague convergence on all of `C_c(E)` with no sheet factor.
  - **Bullet 4 (intersection pairing from Prop. 4.5 + `GE-S4-domain`):** Equivariant upstairs identification of ordered linked pairs with the off-diagonal fiber product on the disk, quotienting by the diagonal deck action, countable disjoint Borel partition subordinate to lifted crossing boxes to form a Borel fundamental domain `D_0` whose product mass is Bonahon's pairing, and transferring mass from `D_0` to `D` via `GE-S4-domain` (`intersectionFundamentalDomain`, applied on the base surface `M` with the full deck group, where its frozen statement applies verbatim) establishes joint continuity of `(I_D q.1 q.2).toReal` on `A × A`.
- **Step 2:** Verified above (resolves K2 and N4).
- **Step 3 (positive homogeneity of `currentLength`):** Scaling by `ENNReal.ofReal (w n)` (`w n > 0`) preserves `Regular` and `action`-invariance; `Measure.prod_smul_left`, `Measure.smul_apply`, finiteness from `GE-S4-domain`, `ENNReal.toReal_mul`, and `ENNReal.toReal_ofReal` yield `currentLength ... α_n Ch hCh = w n * currentLength ... (c n) Ch hCh`, matching `CurrentLength.lean` and `CurrentIntersection.lean` verbatim.
- **Step 4 (length limit for every `h ∈ N`):** Applies `GE-S5-exist` and `GE-S4-crofton` at `h` for the closed-curve period interpretation (`Crofton.lean:67-70`), lifts vague convergence `α_n → Cg` to the subtype topology on `A`, applies conclusion 2 of Step 1 to `(α_n, Ch) → (Cg, Ch)`, multiplies by `π / 2`, and substitutes Step 3 to obtain the exact final conclusion of `fixedCurveCurrentSequence`.

### 3. Non-Blocking Nits and Re-Check Note

- **N1 (nit, Step 1 connected cover branch):** When showing `D ∪ (b × b) D` is an upstairs Borel fundamental domain, explicitly note the one-line justification that `(b × b) '' D ⊆ linked` (`boundary b : circle ≃ₜ circle` is a circle homeomorphism — equivalently `deck b` is a hyperbolic isometry — so it preserves separation of chord endpoints / interior crossings) and that `b ^ 2 ∈ H` (index-2 normality of `H`) puts `b • z` in the `H`-orbit of `q` when `z = (b * h) • q ∈ D`.
- **N2 (nit, `Open issues` step numbering):** Both bullets in `Open issues` still refer to "Steps 1 and 3" from the v5 layout; in v6, both density and intersection continuity live in **Step 1** (Step 3 is now positive homogeneity).
- **Re-check note (`GE-S4-Bonahon`):** As noted in `Open issues`, `GE-S4-Bonahon` is currently `statement-specified` (unfrozen external stub in `currents`). Once its Lean declaration is frozen, re-check the orientable branch of Step 1 against its exact frozen signature.

## What Was Not Checked

- No Lean files were compiled, no `--lean` fingerprint or proof-status runs were executed, and no proof experiments were performed.
- Exact Lean signature matching against `GE-S4-Bonahon` could not be checked because `GE-S4-Bonahon` has no frozen Lean declaration yet.
- Internal proofs of the input nodes and the `overleaf/` source lines were not audited; only `paper/sections/05-selection.tex:127-141` and the frozen Lean statements/definitions of the inputs were checked.
