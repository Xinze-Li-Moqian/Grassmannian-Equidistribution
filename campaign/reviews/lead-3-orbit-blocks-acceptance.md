# Acceptance Review: `GE-S6-convex` (`lead-3-orbit-blocks-acceptance`)

## Provenance

- **Date:** 2026-12-14
- **Reviewer:** `antigravity` / Gemini 4 Neon (Medium) / `default`
- **Role / Stage:** `reviewer` / `acceptance` (independent; authored nothing in package `special`; statement, expansion, and proof authored by Codex, proof contribution under `ctx_f4d29d705b5e`)
- **Orca Session:** `orca_session_id:630cfc0c-f12d-464d-a05a-8a4b451613f3`
- **Terminal Handle:** `structworker_d286bbb9-9504-4f31-902d-69f8a7b7b728`
- **Task / Dispatch:** `task_fddb7f97cd9f` / `ctx_caba422cdd1a`
- **Assigning Lead Session / Source:** `orca_session_id:8e99e1d1-67a7-4863-bf09-3a983c128420` (Lead 3 `run:run_6736d41a99ff`, source Task `task_80c9e7134526` / Dispatch `ctx_f4d29d705b5e`)
- **Independent Copy Target:** intake `dispatch:ctx_6b3063b291d6` (fallback: paper coordinator `run:run_cef001381d97`)

## Summary of Verdicts

| Node | Declaration | Status / Conditionality | Fingerprint | Verdict |
| --- | --- | --- | --- | --- |
| `GE-S6-convex` | `GrassmannianYangyang.orbitBlocks` | `proved`, unconditional (`conditional_on: {}`) | `n1:00000000b4ca8332` | **PASS** |

## Candidate Commit, Manifest, and Verified File Hashes

Reviewed at immutable candidate commit `6ac39dccf3b8eeb91ad3d873785b870dbbf8b743` (`Lead 3: publish scoped GE-S6-convex integration manifest`, on `formalize-thm11`, contained in main HEAD `d123eb427b932e1fb1eac41aa6d8d23c895816f4`). Working-tree files checked against `6ac39dccf3b8eeb91ad3d873785b870dbbf8b743` with `git diff`: zero differences.

All file hashes verified via `campaign_ops.py receipt-hashes --commit 6ac39dccf3b8eeb91ad3d873785b870dbbf8b743 ...` and confirmed to match `campaign/reviews/lead-3-orbit-blocks-integration.json` (`schema: campaign-integration-manifest/v2`, `verdict: PASS`, `failed: []`, `conditional_on: {}`):

- `405e46851cb6767e4ff06551b819d39d7db8b093cefe590f80f4127776239c19`  `campaign/reviews/lead-3-orbit-blocks-integration.json`
- `cc11f4841c9ca29430cbe05357ec2ee1ac63116fe1761f329df93d1032ad6a7f`  `blueprint/nodes/GE-S6-convex.md`
- `fb042dcc15fac7ae07f6ed7580a4c23b00a6eb5e0cf999158dbc235eff5cd573`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitBlocks.lean`
- `a0ffaec2828dcf747196f07390aaf9d9eed8554a7cdab8f1ea6a552f64f4c132`  `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrbitBlocks.lean`
- `e628c700bdaf3b3ec895a24fec97d6431049b0223caf7b55d089102cdea1e1a2`  `formalization_Yangyang/GrassmannianYangyang.lean`
- `dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24`  `formalization_Yangyang/lean-toolchain`
- `68bb050bad6976d30e98c7eb8bccdefc092da07305b1065bf0cd2a775285fab3`  `formalization_Yangyang/lakefile.toml`
- `fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44`  `formalization_Yangyang/lake-manifest.json`
- `d9cb7275879da0d1b2d2553c7facfb654bb8fa518f0fb77ff3541e2afd28e3f4`  `formalization.json`
- `0da8ab9f5d2558e9b267012d406ecaf68456f52af8b03f0d557b60bfb9822823`  `campaign/reviews/special-leaves-statement-v1.md`
- `97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75`  `paper/sections/06-conclusion.tex`
- `f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4`  `paper/main.pdf`

Additional receipt and name checks:
- `campaign_ops.py check-receipt campaign/reviews/special-leaves-statement-v1.md`: `10 hash claims, 0 mismatches, 0 unchecked`.
- `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/special-leaves-statement-v1.md ../campaign/reviews/lead-3-orbit-blocks-integration.json`: `OK check-names: 2 file(s), 9 distinct name(s), 9 found in sources, 0 by Lean probe, 0 unresolved`.
- Note on manifest commits: `lead-3-orbit-blocks-integration.json` records `commit: dcfdaac796514ac57002bd6c1d3b06db6536efb5` (top-level) and `b2e8ccf9d59fb22674a6e87c2ef6258be37c2725` (`file-hashes.details.commit`), which are the immediate parent commits of `6ac39dccf3b8eeb91ad3d873785b870dbbf8b743`; all 12 recorded file hashes match the committed blobs at `6ac39dccf3b8eeb91ad3d873785b870dbbf8b743` identically.

## Chronology, Fingerprint, and Private Provider Link

Verified via `git log --oneline --stat` and `git diff b76a28ca813615658cc4b39392a60946f66f44c9..6ac39dccf3b8eeb91ad3d873785b870dbbf8b743`:

1. `4ac02270c` (`Prepare special statements for review (leaves)`): added `Frozen/Paper/OrbitBlocks.lean`.
2. `afdbdc9e3` (`Publish the special-leaves-statement-v1 review (ctx_b81aa6c7ee1f, PASS)`): recorded independent statement review pass.
3. `b76a28ca8` (`Freeze GE-S6-convex after its independent statement review`): froze `GE-S6-convex` with fingerprint `n1:00000000b4ca8332`.
4. `17709cb0a` (`orchestrator: expansion GE-S6-convex`): recorded proof expansion.
5. `20427442f` (`Lead 3: prove GE-S6-convex equal-weight orbit blocks`): first added `Provider/Paper/OrbitBlocks.lean` (strictly after freeze `b76a28ca8`).
6. `d4f108b98` (`Link GE-S6-convex to Provider.orbitBlocks; formalized`): linked `Frozen/Paper/OrbitBlocks.lean` to `Provider.orbitBlocks` and updated node status to `formalized`.
7. `6ac39dccf` (`Lead 3: publish scoped GE-S6-convex integration manifest`): committed the integration manifest.

The diff on `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrbitBlocks.lean` from freeze `b76a28ca8` to candidate `6ac39dccf` contains only the two permitted changes:
- added private `import GrassmannianYangyang.Provider.Paper.OrbitBlocks` (non-`public`, so provider internals do not leak to consumers);
- replaced `:= by sorry` with `:= Provider.orbitBlocks ψ ν hinv f L ε hl he`.

Live fingerprint `n1:00000000b4ca8332` matches the recorded fingerprint in `blueprint/nodes/GE-S6-convex.md` and `lead-3-orbit-blocks-integration.json`.

## Finding-by-Finding Mathematical & API Review (`GE-S6-convex`)

### 1. Source Fidelity and Statement Interface — PASS

- **Source:** `paper/sections/06-conclusion.tex:79-88` states that for finitely many continuous tests on the compact quotient, by flow invariance the target integrals equal the mean of the vector of length-$L$ time averages, which is approximated by an equally weighted average of $k \ge 3$ such vectors with repetitions allowed.
- **Frozen statement (`GrassmannianYangyang.orbitBlocks`):** For any compact metric space `X` with `[MeasurableSpace X] [BorelSpace X]`, continuous real flow `ψ : Flow ℝ X`, `ψ`-invariant `ν : ProbabilityMeasure X`, finite test family `f : Fin n → C(X, ℝ)`, `hl : 0 < L`, and `he : 0 < ε`, yields `k : ℕ`, `3 ≤ k`, and `a : Fin k → X` such that `|(∑ j, (∫ t in (0:ℝ)..L, f i (ψ t (a j))) / L) / k - ∫ x, f i x ∂(ν : Measure X)| < ε` for every `i : Fin n`.
- **Division guards (division-by-zero check):** Division by `L` is guarded by `hl : 0 < L`, and division by `(k : ℝ)` is guarded by `3 ≤ k` on the existential witness.
- **Inputs & consumer fit:** Statement input `GE-D1-flow` (`GrassmannianYangyang.Frozen.Geometry.GeodesicFlow`) is `audited` and imported. Consumer `GE-S6-spec` (`GrassmannianYangyang.Frozen.Paper.QuotientSpecification`) applies `orbitBlocks` directly with `ν = (liouville g).map q`, `f : Fin n → C(X, ℝ)`, and `ε / 3`.

### 2. Joint Continuity and Boundedness of Block Integrands — PASS

- `continuous_block` rewrites `∫ t in (0 : ℝ)..L, f (ψ t x)` to `∫ t in Icc 0 L, f (ψ t x)` using `intervalIntegral.integral_of_le hL.le` and `integral_Icc_eq_integral_Ioc`, then establishes continuity via `continuous_parametric_integral_of_continuous` applied to the jointly continuous map `(x, t) ↦ f (ψ t x)` (`f.continuous.comp (ψ.continuous continuous_snd continuous_fst)`) over compact `Icc 0 L`, followed by `Continuous.div_const`.
- `integral_block` establishes joint continuity `hcts : Continuous (fun z : ℝ × X ↦ f (ψ z.1 z.2))`, finite product measure via `isFiniteMeasure_restrict` and `Real.volume_uIoc`, and uniform boundedness `‖f (ψ z.1 z.2)‖ ≤ ‖f‖` (`f.norm_coe_le_norm`), yielding product integrability `hprod` by `Integrable.of_bound`.
- In `orbitBlocks`, the vector block average `u : X → Fin n → ℝ` is continuous (`continuous_pi`), hence Bochner integrable with respect to `ν` via `hc.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace u)`.

### 3. Invariance and Interval Fubini — PASS

- `integral_block` extracts `Measure.map (ψ t) (ν : Measure X) = (ν : Measure X)` from `ν.toMeasure_map` and `hinv t`, giving `∫ x, f (ψ t x) ∂ν = ∫ x, f x ∂ν` via `integral_map` with `(ψ.continuous_toFun t).measurable.aemeasurable` and continuity-based a.e. strong measurability of `f`.
- Applying `integral_div`, `← intervalIntegral_integral_swap hprod`, `htime`, `intervalIntegral.integral_const`, and field simplification (with `0 < L`) proves `∫ x, (∫ t in (0 : ℝ)..L, f (ψ t x)) / L ∂ν = ∫ x, f x ∂ν`.
- In `orbitBlocks`, `ContinuousLinearMap.proj i` commutes with the Bochner integral (`ev.integral_comp_comm hi`) to identify `(∫ x, u x ∂ν) i = ∫ x, f i x ∂ν`.

### 4. Vector Mean in Closed Convex Hull and Empty Test List — PASS

- `approximate_integral` applies `(convex_convexHull ℝ _).closure.integral_mem isClosed_closure ... hu` in the complete normed space `E = Fin n → ℝ` to show `∫ x, u x ∂μ ∈ closure (convexHull ℝ (range u))`.
- `Metric.mem_closure_iff` and `mem_convexHull_iff_exists_fintype` produce a finite index type `ι`, nonnegative weights `p : ι → ℝ` with `∑ i, p i = 1`, and points `x : ι → X` with `dist (∑ i, p i • u (x i)) (∫ x, u x ∂μ) < ε / 2`.
- **Empty test list (`n = 0`):** Because `ν` is a `ProbabilityMeasure X`, `X` is nonempty, `range u` and `convexHull ℝ (range u)` are nonempty in `Fin 0 → ℝ`, and `approximate_convex_sum` still produces `k ≥ 3` and `a : Fin k → X`, satisfying `∀ i : Fin 0, ...` vacuously.

### 5. Normalized Ceiling Approximation and Finite Sigma Enumeration — PASS

- `tendsto_ceil_mul_div` bounds `0 ≤ (⌈(m : ℝ) * p⌉₊ : ℝ) - m * p ≤ 1` for `p ≥ 0` and proves `(⌈(m : ℝ) * p⌉₊ : ℝ) / m → p` as `m → ∞`.
- `approximate_convex_sum` sets `count m i := ⌈(m : ℝ) * p i⌉₊`, `total m := ∑ i, count m i`, and `weight m i := (count m i : ℝ) / m`. As `m → ∞`, `∑ i, weight m i → 1` and `∑ i, weight m i • u (x i) → ∑ i, p i • u (x i)`, so the normalized weighted average converges to `∑ i, p i • u (x i)`.
- Choosing `m ≥ 3` with distance `< ε / 2` gives `3 ≤ m ≤ total m` (since `m = ∑ i, m * p i ≤ ∑ i, count m i = total m`), ensuring `3 ≤ k` and `(total m : ℝ) ≠ 0`.
- Integer repetitions are enumerated by `e : (Σ i, Fin (count m i)) ≃ Fin (total m)` (`Fintype.equivFinOfCardEq`), with `a j := x (e.symm j).1` and `hsample : ∑ j, u (a j) = ∑ i, (count m i : ℝ) • u (x i)` via `e.sum_comp` and sigma-type sum decomposition.
- Cancellation of `m` identifies `(total m : ℝ)⁻¹ • ∑ j, u (a j)` with `(∑ i, weight m i)⁻¹ • ∑ i, weight m i • u (x i)`. The triangle inequality yields `dist < ε` in `Fin n → ℝ`, and the coordinate-to-sup-norm bound transfers this to the strict error bound `< ε` for every coordinate `i : Fin n` simultaneously.
- `Lean correspondence` in `blueprint/nodes/GE-S6-convex.md` accurately describes this closed-convex-hull + ceiling-rounding route.

### 6. Unconditionality and Axioms — PASS

Verified directly in the campaign Lake project via `lake env lean` (log: `formalization_Yangyang/.lake/logs/review-orbit-blocks/axioms.out`, exit 0):
- `'GrassmannianYangyang.orbitBlocks' depends on axioms: [propext, Classical.choice, Quot.sound]`
- `'GrassmannianYangyang.Provider.orbitBlocks' depends on axioms: [propext, Classical.choice, Quot.sound]`

The proof is completely unconditional (`conditional_on: {}`), with no `sorry`, no `admit`, and only standard Lean axioms.

### 7. Code Quality and API — PASS

The provider file (`171` lines) is concise, self-contained, keeps all five helper lemmas `private`, declares no unnamed or global instances, and passes the manifest's `quality` (`linters: true`), `joint-import`, and `holes` checks.

## Scope Not Checked

- Did not re-run a full project build or full `integration_check.py` / `remote_verify.py` (per acceptance review rules, reused the validated mechanical results in `campaign/reviews/lead-3-orbit-blocks-integration.json` and independently verified committed hashes, git chronology, frozen diff, receipt/name checks, Lean axioms, and the full mathematical and Lean proof).
- Other nodes in package `special` (`GE-C6.1`, `GE-R6.2`, `GE-S1-nonpositive`, `GE-S5-primitive`, `GE-S6-inject`, `GE-S6-lift`, `GE-S6-nofocal`, `GE-S6-null`, `GE-S6-parallel`, `GE-S6-quotient`, `GE-S6-spec`, `GE-S6-sphere`) are outside this acceptance scope.
