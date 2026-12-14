# Acceptance Review: `GE-S1-frame` (`main-frame-acceptance-v1`)

## Provenance

- **Date:** 2026-12-14
- **Reviewer:** `antigravity` / Gemini 4 Neon (Medium) (`gemini-4-neon-medium`) / `default`
- **Role / Stage:** `reviewer` / `acceptance` (independent; authored nothing in package `main`)
- **Orca Session:** `orca_session_id:d04ea545-42e1-4172-bd74-811b9a23a173`
- **Terminal Handle:** `structworker_4420028e-fa69-459c-b63f-219b7064cfa0`
- **Task / Dispatch:** `task_71c9ffb8343c` / `ctx_a214ef3a1add`
- **Assigning Lead:** Lead 6 (`run:run_458a0e90ef7b`; source Task `task_0ea9d6c105ee`, Dispatch `ctx_e7f43c5d0ffd`)
- **Independent Copy Target:** intake `dispatch:ctx_6b3063b291d6` (fallback paper coordinator `run:run_cef001381d97`)

## Summary of Verdicts

| Node | Declaration | External Stubs (`conditional_on`) | Verdict |
| --- | --- | --- | --- |
| `GE-S1-frame` | `GrassmannianYangyang.halfTurn` | none (`{}`) | **PASS** |

## Candidate Commit and Verified File Hashes

Verified at candidate commit `23e38f166018e4993e75cfcfa38f2d5e0c260b85` (`Record linked integration for the half-turn formula`) via `campaign_ops.py receipt-hashes --commit 23e38f166018e4993e75cfcfa38f2d5e0c260b85 ...` (and confirmed clean against working tree via `git diff` prior to appending the Review log line):

- `49f7a177035df91e02489ff5341c32fe089614c8945710a191f802e6a75219a1`  `blueprint/nodes/GE-S1-frame.md`
- `cf0d9a80f0653c26675a539f3f0b2973561a55de810f68d45aea72780dae62b1`  `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HalfTurn.lean`
- `107df218dc9f3f731e886da7e52dc901ae9b9dca323c3c498a911f2956bdb2b8`  `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/HalfTurn.lean`
- `d8520b1e79964c439bcd1d3d8eba572fcee30ab1eda423b40262668458b7348c`  `campaign/reviews/main-frame-integration-v1.json`
- `9ce081d22ad67920ea45f08d7da7508edde8a3d74466abbc7a1acd7578a2b7c4`  `campaign/reviews/main-lineapplications-statement-v1.md`
- `87eb77a157f91f699551073f192b9602c754c119429143c071cbfa5b23dcc35d`  `paper/sections/01-introduction.tex`
- `f8f4ddac19432f9ef811b702c6cc794cfd9fb9a124d9aaa5e57ae05325410e40`  `overleaf/sections/01-introduction.tex`

## Reused Mechanical Evidence and Chronology

- **Scoped linked integration receipt:** `campaign/reviews/main-frame-integration-v1.json` (SHA-256 `d8520b1e79964c439bcd1d3d8eba572fcee30ab1eda423b40262668458b7348c`) records `verdict: "PASS"` with `linters: true`, `build: false`, `conditional_on: {}`, `GE-S1-frame: "proved"`, live/recorded fingerprint `n1:00000000386caa61`, and passing `status`, `node-gates`, `lean`, `fingerprints`, `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality`, `joint-import`, `holes`, and `config-pins` checks. All target file hashes in the receipt match candidate `23e38f166018e4993e75cfcfa38f2d5e0c260b85`.
- **Provider and review chronology (`git log --stat`):**
  1. `b819780773ead7df1d55457a357bc174479ca1bc` (2026-12-13): statement candidate `Frozen/Paper/HalfTurn.lean` added.
  2. `1e07ea18dda1b4b0dd109e380d91c1ea1918a266` (2026-12-14): independent statement review `campaign/reviews/main-lineapplications-statement-v1.md` (`ctx_7f92fae9ca38`, PASS) published.
  3. `1c232fa385347f65279e082bf01766baaae325d4` (2026-12-14): `GE-S1-frame` frozen (`n1:00000000386caa61`).
  4. `e80f75a5ef5213b85da839760d6ca5efb695d9c2` (2026-12-14): proof expansion added to `blueprint/nodes/GE-S1-frame.md`.
  5. `d1778444ec347e0396180db63a41f45fd5df95d6` (2026-12-14): `Provider/Paper/HalfTurn.lean` first added and `Lean correspondence` updated.
  6. `78f7e3fe775221cdd626dc92a9ea54c88329cef0` (2026-12-14): `Frozen/Paper/HalfTurn.lean` linked to `Provider.halfTurn g` and node status updated to `formalized`.
  7. `23e38f166018e4993e75cfcfa38f2d5e0c260b85` (2026-12-14): `campaign/reviews/main-frame-integration-v1.json` recorded.
  - Chronology is valid: the provider was first committed strictly after the freeze, and the frozen module changed only by importing its provider and replacing `sorry` with `Provider.halfTurn g`.

## Finding-by-Finding Review of `GE-S1-frame`

### 1. Source Fidelity and Frozen Scope — PASS

- **Source:** `paper/sections/01-introduction.tex:19-28` (`eq:liouville`) and `overleaf/sections/01-introduction.tex:15-23` state that in any local orthonormal frame (of either orientation) on a closed connected smooth surface $M$ (possibly nonorientable), $dm_g = \frac{dA_g}{A_g}\frac{d\theta}{2\pi}$ and $\int_{G_1(M)} H\,d\Lambda_g = \frac{1}{A_g}\int_M \frac{1}{\pi}\int_0^\pi H(x, [v_\theta])\,d\theta\,dA_g(x)$, independent of the frame including its orientation.
- **Frozen statement (`GrassmannianYangyang.halfTurn` in `Frozen/Paper/HalfTurn.lean`):**
  - Quantifies over a 2-dimensional real inner product space `B` (`[Fact (finrank ℝ B = 2)]`), a compact connected Hausdorff second-countable smooth manifold `M` with Borel $\sigma$-algebra (no orientability hypothesis), and `g : SmoothMetric B M`.
  - Asserts both (a) full support `∀ U : Set Y, IsOpen U → U.Nonempty → 0 < Λ U` and (b) for every `x : M`, every orthonormal frame `e : ℂ ≃ₗᵢ[ℝ] TangentSpace IB x` (all of $O(2)$, both orientations), and every `f : C(Y, ℝ)`, with `h t := f (lineProjection g (UnitTangent.framedDirection ⟨x, e⟩ t))`:
    1. `(∫ t in (0:ℝ)..2*π, h t)/(2*π) = (∫ t in (0:ℝ)..π, h t)/π`, and
    2. `(∫ t in (0:ℝ)..π, h t)/π = ∫ z, f (lineProjection g z) ∂(angularLaw g x : Measure S)`.
  - Outer integration against `areaProbability g` (`dA_g / A_g`) is built into the transparent audited definitions `lineProbability g = (mixture g.areaProbability g.angular).map g.line` (`GE-D1-law`, `GE-D1-normal`, `GE-D1-angle`).
  - **Division-by-zero check (noted in integration receipt):** The only denominators are `2 * π` and `π`, both strictly positive; no Lean division-by-zero degeneracy occurs.
  - All 8 `statement_inputs` (`GE-D1-line`, `GE-D1-law`, `GE-D1-angle`, `GE-D1-normal`, `GE-D1-sphere`, `GE-D1-lines`, `GE-D1-metric`, `GE-D1-base`) are `audited` and used consistently with their Lean bodies.

### 2. Mathematical Route and Proof Correctness (`Provider/Paper/HalfTurn.lean`) — PASS

- **Frame reparametrization (`angularLaw_map_frame`, lines 54–72):** Compares an arbitrary frame `e : ℂ ≃ₗᵢ[ℝ] TangentSpace IB x` with `e₀ := UnitTangent.frameAtPoint x` via `exists_angular_reparametrization (e₀.trans e.symm)`, yielding a Haar-measure-preserving reparametrization `σ : AddCircle (2 * π) → AddCircle (2 * π)` covering both rotations and reflections ($O(2)$). Shows `framedDirection ⟨x, e₀⟩ = framedDirection ⟨x, e⟩ ∘ σ` and transports `AddCircle.haarAddCircle` via `Measure.map_map` and `hσ.map_eq`.
- **`π`-periodicity and exact normalized identities (`halfTurn`, lines 75–119):**
  - Establishes `hperiod : h (t + π) = h t` using `AddCircle.coe_add`, `UnitTangent.framedDirection_add_pi` (shifting angle by `π` applies `reversal`), and `g.line_eq_iff` (antipodal unit vectors map to the same unoriented line).
  - Uses continuity of `h`, `intervalIntegral.integral_comp_add_right`, and `intervalIntegral.integral_congr` to identify `∫ t in π..2*π, h t = ∫ t in 0..π, h t`.
  - Splits `0..2*π` at `π` via `intervalIntegral.integral_add_adjacent_intervals` and cancels the factor `2` via `mul_div_mul_left _ _ two_ne_zero` to obtain `(∫ t in 0..2*π, h t)/(2*π) = (∫ t in 0..π, h t)/π`.
  - Chains `hhalf.symm` with `angularLaw_map_frame`, `integral_map`, `AddCircle.integral_haarAddCircle`, and `AddCircle.integral_preimage (2 * π) 0` to identify `(∫ t in 0..π, h t)/π` with `∫ z, f (lineProjection g z) ∂(angularLaw g x : Measure S)`.
- **Full support by conditional mixing and surjective projection (`lineProbability_pos`, lines 39–50):**
  - Combines `g.areaProbability_open_pos` with `mixture_open_pos` and `UnitTangent.angularLaw_support` to deduce `Measure.IsOpenPosMeasure (g.liouville : Measure S)`.
  - For any nonempty open `U : Set Y`, lifts a witness `y ∈ U` along `g.line_surjective` to `v : S`, rewrites `Λ U` by `Measure.map_apply`, and applies `(hU.preimage (lineProjection g).continuous).measure_pos` to conclude `0 < Λ U`.

### 3. Lean Correspondence, API, and Code Quality — PASS

- **Lean correspondence:** `blueprint/nodes/GE-S1-frame.md` accurately describes the actual proof in `Provider/Paper/HalfTurn.lean` (half-turn split via `line_eq_iff` / `π`-shift adapting `line_reverse`, frame independence via measure-preserving reparametrization adapting `framedLaw_eq`, and full support via conditional mixing and surjective continuous projection adapting `integral_liouville` and `grassmannian_open_pos`).
- **API and structure:** `Frozen/Paper/HalfTurn.lean` is a thin paper-layer wrapper delegating directly to `Provider.halfTurn g`. `Provider/Paper/HalfTurn.lean` is 121 lines total, exports only `Provider.halfTurn` (with docstring), keeps internal helpers `private` (12 and 19 lines, each documented), uses precise imports, and contains no `sorry`, no `axiom`, no option overrides, no native-decide calls, no unnamed instances, and no bare non-terminal `simp`.

## Scope Not Checked

- Did not run a Lake build, `remote_verify.py`, or a fresh `integration_check.py` / `quality_report.py` compilation; reused the committed scoped linked integration receipt `campaign/reviews/main-frame-integration-v1.json` (which passed with `--linters`).
- Did not recursively grep or audit upstream `TauCeti`, `Mathlib`, or `formalization/` internals beyond the specific definitions and lemmas directly cited by `GE-S1-frame` and `Provider/Paper/HalfTurn.lean`.
- Did not commit any changes or modify node status/fingerprints (canonical publication remains with intake/coordinator).
