# Analytic · GE-S3-cut v1 — Acceptance Review

2026-12-14. Independent noncontributing acceptance reviewer: `antigravity` / Gemini 4 Neon (Medium) / `default`, role `reviewer`, stage `acceptance`. Task `task_63e9afa0a658`, Dispatch `ctx_33a48de9187f`, session `orca_session_id:378d8eb9-dd4c-45d9-9eb2-bdf72e253990`, terminal `structworker_ecfc89a1-ef55-4f11-b298-1d59144681b9`. Authors of package `analytic` recorded in launches: `codex / gpt-6.3-astra`; this reviewer authored nothing in it.

## Per-node verdicts

- `GE-S3-cut` (`GrassmannianYangyang.angularCutoffs`, v1): **PASS** (unconditional; `conditional_on: {}`)

## Candidate receipt and mechanical evidence

Exact candidate commit: `4fafd726ac2b56e23513c4461e80d67ef30e958e` (`Publish lead-3-cut-integration.json (GE-S3-cut)` on `formalize-thm11`).

```text
commit 4fafd726ac2b56e23513c4461e80d67ef30e958e
sha256 2cea6b80dc8d066964360a0829b104c047764c340a20c4638ac6a38cca4d19d5  blueprint/nodes/GE-S3-cut.md
sha256 6f07b53be7744db3ad16773feba7cb96f226902bedc66306b0220e25be4134ac  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularCutoffs.lean
sha256 261e7457a818e23d00691cdce5a847f1521e4b45bee71bc77461b05e488abcdd  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AngularCutoffs.lean
sha256 d121043ac70ee0022058bca451994ebd167048e0834d4346044f339b3b46bf97  campaign/reviews/lead-3-cut-integration.json
sha256 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
(computed by: campaign_ops.py receipt-hashes --commit 4fafd726ac2b56e23513c4461e80d67ef30e958e blueprint/nodes/GE-S3-cut.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularCutoffs.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AngularCutoffs.lean campaign/reviews/lead-3-cut-integration.json paper/sections/03-conjugate-points.tex)
```

- Working-tree blobs for all target files (`GE-S3-cut.md`, `Frozen/Paper/AngularCutoffs.lean`, `Provider/Paper/AngularCutoffs.lean`, `lead-3-cut-integration.json`) matched `4fafd726ac2b56e23513c4461e80d67ef30e958e` (`git diff` empty) prior to appending the acceptance verdict line.
- Integration manifest `campaign/reviews/lead-3-cut-integration.json` (sha256 `d121043ac70ee0022058bca451994ebd167048e0834d4346044f339b3b46bf97`) records `verdict: "PASS"` with `conditional_on: {}`, `lean: proved`, live and recorded fingerprint `n1:0000000072846e20`, `holes: PASS`, `quality: PASS` (0 failing files; 1 info note for 5 private helpers), `joint-import: PASS`, `import-closure: PASS`, `config-pins: PASS`, and matching file hashes for `GE-S3-cut.md`, `Frozen/Paper/AngularCutoffs.lean`, and `Provider/Paper/AngularCutoffs.lean`.
- Name check rerun from `formalization_Yangyang/`:
  ```text
  OK ../campaign/reviews/lead-3-cut-integration.json: 0 name(s) resolved, 0 unresolved
  OK ../blueprint/nodes/GE-S3-cut.md: 3 name(s) resolved, 0 unresolved
  OK check-names: 2 file(s), 3 distinct name(s), 3 found in sources, 0 by Lean probe, 0 unresolved
  ```
  This confirms the quoted manifest `OK check-names` receipt (`0 unresolved`) and verifies all three Lean identifiers cited in `blueprint/nodes/GE-S3-cut.md`.

## Chronology, unchanged frozen interface, and unconditionality

- **Git history (`git log --stat` through `4fafd726ac2b56e23513c4461e80d67ef30e958e`):**
  1. Statement review `ctx_ad524123e1b0` (`b63d19f4b50de0ef6bbc1f590ae90acd4c21ac36`, PASS, `campaign/reviews/analytic-wavefront-statement-v1.md`)
  2. Freeze (`93d0d26e08b6381d33800b5bd6735a0f0974e004`, fingerprint `n1:0000000072846e20`)
  3. Orchestrator expansion (`5fd162a12ad87fe2527c31649d844db40519d654`)
  4. Provider added (`e3bb38ce031e83c7f0a3a55ffa169e5efd9dcca8`, strictly after freeze)
  5. Frozen module linked to provider (`fe910a1174537e863eab4dc07165a94eee559c0b`)
  6. Integration manifest published (`4fafd726ac2b56e23513c4461e80d67ef30e958e`)
- **Diff of `Frozen/Paper/AngularCutoffs.lean` since freeze `93d0d26e08b6381d33800b5bd6735a0f0974e004`:** adds only private `import GrassmannianYangyang.Provider.Paper.AngularCutoffs` and replaces `:= by sorry` with `:= Provider.angularCutoffs J hj x hx`. The theorem type is byte-for-byte unchanged.
- **Unconditionality:** `conditional_on: {}` in `lead-3-cut-integration.json`; `holes` check reports 0 `sorry`/`admit`/`axiom` hits; `Provider/Paper/AngularCutoffs.lean` depends only on `Frozen.Paper.AnalyticWaveFront`, `Mathlib.Analysis.Calculus.IteratedDeriv.Defs`, the read-only strict library `GrassmannianEquidistribution.Analysis.Distribution.TestFunction.Mollification`, and three `TauCeti` modules (`BumpFunction.Rescale`, `ContDiff.Convolution`, `ContDiff.Bounds`). The task brief reports the separate axiom check as `{propext, Classical.choice, Quot.sound}`.

## Finding-by-finding comparison with source and expansion

Compared `Provider/Paper/AngularCutoffs.lean` against `paper/sections/03-conjugate-points.tex:105–118`, the orchestrator expansion in `blueprint/nodes/GE-S3-cut.md`, `formalization/GrassmannianEquidistribution/Analysis/Distribution/TestFunction/Mollification.lean`, and `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Cutoff.lean`:

1. **Common plateau and support (`angularCutoffs`, lines 117–146):**
   - Given open `J` and `x ∈ J`, chooses `r > 0` with `ball x r ⊆ J`, sets `R := r / 5 > 0`, so `closedBall x (4 * R) ⊆ J` and `[a, b] = [x - 4 * R, x + 4 * R] ⊆ J`.
   - Invokes `Mollification.plateau x hR`, obtaining a fixed smooth compactly supported complex cutoff `φ` identically `1` on `closedBall x (2 * R)` with `tsupport φ ⊆ closedBall x (3 * R)`, and sets `Ψ n := repeated (ρ n) φ n` with `ρ k := ContDiffBump.shrinking (c := (0 : ℝ)) hR k` (outer radius `R / (k + 1)`).
   - Since `n * (ρ n).rOut = n * R / (n + 1) ≤ R`, every `Ψ n` (including `n = 0`, where `Ψ 0 = φ`) equals `1` on the common neighborhood `closedBall x R ∈ 𝓝 x` and has `tsupport (Ψ n) ⊆ closedBall x (4 * R) = Icc a b`. Matches `paper/sections/03-conjugate-points.tex:108–116` and Steps 1–2 of `GE-S3-cut.md` (with `R / (n + 1)` cleanly avoiding division by zero at `n = 0`).

2. **One derivative on each normalized convolution kernel (`iteratedDeriv_repeated_succ`, `norm_derivative_mollified_le`, `repeated_derivative_bound`, lines 23–36, 63–97):**
   - `iteratedDeriv_repeated_succ` commutes `iteratedDeriv m` past the outer mollifier onto `repeated ρ φ k` using `TestFunction.iteratedFDeriv_mollify` and `ContinuousMultilinearMap.integral_apply`.
   - `norm_derivative_mollified_le` applies `fderiv_convolution_left_apply` to put a single derivative on `ρ.normed volume` and bounds the convolution pointwise by `M * ∫ y, ‖deriv (ρ.normed volume) y‖`.
   - `repeated_derivative_bound` proves by induction on `k` that `‖iteratedDeriv (k + 2) (repeated ρ φ k : ℝ → ℂ) x‖ ≤ A * (∫ y, ‖deriv (ρ.normed volume) y‖) ^ k`, where `A` bounds `‖iteratedDeriv 2 φ‖`. This implements the exact source strategy of placing 2 derivatives on the fixed cutoff `φ` and 1 derivative on each of the `n` mollifier factors (`paper/sections/03-conjugate-points.tex:117–118`; Step 3 of `GE-S3-cut.md`).

3. **$L^1$ scaling of the differentiated kernel (`derivative_mass_eq`, lines 38–61, and lines 161–167):**
   - For `c := (n : ℝ) + 1 > 0`, verifies `(ρ 0).rIn / (ρ n).rIn = c` and equal `rOut / rIn` ratios, applies `ContDiffBump.fderiv_normed_apply_eq_of_rOut_div_rIn_eq` in dimension `finrank ℝ ℝ = 1` to obtain `deriv ((ρ n).normed volume) y = c ^ 2 * deriv ((ρ 0).normed volume) (c • y)`, and changes variables via `Measure.integral_comp_smul_of_nonneg` to get exact scaling `∫ y, ‖deriv ((ρ n).normed volume) y‖ = ((n : ℝ) + 1) * D`.
   - For `n ≥ 1`, `((n : ℝ) + 1) * D ≤ (2 * D) * n ≤ C * n` with `C ≥ max 1 A` and `C ≥ 2 * D`, giving `A * (∫ y, ‖deriv ((ρ n).normed volume) y‖) ^ n ≤ C * (C * n) ^ n`.

4. **Uniform low-order bound (`j ≤ 2`, lines 126–137, 147–152):**
   - Extracts `B₀, B₁, B₂` from `hfixed` (which in `Mollification.lean` pushes all `m` derivatives onto `φ` and uses `ContDiffBump.norm_normed_convolution_le`, i.e., $L^\infty$ contraction under probability-kernel convolution) and incorporates `max B₀ (max B₁ B₂)` into `C`. Covers `j = 0, 1, 2` uniformly in `n ≥ 1` and `t : ℝ`.

5. **Real-part transfer (`real_derivative_bound`, lines 99–107, and lines 139–156):**
   - Sets `ψ n t := (Ψ n t).re`. Smoothness follows from `Complex.reCLM.contDiff.comp (Ψ n).contDiff`; common plateau transfers via `(1 : ℂ).re = 1`; common support transfers via `Function.support (ψ n) ⊆ Function.support (Ψ n)`.
   - `real_derivative_bound` uses `Complex.reCLM.iteratedFDeriv_comp_left`, `Complex.abs_re_le_norm`, and `ContinuousMultilinearMap.le_opNorm` at `fun _ ↦ 1` to bound `|iteratedDeriv m (ψ n) t| ≤ ‖iteratedFDeriv ℝ m (Ψ n) t‖` for all `m`, transferring both the `j ≤ 2` bounds and (via `norm_iteratedFDeriv_eq_norm_iteratedDeriv`) the `n + 2` bound.

6. **Distinction from original library's Fourier bound:**
   - Verified directly against `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Cutoff.lean:129`: `Microlocal.exists_angular_cutoffs` proves Fourier-side decay `(1 + |t|) ^ (n + 2) * ‖angularFourier (ψ n) t‖ ≤ C * (C * n) ^ n`, not the pointwise `(n + 2)`-th derivative bound. The provider genuinely proves the pointwise derivative bound required by `GrassmannianYangyang.angularCutoffs`, reusing only `Mollification.plateau` and `repeated` from the read-only library.

7. **API, consumer fit, and code quality:**
   - The frozen declaration matches the consumer `GE-S3-cone` (`blueprint/nodes/GE-S3-cone.md`, Step 1) and the source statement (`paper/sections/03-conjugate-points.tex:105–118`).
   - `Provider/Paper/AngularCutoffs.lean` is concise (169 lines), clean, well-decomposed into 5 `private` helpers (9–24 lines each) and one documented public theorem (59 lines), with no `set_option`, no `sorry`, no unnamed instances, and no linter warnings. No defects found.

## What was not checked

- Did not re-run `lake build`, `integration_check.py`, `remote_verify.py`, or a standalone `#print axioms` Lean probe; relied on the validated mechanical integration manifest `campaign/reviews/lead-3-cut-integration.json` (`verdict: "PASS"`, `lean: proved`, `holes: PASS`, `quality: PASS`, `joint-import: PASS`) and the separate axiom check (`propext`, `Classical.choice`, `Quot.sound`) reported in the task brief.
- Did not inspect or audit other `analytic` nodes beyond checking `GE-S3-cone.md` as the declared consumer of `GE-S3-cut`.
