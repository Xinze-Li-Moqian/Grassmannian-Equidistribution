# Geodesics · Returns statement v2 — statement review

2026-12-13. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_99a32b82bdda`, Dispatch `ctx_43b2811bf0ac`, session `orca_session_id:19cf85f1-69ff-4a97-b120-693652ca94e6`, terminal `structworker_dde663ed-c724-44ac-aa81-3fbaf0c73c03`, assigning lead coordinator session `orca_session_id:74bcd8c8-fb0e-408f-9901-94403329b73f`. Authored nothing in `geodesics` (recorded contributors: codex / gpt-6.3-astra).

## Per-node verdicts

- `GE-S5-iterate` (`GrassmannianYangyang.iterateHyperbolic`): **PASS**
- `GE-S5-prime` (`GrassmannianYangyang.primeHyperbolic`): **FAIL**

## Candidate receipt

```
commit 23f21ef855d9492bd348c537b4fc84e784db28e5
sha256 4cb219fcbb7f2d591b398eb7e5ea64759c92372bdf5e46dd222a11ded03719aa  blueprint/nodes/GE-S5-prime.md
sha256 357e490bc24c9cbe456255420abbae53f55e291756cbf53b75b07595ba429c77  blueprint/nodes/GE-S5-iterate.md
sha256 a2eac42b816fc104fde3d75ebeb07104676b5374f2a8f382e62fa3d0ae60c908  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimeHyperbolic.lean
sha256 d168506c0ddeb20e75d20969ee7993a7c2e07cfb02054c91bea2c4583d6eab2e  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IterateHyperbolic.lean
(computed by: campaign_ops.py receipt-hashes --commit 23f21ef855d9492bd348c537b4fc84e784db28e5 blueprint/nodes/GE-S5-prime.md blueprint/nodes/GE-S5-iterate.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimeHyperbolic.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IterateHyperbolic.lean)
```

Working-tree blobs of all four candidate files matched `23f21ef855d9492bd348c537b4fc84e784db28e5` (`git diff 23f21ef855d9492bd348c537b4fc84e784db28e5 -- ...` empty prior to appending the two Review log lines).

Validated print logs (generated sequentially via `check_blueprint.py --root ../blueprint --review <ID>` from formalization_Yangyang and validated via `check_blueprint.py --root blueprint --check-print`):

```
OK formalization_Yangyang/.lake/logs/geodesics-GE-S5-prime-v2-review.log: 2644 bytes uncompressed, sha256 485977b41f3b17b5fe25b6a817e8a9a23fe75225da79f4c5201bd460c856f2ea; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/geodesics-GE-S5-iterate-v2-review.log: 2479 bytes uncompressed, sha256 e219b1ea6d38f736d1c785d6951d999c9a45eb501ed9d53db33dcd3ffb72a287; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
```

## Finding-by-finding review

### GE-S5-iterate (`GrassmannianYangyang.iterateHyperbolic`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/geodesics-GE-S5-iterate-v2-review.log` (0 elisions) against `blueprint/nodes/GE-S5-iterate.md`, the v1 failure in `campaign/reviews/geodesics-bridges-statement-v1.md`, source replacement (`Contreras–Mazzucchelli` App. A.1, `Contreras–Paternain` §4, `Contreras` §2, replacing `paper/sections/05-selection.tex:62-95`), statement inputs (`GE-D2-return`, `GE-D1-region`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-sphere`), and consumer `GE-L5.2` (`GrassmannianYangyang.uniqueNondegenerate` in `UniqueNondegenerate.lean`).

- **v1 failure resolved.** The unused Euler hypothesis `(χ : surfaceEuler B M < 0)` has been removed from `GrassmannianYangyang.iterateHyperbolic`, `GE-D4-chi` has been removed from `statement_inputs`, and the `SurfaceEuler` import has been removed. This aligns `GE-S5-iterate` with its sole consumer `GE-L5.2` (`GrassmannianYangyang.uniqueNondegenerate`), which drops `χ(M) < 0`.
- **Imports hygiene.** `IterateHyperbolic.lean` imports only frozen GrassmannianYangyang modules (`HasMultiplier`, `NoConjugatePoints`, `SmoothMetric`, `MarkedOrbit`, `GeodesicFlow`, `UnitSphere`) and has no original Section05 imports.
- **Hypotheses, domain, quantifiers, and conclusions.** Assumes a 2-dimensional real inner product space `B` (`Fact (Module.finrank ℝ B = 2)`), a closed connected smooth surface `M` (`IsManifold (modelWithCornersSelf ℝ B) (↑⊤ : WithTop ℕ∞) M`, `CompactSpace M`, `T2Space M`, `SecondCountableTopology M`, `MeasurableSpace M`, `BorelSpace M`, `ConnectedSpace M`) with no orientability restriction, `g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}` in the smooth metric topology (scoped MetricCInfty), and an arbitrary `γ : MarkedOrbit g`. Concludes `(∃ n : ℕ, 0 < n ∧ γ.period = (↑n : ℝ) * (geodesicFlow g).minimalPeriod γ.point) ∧ g.HyperbolicReturn γ.point γ.period ∧ g.NondegenerateReturn γ.point γ.period`. The `Nat.cast` coercion `(↑n : ℝ)` with `0 < n` accurately captures `T = n T₀` for integer `n ≥ 1`, `HyperbolicReturn` excludes all complex multipliers of modulus 1, and `NondegenerateReturn` excludes multiplier 1.

No defects found.

### GE-S5-prime (`GrassmannianYangyang.primeHyperbolic`) — FAIL

Compared the elaborated type in `formalization_Yangyang/.lake/logs/geodesics-GE-S5-prime-v2-review.log` (0 elisions) against `blueprint/nodes/GE-S5-prime.md`, the v1 failure in `campaign/reviews/geodesics-bridges-statement-v1.md`, source replacement (`Contreras–Mazzucchelli` App. A.1, `Contreras–Paternain` §4, `Contreras` §2, replacing `paper/sections/05-selection.tex:62-95`), statement inputs (`GE-D2-return`, `GE-D1-region`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-sphere`), proof inputs (`GE-X-symplecticReturn`, `GE-X-greenLine`, `GE-X-primeReturnPerturbation`), `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Return.lean`, and consumer `GE-S5-iterate`.

- **v1 failure resolved.** The unused Euler hypothesis `(χ : surfaceEuler B M < 0)` has been removed from `GrassmannianYangyang.primeHyperbolic`, `GE-D4-chi` has been removed from `statement_inputs`, and the `SurfaceEuler` import has been removed.
- **Defect (original Section05 import).** `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimeHyperbolic.lean` line 8 imports `GrassmannianEquidistribution.Paper.Section05.Lemma_5_2.Return` and refers to `GrassmannianEquidistribution.SmoothMetric.HasReturnTrace` in the first conjunct of `GrassmannianYangyang.primeHyperbolic`. Under owner rule `msg_79fae0527d77` (and lead hold notice `msg_ff987fbac5b2`), frozen statements may not import definitions from original Section05.
- **Required fix.** Remove `public import GrassmannianEquidistribution.Paper.Section05.Lemma_5_2.Return` from `PrimeHyperbolic.lean`, inline the transverse return-chart trace predicate directly using the frozen `ReturnChart` / `FlowCoordinates` API (or a frozen GrassmannianYangyang definition), and submit a fresh candidate for statement review.
- **Other checks (sound).** All other aspects of the elaborated type match Statement, Conventions, and consumer `GE-S5-iterate`: `hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}` in the smooth metric topology (scoped MetricCInfty), no Euler or orientability restriction, first conjunct `∀ᶠ h in 𝓝 g, ∀ β : MarkedOrbit h, ∃ τ a : ℝ, ... ∧ a ^ 2 - τ * a + 1 = 0` in real arithmetic, and second conjunct `∀ γ : MarkedOrbit g, γ.period = (geodesicFlow g).minimalPeriod γ.point → g.HyperbolicReturn γ.point γ.period`.

## Evidence and limits

- Checked exact candidate blobs at `23f21ef855d9492bd348c537b4fc84e784db28e5` (2 node files and 2 Lean statement files listed in Candidate receipt).
- Checked source passage (`paper/sections/05-selection.tex:55-110`), v1 review report (`campaign/reviews/geodesics-bridges-statement-v1.md`, validated `OK ../campaign/reviews/geodesics-bridges-statement-v1.md: 14 name(s) resolved, 0 unresolved` via `check_blueprint.py --root ../blueprint --check-names`), statement input nodes (`GE-D2-return`, `GE-D1-region`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-sphere`), proof input nodes (`GE-X-greenLine`, `GE-X-primeReturnPerturbation`, `GE-X-symplecticReturn`), consumer `GE-L5.2` (`UniqueNondegenerate.lean`), and original library reference files (`Return.lean`, `Nondegenerate.lean`).
- Incremental verdicts sent to intake `dispatch:ctx_6b3063b291d6`:
  - `GE-S5-prime`: initial PASS (`msg_9ab58608cd07`) immediately superseded by high-priority **FAIL** (`msg_63da064c3aea`) upon receipt of lead hold notice `msg_ff987fbac5b2` (owner rule `msg_79fae0527d77` forbidding original `Section05` imports).
  - `GE-S5-iterate`: **PASS** (`msg_4166d358c0ba`).
  - Replied to lead hold `msg_ff987fbac5b2` (`msg_bc329b45f5fd`).
- Did not run any full Lake build, parallel build, `lake update`, `cache get`, or edit `formalization/`. Did not create a Git commit in the shared checkout (per reviewer role rules; coordinator/intake integrates). Statement review only: no proof, expansion, acceptance, or freeze verdict is given.
