# Independent Expansion Review v3: currents orientation-cover batch (`GE-S4-density`, `GE-S4-pair`)

## Reviewer Provenance

- **Role / Stage:** independent `reviewer`, stage `expansion`
- **Package:** `currents`
- **Agent / Model / Effort:** `antigravity` / Gemini 4 Neon (Medium) (`gemini-4-neon-medium`) / `default`
- **Task:** `task_ea2b7453612f`
- **Dispatch:** `ctx_66ffc2230040`
- **Terminal / Session handle:** `structworker_26a5be52-825e-476e-a00f-6a5b85ec93e6`
- **Orca session ID:** `orca_session_id:52373dd0-5740-4110-a8e0-2ee905de6a9d`
- **Independence:** Fresh review session; authored no code, blueprint text, or drafts in `currents`.
- **Date:** `2026-12-14`

## Verdicts

| Node | Declaration | Proof Layout | Verdict |
| --- | --- | --- | --- |
| `GE-S4-density` | `GrassmannianYangyang.orientationCoverCurveDensity` | `ok` | **PASS** |
| `GE-S4-pair` | `GrassmannianYangyang.orientationCoverIntersection` | `ok` | **PASS** |

## Reviewed Candidate and Checked Receipts

- **Candidate commit:** `8730286fb45360a42513ac2e2affcb9f0f1decd8` (`Publish currents-orientation-cover-expansion-v2 (GE-S4-pair PASS) and selection-expansion-v6 (GE-S5-current PASS)`), incorporating the math orchestrator's (`codex`, dispatch `ctx_dfc79ede02f1`) revisions of `GE-S4-density` and `GE-S4-pair` to use the frozen `GE-S4-Bonahon` (`GrassmannianYangyang.externalBonahon`, frozen at `88f11d5ff`).
- **Working-tree verification:** `git diff 8730286fb45360a42513ac2e2affcb9f0f1decd8 -- blueprint/nodes/GE-S4-density.md blueprint/nodes/GE-S4-pair.md` returned empty prior to appending the Review log lines, and `shasum -a 256` of both working-tree node files matched the committed blobs at `8730286fb45360a42513ac2e2affcb9f0f1decd8`.
- **Proof-layout check:** `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --proof-layout GE-S4-density GE-S4-pair` exited `0`:
  - `ok GE-S4-density: Proof layout as the sketch gate requires`
  - `ok GE-S4-pair: Proof layout as the sketch gate requires`
- **Frozen statement and definition inspection:** Ran `check_blueprint.py --root ../blueprint --no-build --review <ID>` from `formalization_Yangyang` for `GE-S4-density`, `GE-S4-pair`, `GE-S4-Bonahon`, `GE-S4-axes`, `GE-S4-domain`, `GE-D2-cover`, `GE-D4-current`, `GE-D4-curve`, and `GE-D4-intersection` (all exited `0`, `[statement checked]`), and read the corresponding frozen Lean files directly.

Committed blob hashes at `8730286fb45360a42513ac2e2affcb9f0f1decd8` (computed by `campaign_ops.py receipt-hashes --commit 8730286fb45360a42513ac2e2affcb9f0f1decd8 ...`):

- `8c4ab533ba68cd914a4477dae8af86e91ad135f66d6e12bc7ddf301b77160b25` — `blueprint/nodes/GE-S4-density.md`
- `85b705918b4325c48affa85b4f0ecaa06f95986a0282156a7248d069f8138768` — `blueprint/nodes/GE-S4-pair.md`
- `0165bdd336192302a00c926af065d0b18f96e92e7423d50a81d0ae32ccf797cb` — `blueprint/nodes/GE-S4-Bonahon.md`
- `e6519873517f4a536ecc764b45a2ca7bed1d33e23b5614c0d0ad4724888bbb68` — `blueprint/nodes/GE-S4-axes.md`
- `d4e0b64ee142c4d8c667244181765d6358e3d0a86c75bd17d0e29a855fd97b3b` — `blueprint/nodes/GE-S4-domain.md`
- `31bafdfa95b602bb35b20ec90da0672c448522720fba6c236cbea1b39be30228` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCoverCurveDensity.lean`
- `207d4b9e4971d26f77e7fc225f8b8e0fc533869cfd0d35e91cc17959798eb5e9` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCoverIntersection.lean`
- `f0aac951fc90ac73d98ebd8b64af63166684871aee51ec1d728c9e6b95e70307` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalBonahon.lean`
- `9c16953cade7955410ea865e00d9bb5b7ef62f1eb4b203ff91c2dd9d3c65ba44` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCoverAxisCounting.lean`
- `b4c6dad2e7fd32503695a6e1a5c112f9c2e05a8a20b389c5b05a49f94c22ff1b` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IntersectionFundamentalDomain.lean`
- `51faa953b035226cece86e2ec07caf65d8d1571330818ee5f4fd919f4211eb14` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/OrientationCover.lean`
- `763d08eae7c04bb2a66e15acefec2c100aa168fc4544bf35f23844af9dd0ad44` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/GeodesicCurrent.lean`
- `c207a18c2a2c5c0782c9d0f3b66d04b7551539e0443b279480870d88210f6f4b` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClosedCurveCurrent.lean`
- `7c4b93cdc426cd27780f4f8d12ffa0cd5d9d02b76d090cb9f602ea0ab980ffc3` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentIntersection.lean`
- `d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8` — `paper/sections/04-currents.tex` (reviewed lines 9–57).

## Alignment with `currents-bonahon-statement-v1.md` Section (3)

All revisions in both nodes match the exact Lean interface of `GrassmannianYangyang.externalBonahon` (`ExternalBonahon.lean`) and section (3) of `campaign/reviews/currents-bonahon-statement-v1.md`:

1. **Upstairs group via `j` (`GE-S4-density` Step 1; `GE-S4-pair` Steps 1 and 3):**
   - Both nodes instantiate `externalBonahon` with `Γ := FundamentalGroup Cover x` (universe-polymorphic `{Γ : Type u}` accommodates `FundamentalGroup Cover x`), `[Countable Γ]` proved via injectivity of `j` and injection of the downstairs group into a discrete covering fiber in the second-countable disk, acting on `disk` by `P_γ = deck (j γ)|_disk` and on `E` by `upstairs := action.comp j`.
2. **Poincaré-to-Klein conjugation `Φ` and surface/group hypotheses (`GE-S4-density` Step 1; `GE-S4-pair` Step 1):**
   - `Φ(z) = 2z / (1 + |z|²)` with explicit inverse `x ↦ x / (1 + √(1 - |x|²))` extending by the identity on `S¹`.
   - Checked algebra: `1 - |Φ(z)|² = (1 - |z|²)² / (1 + |z|²)² > 0` and `coshSq(Φ(z), Φ(w)) = (1 + 2|z - w|² / ((1 - |z|²)(1 - |w|²)))² = cosh(d_Poincaré(z, w))²` by the double-angle formula, so `d_γ = Φ ∘ P_γ ∘ Φ⁻¹` preserves `coshSq` and sends Klein chords to Klein chords (diameters to diameters; orthogonal circles `2u · z = 1 + |z|²` to chords `u · x = 1`).
   - Positive `area` preservation: `deck (j γ)` commutes with `UniversalCover o → Cover`, preserving the canonical lifted orientation of `Cover` (hence the usual disk orientation, differing by a constant sign on the connected disk), so positively traversed straight triangles map edge by edge to positively traversed straight triangles, giving `0 < area (d_γ y - d_γ x) (d_γ z - d_γ x)`.
   - Freeness (uniqueness of lifts + faithfulness of based action + injectivity of `j`), properness (compact `F × F` covered by product neighborhoods with at most one deck hit), compact orbit-meeting `K` (finite cover of compact `Cover` by closures inside evenly covered charts), and `Λ = S¹` via `0 ≤ 1 - x_n · y_n ≤ cosh(R) √(1 - |x_n|²)` and `|x_n - y_n|² ≤ 2(1 - x_n · y_n) → 0`, yielding `core = Set.univ`, `(interior core).Nonempty` (`0 ∈ interior core`), and `K ⊆ core`.
3. **Endpoint-to-transversal conjugation `Ψ` and measure transport (`GE-S4-density` Step 1; `GE-S4-pair` Step 3):**
   - `Ψ : E ≃ₜ L` given by `(s, p) ↦ (s/2, -p)` with explicit continuous inverse `(x, q) ↦ (2x, -q)`. Checked: for `u, v ∈ S¹`, `u ≠ v`, `|u + v|/2 < 1`, `|-uv| = 1`, `(-uv)(ū + v̄)/2 = -(u + v)/2`; conversely for `(x, q) ∈ L` with unit square root `t² = q`, `x ⊥ t`, `u, v = x ± √(1 - |x|²) t ∈ S¹` are distinct with `u + v = 2x` and `uv = x² - (1 - |x|²)q = -|x|² q - (1 - |x|²)q = -q`.
   - `onLine (x, q) z` (`q * conj(z - x) = z - x`) holds iff `z - x ∈ ℝ · t`, i.e., open Klein chord incidence; since `Φ` fixes `S¹`, deck extension and endpoint compatibility give `onLine (a_γ l) (d_γ x) ↔ onLine l x` for `a_γ = Ψ ∘ A_γ ∘ Ψ⁻¹`.
   - Pushforward `μ ↦ μ.map Ψ` preserves `.Regular`, conjugates invariance to `a_γ`, satisfies the `core = Set.univ` support condition automatically (landing in `C`), has continuous inverse `ν ↦ ν.map Ψ⁻¹` for the induced `C_c(·, ℝ)` test topologies, and commutes with positive scaling.
4. **Borel fundamental set `W` and comparison with `Dhat` (`GE-S4-pair` Step 3):**
   - Disjointizing the finite evenly covered open cover of `Cover` (used for `K`) by subtracting earlier opens and lifting each Borel piece into its chosen sheet yields a Borel set `W ⊆ D` (`MeasurableSet W`) meeting every `G`-orbit uniquely (`∀ x : D, ∃! y : D, y ∈ W ∧ ∃ b : Γ, y = d b x`), matching line 49 of `ExternalBonahon.lean`.
   - For the resulting `X = {q : L × L | q.1 ≠ q.2 ∧ ∃ x ∈ W, onLine q.1 x ∧ onLine q.2 x}`, `D_W = (Ψ × Ψ)⁻¹(X)` is precisely the Borel set of linked pairs in `E × E` whose continuous crossing point (Step 2) lies in `W`, and is a valid `UpstairsDomain` by equivariance, uniqueness in `W`, and disk freeness.
   - Using `SFinite` and `Measure.map_prod_map`, `i (μ.map Ψ) (ν.map Ψ) = (μ.prod ν) D_W`, which equals `(μ.prod ν) Dhat = (currentIntersection upstairs).2 Dhat μ ν` by the countable-partition argument of Step 3 paragraph 1. Both `X` and `Dhat` keep the two lines in order, with no factor of two.
5. **Direct density transfer and primitive class extraction (`GE-S4-density` Steps 1–2):**
   - Replaces the v1 local foliation transversals and partitions of unity with direct transport along `Ψ : E ≃ₜ L` and `Φ : D_Poincaré ≃ₜ D_Klein`.
   - Step 2 extracts a sequence `(w_n, l_n)` from the first clause of `externalBonahon` using a compact exhaustion of locally compact second-countable `E`, countable uniformly dense test families, and nonnegative compactly supported cutoffs (`1 / (n + 1)` tolerance), pulling back `leaf l_n` along `Ψ⁻¹` with scalar `ENNReal.ofReal (w_n : ℝ) = (w_n : ℝ≥0∞)`.
   - Identifies `up n = (leaf l_n).map Ψ⁻¹` with `(closedCurveCurrent hhat x upstreamBoundary).1 (γ n) (up n)` (multiplicity `m = 1`, `Primitive (γ n)` via cyclic discrete translation stabilizer and bounded-distance ideal endpoint limits, bijective pushforward of `Measure.count.restrict (lifts l_n)` onto `range translate`).

## Per-Node Verification and Continuity with Earlier Passes

### 1. `GE-S4-density` (`GrassmannianYangyang.orientationCoverCurveDensity`) — **PASS**

- **Earlier pass (`currents-orientation-cover-expansion-v1.md`, PASS):** Still holds and is strengthened by removing the informal foliation-chart bridge in favor of the explicit `Φ`/`Ψ` conjugations to frozen `externalBonahon`.
- **Proof inputs:**
  - `GE-S4-Bonahon` (`externalBonahon`): exact binder and hypothesis match verified above (first clause used in Step 2).
  - `GE-S4-axes` (`orientationCoverAxisCounting`): exact signature match in Step 3 (unchanged from v1).
- **Source correspondence (`paper/sections/04-currents.tex:31–52`) & reuse map:** Faithful expansion of single-curve approximation upstairs, symmetrization `(w_n/2)(ĉ_n + τ_* ĉ_n) → Jα`, and projection `Jc_n = ĉ_n + τ_* ĉ_n`. No reuse-map citations (`ml: []`).
- **Sketch readiness:** Every step (covering lift, `Φ`/`Ψ` homeomorphisms, `externalBonahon` hypotheses, countable test exhaustion, `Primitive γ` and `axisMeasure` with `m = 1`, `GE-S4-axes` projection and averaging) is explicit enough for a Lean worker to formalize without reading the paper.

### 2. `GE-S4-pair` (`GrassmannianYangyang.orientationCoverIntersection`) — **PASS**

- **Earlier pass (`currents-orientation-cover-expansion-v2.md`, PASS):** Still holds. All v1-to-v2 fixes (derivation of `ConnectedSpace Cover`, `SecondCountableTopology Cover`, `CompactSpace Cover`, `borel Cover` in Step 1; unique crossing, `T_a(linked) = linked`, equivariance, and freeness on `linked` in Step 2; `SFinite` and countable-partition upstairs transversal independence in Step 3; `b² ∈ H`, `D ⊔ T_b D`, and downstairs-only `GE-S4-domain` in Step 4; continuity of `J`, `(2 : ℝ≥0∞)⁻¹` scaling, `Downstairs` closure, and the four `SFinite` bilinearity equations in Step 5) are preserved intact, and the Bonahon bridge in Steps 1 and 3 now matches the frozen `externalBonahon` signature exactly.
- **Proof inputs:**
  - `GE-S4-Bonahon` (`externalBonahon`): exact binder and hypothesis match verified above (second clause used in Step 3).
  - `GE-S4-domain` (`intersectionFundamentalDomain`): invoked only downstairs in Step 4, matching its frozen signature verbatim.
- **Source correspondence (`paper/sections/04-currents.tex:52–57`) & reuse map:** Faithful expansion of `eq:double-intersection` (`i_{\widehat M}(J\alpha, J\beta) = 2 i_M(\alpha, \beta)`) and descent of joint continuity, symmetry, and bilinearity. No reuse-map citations (`ml: []`).
- **Sketch readiness:** Every step is explicit and detailed enough for a Lean worker to write the sketch and formalize each step without consulting the paper.

## What Was Not Checked

- **External stub `GE-S4-Bonahon`:** `GE-S4-Bonahon` is `external: true` with `by sorry`; no proof body exists to inspect.
- **No Lake build or proof compilation:** No `lake build`, `--lean` proof check, `--deep` axiom audit, or provider proof experiment was run (out of scope for expansion review).
- **No `--check-names` run on external reports:** Neither `GE-S4-density.md` nor `GE-S4-pair.md` cites external review reports or evidence packets in its Proof section.
