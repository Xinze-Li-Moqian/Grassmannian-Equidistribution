# Geodesics · Prime statement v3 — statement review

2026-12-13. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_0aa5c0a1af4a`, Dispatch `ctx_6657efe7d85c`, session `orca_session_id:f1aa5861-7ff8-4484-ba8d-360505c324cc`, terminal `structworker_df12609a-1281-4e61-8252-0051d895f160`, assigning lead coordinator session `orca_session_id:74bcd8c8-fb0e-408f-9901-94403329b73f`. Authored nothing in `geodesics` (recorded contributors: codex / gpt-6.3-astra).

## Per-node verdicts

- `GE-S5-prime` (`GrassmannianYangyang.primeHyperbolic`): **PASS**

## Candidate receipt

```
commit a5c2c3a23ddacd5f3d2a6957cba40215cf275a33
sha256 4cb219fcbb7f2d591b398eb7e5ea64759c92372bdf5e46dd222a11ded03719aa  blueprint/nodes/GE-S5-prime.md
sha256 1d7d6362093771681af6b261b211dc5603178498735d29a192bfad1aad43c00e  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimeHyperbolic.lean
(computed by: campaign_ops.py receipt-hashes --commit a5c2c3a23ddacd5f3d2a6957cba40215cf275a33 blueprint/nodes/GE-S5-prime.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimeHyperbolic.lean)
```

Working-tree blob of `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimeHyperbolic.lean` matched `a5c2c3a23ddacd5f3d2a6957cba40215cf275a33` (`git diff a5c2c3a23ddacd5f3d2a6957cba40215cf275a33 -- formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimeHyperbolic.lean` empty). Working-tree blob of `blueprint/nodes/GE-S5-prime.md` differed from `a5c2c3a23ddacd5f3d2a6957cba40215cf275a33` only by the previously appended v2 Review log entry (`ctx_43b2811bf0ac`) prior to appending this v3 Review log entry.

Validated print log (generated via `check_blueprint.py --root ../blueprint --review GE-S5-prime` from formalization_Yangyang and validated via `check_blueprint.py --root blueprint --check-print`):

```
OK formalization_Yangyang/.lake/logs/geodesics-GE-S5-prime-v3-review.log: 3630 bytes uncompressed, sha256 920f5562a691702a6d05ab9987ca41a602ba07f6b06b9ff1f214ed0911f19e66; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
```

## Finding-by-finding review

### GE-S5-prime (`GrassmannianYangyang.primeHyperbolic`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/geodesics-GE-S5-prime-v3-review.log` (0 elisions, 0 printer failures/fallbacks, 0 Lean errors) against `blueprint/nodes/GE-S5-prime.md`, prior reviews (`campaign/reviews/geodesics-bridges-statement-v1.md`, `campaign/reviews/geodesics-returns-statement-v2.md`), source replacement (`Contreras–Mazzucchelli` App. A.1 p. 15, `Contreras–Paternain` §4 Thm. 4.1 proof and Cor. 4.2 pp. 14–25, `Contreras` §2 pp. 766–767, replacing `paper/sections/05-selection.tex:62-95`), statement inputs (`GE-D2-return`, `GE-D1-region`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-sphere`), proof inputs (`GE-X-symplecticReturn`, `GE-X-greenLine`, `GE-X-primeReturnPerturbation`), underlying definitions (`Multipliers.lean`, `Return.lean`), and sole consumer `GE-S5-iterate` (`GrassmannianYangyang.iterateHyperbolic` in `IterateHyperbolic.lean`).

- **v2 failure resolved (no original Section05 imports).** `public import GrassmannianEquidistribution.Paper.Section05.Lemma_5_2.Return` has been removed from `PrimeHyperbolic.lean`. The file now imports only the six audited frozen `GrassmannianYangyang` modules (`HasMultiplier`, `NoConjugatePoints`, `SmoothMetric`, `MarkedOrbit`, `GeodesicFlow`, `UnitSphere`), matching `statement_inputs` one-to-one with zero original `Section*` imports.
- **v1 failure remains resolved (Euler-independent generality).** No `surfaceEuler B M < 0` hypothesis or orientability restriction is present; the ambient surface hypotheses (`Fact (Module.finrank ℝ B = 2)`, `IsManifold 𝓘(ℝ, B) ∞ M`, `CompactSpace M`, `T2Space M`, `SecondCountableTopology M`, `MeasurableSpace M`, `BorelSpace M`, `ConnectedSpace M`) match `GE-S5-prime` Conventions, consumer `GE-S5-iterate` (`GrassmannianYangyang.iterateHyperbolic`), and `GE-L5.2` verbatim.
- **Inlined return-chart trace predicate.** The first conjunct quantifies `∀ᶠ h in 𝓝 g, ∀ β : MarkedOrbit h, ∃ τ a : ℝ, (∃ e : GrassmannianEquidistribution.FlowCoordinates h.flow β.point (ℝ × ℝ), h.ReturnChart β.period e ∧ LinearMap.trace ℝ (ℝ × ℝ) (fderiv ℝ (e.poincare β.period) 0).toLinearMap = τ) ∧ a ^ 2 - τ * a + 1 = 0`. Here `h` ranges over a neighborhood of `g` in the smooth metric topology (scoped MetricCInfty), `h.flow` is definitionally `geodesicFlow h`, `h.ReturnChart β.period e` (re-exported by `GE-D2-return` / `HasMultiplier`) enforces both chart regularity `e.Regular` and `DifferentiableAt ℝ (e.poincare β.period) 0` (preventing any junk zero `fderiv`), `LinearMap.trace ℝ (ℝ × ℝ)` computes the real trace of the 2-dimensional transverse derivative at the section origin `0`, and `a ^ 2 - τ * a + 1 = 0` is exact real arithmetic. This inlined predicate is definitionally equivalent to the former `HasReturnTrace` without importing `Section05`.
- **Prime hyperbolicity conjunct and consumer alignment.** The hypothesis `hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}` uses the smooth metric topology (scoped MetricCInfty). The second conjunct `∀ γ : MarkedOrbit g, γ.period = (geodesicFlow g).minimalPeriod γ.point → g.HyperbolicReturn γ.point γ.period` restricts to prime closed geodesics (`T = T₀`, the least positive period) and concludes hyperbolicity (no complex multiplier of modulus 1), supplying the exact interface needed by consumer `GE-S5-iterate`.

No defects found.

## Evidence and limits

- Checked exact candidate blobs at `a5c2c3a23ddacd5f3d2a6957cba40215cf275a33` (`blueprint/nodes/GE-S5-prime.md` and `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimeHyperbolic.lean`).
- Checked source passage (`paper/sections/05-selection.tex:55-110`), prior review report `campaign/reviews/geodesics-returns-statement-v2.md` (validated `OK ../campaign/reviews/geodesics-returns-statement-v2.md: 17 name(s) resolved, 0 unresolved` via `check_blueprint.py --root ../blueprint --check-names`), statement input nodes (`GE-D2-return`, `GE-D1-region`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-sphere`), proof input nodes (`GE-X-greenLine`, `GE-X-primeReturnPerturbation`, `GE-X-symplecticReturn`), underlying definitions (`Multipliers.lean`, `Return.lean`), and consumer `GE-S5-iterate` (`IterateHyperbolic.lean`).
- Did not run any full Lake build, parallel build, `lake update`, `cache get`, or edit `formalization/`. Did not create a Git commit in the shared checkout (per reviewer role rules; coordinator/intake integrates). Statement review only: no proof, expansion, acceptance, or freeze verdict is given.
