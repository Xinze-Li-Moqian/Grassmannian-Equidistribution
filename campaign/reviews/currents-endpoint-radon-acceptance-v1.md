# Currents · `GE-S4-radon` v1 acceptance review

2026-12-14. Independent noncontributing acceptance reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_5d14fff7a451`, Dispatch `ctx_21a7a342ce57`, session `orca_session_id:3742af37-fbbc-4f44-a196-4f6b57b8c309`, terminal `structworker_83b0f073-b0f9-4335-804d-4b97d4117115`, assigning lead Run `run:run_9f77944b8d22` (Lead 1; source Task `task_746f5efa196d`, source Dispatch `ctx_ba9c3ab674ba`). Independent report copy addressed to intake `dispatch:ctx_6b3063b291d6` (fallback `run:run_cef001381d97`).

## Per-node verdict

- `GE-S4-radon` (`GrassmannianYangyang.endpointCurrentRadon`, interface v1): **PASS (conditional on external stub `GE-X-morseTracking`)**
  - Proved modulo exactly the registered external stub `GE-X-morseTracking` (`GrassmannianYangyang.externalMorseTracking`, `external: true`, frozen as `by sorry`). Not complete and not eligible for audit promotion while `GE-X-morseTracking` remains.

## Candidate and evidence receipts

Reviewed candidate commit: `a3c367ad32455a158882eed6fa8abdfcac1544d9` (`currents(Lead 1): record GE-S4-radon integration PASS` on `formalize-thm11`; working-tree diff against candidate was empty for `GE-S4-radon.md`, `Frozen/Paper/EndpointCurrentRadon.lean`, and `Provider/Paper/EndpointCurrentRadon.lean` before appending the verdict line).

Committed file hashes computed by `campaign_ops.py receipt-hashes --commit a3c367ad32455a158882eed6fa8abdfcac1544d9`:

```
commit a3c367ad32455a158882eed6fa8abdfcac1544d9
sha256 5f89e28ac60df20147fb3189295d1a6dccdcc92682f490d0670747f3fdefebb0  blueprint/nodes/GE-S4-radon.md
sha256 dc09f03fa5f4e8ada49a43ad6314bdc5fa8d8ab77583840d79f5910d24455667  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/EndpointCurrentRadon.lean
sha256 4ac068243eb5e56e995ee303c83b90f3d93d4c798a2b5aabd8724f38cb3f84a2  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/EndpointCurrentRadon.lean
sha256 591bbece13933d6cad4e210ff8903502ddd9454ab0f251057fcef2a45fcb87ea  campaign/reviews/currents-endpoint-radon-integration.json
sha256 b97f7642433498b3b96a2ddaf096df4d1e5047677afd23962d8ad77ba4ecd562  campaign/reviews/currents-endpoint-radon-link-v1.md
sha256 d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
sha256 4838da1c151ca9534d33168e16b67d3115c20e648193ac0c087fcab5d4c1ac55  blueprint/nodes/GE-X-morseTracking.md
sha256 97a9708cc9a4a351589cfc5f7852f79cc99eb27e4fc1871a415dfb6e348bd1b4  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalMorseTracking.lean
```

Saved mechanical logs inspected (no Lake builds run):
- Integration manifest `campaign/reviews/currents-endpoint-radon-integration.json`: `PASS` across `status`, `node-gates`, `lean` (`proved`), `fingerprints` (`n1:00000000e0cbffd1`), `importers` (`GE-P5.3`, `GE-S5-diagonal`, `GE-S5-limit` all unchanged), `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality` (`0` failing files), `joint-import`, `holes` (no `sorry`/`admit`/`axiom` outside frozen stubs), `config-pins`.
- Linked axiom log `formalization_Yangyang/.lake/logs/currents-radon-linked-axioms.log` and link probe `formalization_Yangyang/.lake/logs/currents-radon-link-probe.log`:
  `'GrassmannianYangyang.endpointCurrentRadon' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]`.
- Re-ran `check_blueprint.py --root ../blueprint --no-build --check-names ../campaign/reviews/currents-endpoint-radon-integration.json ../campaign/reviews/currents-endpoint-radon-link-v1.md` from formalization_Yangyang: exit `0`, `OK check-names: 2 file(s), 1 distinct name(s), 1 found in sources, 0 by Lean probe, 0 unresolved`.

## Finding-by-finding verification

### 1. Frozen statement, source fidelity, and linkage (`EndpointCurrentRadon.lean`)
- **Source (`paper/sections/04-currents.tex:110–117, 174–189`):** Asserts that lifted `g`-lines with endpoints in a compact set of unordered pairs meet a fixed compact ball and spend uniformly positive time in a slightly larger ball, giving local finiteness of the endpoint pushforward `𝒞_g(ν)` obtained by pushing the oriented transverse measure once through the unordered endpoint map, hence a `Γ`-invariant Radon measure for every finite flow- and reversal-invariant `ν`.
- **Frozen statement and linkage:** `git diff 59a5001f9d7276acbba1bf0bce5f1e1dabec74d4..a3c367ad32455a158882eed6fa8abdfcac1544d9` on `Frozen/Paper/EndpointCurrentRadon.lean` confirms the only changes since freeze are adding `import GrassmannianYangyang.Provider.Paper.EndpointCurrentRadon` and replacing `by sorry` with `Provider.endpointCurrentRadon g h hg o`. The frozen fingerprint remains `n1:00000000e0cbffd1`, and the linked provider `Provider.endpointCurrentRadon` matches the frozen signature verbatim.
- **Confirmed division-by-zero / `Real.sqrt` note (`node-gates`):** Both occur solely in the Poincaré disk distance formula `2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2)))` for `z, w ∈ Metric.ball 0 1`, where `(1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2) > 0` strictly.

### 2. Freeze / expansion / provider chronology
Verified via `git log --stat` on `GE-S4-radon.md`, `Frozen/Paper/EndpointCurrentRadon.lean`, and `Provider/Paper/EndpointCurrentRadon.lean`:
1. `13fbe93e35d5` (2026-12-13 22:26): prepared `Frozen/Paper/EndpointCurrentRadon.lean`.
2. `c15ae6dfbe90` (2026-12-13 22:49): published independent statement review (`ctx_1fb1504e6d65`, PASS).
3. `59a5001f9d72` (2026-12-13 22:50): froze `GE-S4-radon`.
4. `87a644fa5e69` (2026-12-13 22:54): expanded proof in `GE-S4-radon.md`.
5. `8dde41781ee7` (2026-12-13 23:03): published independent expansion review (`ctx_df5ab130845d`, PASS).
6. `9a6a8ca781fb` (2026-12-14 01:25): first committed `Provider/Paper/EndpointCurrentRadon.lean` (830 lines) and updated `Lean correspondence`.
7. `7693e5f95e74` (2026-12-14 01:27): added direct `GE-D2-radial` proof input.
8. `24a78d3bba25` (2026-12-14 01:41): linked frozen declaration to provider and marked `formalized`.
9. `a3c367ad3245` (2026-12-14): recorded integration PASS.

Chronology is strictly compliant; no provider or helper Lean predates the freeze.

### 3. Direct disk proof of the compact-ball and visit-time bounds (Steps 1–2)
- The provider refines the expansion's Klein chord midpoint route into a direct Poincaré-disk argument accurately documented in `Lean correspondence`:
  - `scaledExp x y = ‖x - y‖ + √(‖x - y‖² + (1 - ‖x‖²)(1 - ‖y‖²))` satisfies `scaledExp x y = exp(hyperbolicDist x y / 2) * √(diskGap x) * √(diskGap y)` (`scaledExp_eq`) and reduces to `2 ‖x - y‖` when either argument lies on the unit circle (`scaledExp_boundary_left`, `scaledExp_boundary_right`).
  - Along a unit-speed Poincaré line (`line_scaledExp_multiplicative`), additivity of distance on `[t - s, t]` and `[t, t + s]` passes via `scaledExp_tendsto` as `s → +∞` to `2 ‖line t - a‖ ‖line t - b‖ = ‖a - b‖ (1 - ‖line t‖²)` (`line_boundary_identity`).
  - By `intermediate_value_univ₂_eventually₂`, `normalized_line_visits` finds an equidistant point `t` (`‖line t - a‖ = ‖line t - b‖`), where the Euclidean triangle inequality and `‖a - b‖ ≤ 2` yield `‖line t‖² ≤ 1 - ‖a - b‖² / 4`, matching the expansion's squared-radius bound.
  - `surface_compact_visits` derives the triangle inequality for `hyperbolicDist` from `Manifold.riemannianEDist_triangle` via the auxiliary distance hypothesis `hdist`, invokes frozen `GE-S4-track` (`uniformHyperbolicTracking`) at the constant sequence `g` (converting `p (c t)` to `UniversalCover.proj (e.symm (c t))` via `hproj`), and combines `compact_separation`, `disk_radial_bound`, the tracking bound `D = 92 L² d`, and the `L`-Lipschitz bound to produce `0 < r < R < 1` and `δ = 1` with `‖(c t₀).val‖ ≤ r` and `‖(c t).val‖ ≤ R` for `|t - t₀| ≤ 1`.

### 4. Endpoint construction, radial dependency, regularity, and deck invariance (Steps 3–5)
- **Endpoint construction (`continuous_endpoints`, `measurable_endpoint_map`):** Applies frozen `GE-S4-end` (`jointEndpointContinuity`) with reference metric `r = g` on the incidence subtype `Incidence g p`, composes with `endPair` to obtain continuous `F : C(Incidence g p, EndPairs)`, and identifies lifted lines via covering-lift uniqueness (`hp.eq_of_comp_eq`) and `GrassmannianEquidistribution.SmoothMetric.radial_self g z.val.2` (confirming that the direct `GE-D2-radial` proof input is genuinely used and retained in `GE-S4-radon.md`). Extends off the Borel set `S = {c | p (c 0) = baseProjection g (initial c)}` by `defaultEnds` to construct measurable `ends` with `∀ᵐ c ∂τ, HasEnds c (ends c)`, yielding `α = τ.map ends` in `(endpointCurrent g p hp).2.2 ν`.
- **Every represented measure (`endpointCurrentRadon` lines 818–829):** For any `α` with `(endpointCurrent g p hp).2.2 ν α`, uniqueness in frozen `GE-S4-lift` (`transverseDisintegration`) identifies its transverse law `σ` with `τ` while keeping the measurable endpoint representative `ends'` arbitrary.
  - *Occupation-time and regularity (`lift_finite_on_ball`, `endpoint_push_finite_on_compact`, `ends_locallyCompact`, `endpoint_push_regular`):* Tonelli (`Measure.prod_apply`, using `SigmaFinite τ`) and the uniform `2δ` visit bound in `{z : Disk | ‖z.val‖ ≤ R}` bound `(τ.map ends') K` via finitely many open injective sheets covering the compact subdisk. `ends_locallyCompact` proves `LocallyCompactSpace EndPairs` via a homeomorphism onto the open distinct-root subset of the compact image of `Circle × Circle`; combined with `IsFiniteMeasureOnCompacts` and second countability, `infer_instance` yields `(τ.map ends').Regular`.
  - *Deck invariance (`restrictDeck`, `hasEnds_deck_shift`, `endpoint_push_invariant`):* Restricts `deck` from `ClosedDisk` to `Disk` via `hdeck` to supply `GE-S4-lift`, then uses the `τ`-preserving recentering transport `tr` together with continuous boundary extension (`hboundary`), the induced action (`haction`), `QuasiMeasurePreserving.ae`, and `hasEnds_unique` to prove `(action δ ∘ ends') =ᵐ[τ] (ends' ∘ tr)`, hence `(τ.map ends').map (action δ) = τ.map ends'`.
- **API and code quality:** Clean 830-line modular provider, zero quality-linter failures, no unnamed instances, no package-internal children requiring separate statement review.
- **Non-blocking editorial note:** `blueprint/nodes/GE-S4-radon.md` Steps 3–5 retain minor mangled LaTeX escapes (`\nu`, `\tau`, `\alpha`, `\delta`, `\infty`) already noted during expansion review; this does not affect mathematical clarity or the Lean correspondence.

### 5. Conditional closure (`GE-X-morseTracking` alone)
- Direct proof inputs: `GE-S4-lift` (accepted; depends only on audited `GE-S4-min`), `GE-D2-radial` (audited), `GE-S4-track` (accepted, conditional on `GE-X-morseTracking`), and `GE-S4-end` (accepted, conditional on `GE-X-morseTracking` via `GE-S4-track`).
- `GE-X-morseTracking` (`blueprint/nodes/GE-X-morseTracking.md`, `Frozen/Paper/ExternalMorseTracking.lean`) has `external: true`, passed statement review (`ctx_5a844ccc4a16`), and faithfully formalizes Gouëzel–Shchur (arXiv:1810.04579, Theorem 1.1, pp. 1–2) with exact hypotheses and constant `92 L² (C + δ)`.
- No other `sorry`, `admit`, or non-standard axiom enters the closure (`holes: PASS`, `currents-radon-linked-axioms.log` lists `[propext, sorryAx, Classical.choice, Quot.sound]`).

## What was not checked
- Per assignment instructions, no Lake builds, `lake env lean` compilations, or full-project milestone audits (`remote_verify.py`) were executed; mechanical compilation, fingerprint, importer, quality, hole, and axiom results were taken from the verified saved integration manifest (`currents-endpoint-radon-integration.json`) and logs (`currents-radon-linked-axioms.log`, `currents-radon-link-probe.log`, `quality.out`).
- No status changes, canonical freezes, or Git commits were performed.
