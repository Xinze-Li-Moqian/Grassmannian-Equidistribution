# Cycles · Local expansion v1 — expansion review

2026-12-14. Independent noncontributing expansion reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_011656d54bd3`, Dispatch `ctx_2615565a1713`, session `orca_session_id:6b2d105b-0d00-4976-86ea-11c8d570936f`, terminal `structworker_2ae8a294-998f-44d3-89c4-d01969794615` (assigning coordinator session `orca_session_id:7e1fa106-a93b-435d-89b2-e432f9f475fb`). Authored nothing in `cycles`.

## Per-node verdicts

- `GE-L3-local` (`GrassmannianYangyang.localHyperbolicCycle`): **PASS**

## Candidate receipt

```
commit 2b349dbbdb97e45594879cda165dde3a968874d1
sha256 a4ec1a0502befa689060f710b3749fa6a2e4bb8d52a3099a0e4a1478b2cc528c  blueprint/nodes/GE-L3-local.md
(computed by: campaign_ops.py receipt-hashes --commit 2b349dbbdb97e45594879cda165dde3a968874d1 blueprint/nodes/GE-L3-local.md)
```

Prior to appending the `expansion` Review log line, `git diff 2b349dbbdb97e45594879cda165dde3a968874d1 -- blueprint/nodes/GE-L3-local.md` was empty.

## Mechanical checks

Executed from `formalization_Yangyang/` with `--root ../blueprint` (and `--proof-layout` from repository root):

- **Proof layout:** `check_blueprint.py --proof-layout GE-L3-local` exited 0:
  `ok GE-L3-local: Proof layout as the sketch gate requires`
- **Name resolution:** `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-L3-local.md` exited 0:
  `OK ../blueprint/nodes/GE-L3-local.md: 2 name(s) resolved, 0 unresolved`
  `OK check-names: 1 file(s), 2 distinct name(s), 2 found in sources, 0 by Lean probe, 0 unresolved`
- **Frozen statement and input prints:** `check_blueprint.py --root ../blueprint --review` on `GE-L3-local`, `GE-S3-trace`, `GE-D2-jet`, and `GE-D2-return` all exited 0 with `[statement checked]` (`GE-D2-jet` and `GE-D2-return` consumer-use blocks elaborated downstream).

## Finding-by-finding review

### GE-L3-local (`GrassmannianYangyang.localHyperbolicCycle`) — PASS

Reviewed `blueprint/nodes/GE-L3-local.md` (at `2b349dbbdb97e45594879cda165dde3a968874d1`) against the frozen statement `GrassmannianYangyang.localHyperbolicCycle` (`formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LocalHyperbolicCycle.lean`, fingerprint `n1:00000000bd02de50`), proof input `GE-S3-trace` (`GrassmannianYangyang.positiveTrace`, `n1:000000004aa55092`), statement inputs `GE-D2-jet` (`GrassmannianYangyang.GenericJets`, `n1:0000000046e56692:00000000e7438777`) and `GE-D2-return` (`GrassmannianYangyang.HasMultiplier`, `n1:00000000bc0b32ab:0000000036b867fa`), source passages (`overleaf/sections/03-conjugate-points.tex:101-109`; `paper/sections/02-preliminaries.tex:168-180, 233-246`), and the cited reuse-map declarations at commit `836d63c1c8f1d1b39d6dfaa30dda403f0850d3b8`.

- **Proof inputs and hypotheses:** `GrassmannianYangyang.positiveTrace` (`GE-S3-trace`) shares the exact hypothesis signature `(F : ℂ → ℂ) (a b : ℝ) (D : Set ℂ) (hd : IsOpen D) (hz : 0 ∈ D) (hb : b ≠ 0) (ha : ∀ n : ℕ, 0 < n → Complex.exp (Complex.I * (n*a : ℝ)) ≠ 1) (hj : ...) (hs : ∀ x : ℂ, x ∈ D → ContDiffAt ℝ ∞ F x ∧ (fderiv ℝ F x).det = 1)`, the exact local `closes` predicate (`0 < n ∧ F^[n] x = x ∧ ∀ j < n, F^[j] x ∈ D`), and the exact nondegeneracy hypothesis `(∀ n x, closes n x → ((fderiv ℝ (F^[n]) x) - 1).det ≠ 0)` with `GrassmannianYangyang.localHyperbolicCycle`. No unstated reductions or type mismatches exist. (`GE-D2-jet` and `GE-D2-return` are statement inputs whose definitions are not directly invoked in `localHyperbolicCycle`, which operates directly on the normal-form chart hypotheses.)
- **Step 1 (Apply the estimate in the supplied normal coordinates):** Correctly notes that the `j = 0` case of `hj` gives `F 0 = 0` (since the cubic twist vanishes at `0`). Applies `GE-S3-trace` (`positiveTrace`) directly with all supplied hypotheses and the unchanged nondegeneracy assumption, obtaining `C > 0` and the `atTop` filter event giving, for every sufficiently large `q`, a witness `x ≠ 0` with `closes q x`, `2 < LinearMap.trace ℝ ℂ (fderiv ℝ (F^[q]) x).toLinearMap`, and `∀ j < q, ‖F^[j] x‖ ≤ C / √q`. Exact.
- **Step 2 (Fit all prefixes in the requested neighborhood):** Given `U ∈ 𝓝 (0 : ℂ)`, chooses `ε > 0` such that `Metric.ball (0 : ℂ) ε ⊆ U`. Since `√q → ∞`, `C / √q → 0`, so intersecting the eventual range from Step 1 with `q > 0` and `C / √q < ε` yields `q` and witness `x` with `x ≠ 0` and `closes q x`. Every prefix `j < q` satisfies `‖F^[j] x‖ ≤ C / √q < ε`, placing `F^[j] x ∈ U` (and `F^[j] x ∈ D` by `closes q x`). Accurately notes that no iterate can hit `0`, since `F(0) = 0` would force `x = F^[q] x = 0`, contradicting `x ≠ 0`. Exact.
- **Step 3 (Verify the trace criterion):** From `2 < tr(D(F^[q]) x)`, immediately obtains `2 < |tr(D(F^[q]) x)|`, discharging the final conjunct of the frozen target `GrassmannianYangyang.localHyperbolicCycle`. Also accurately accounts for the paper's hyperbolicity and least-period conclusions (`paper/sections/02-preliminaries.tex:243-246`): along the prefixes in `D`, the chain rule gives `det(D(F^[q]) x) = 1`; the characteristic polynomial `λ² - tr λ + 1` therefore has distinct positive reciprocal real roots straddling `1`; the least positive period divides `q` by Euclidean division, its derivative raised to the quotient power equals `D(F^[q]) x`, and any unit-modulus multiplier would persist under powering, so the cycle is hyperbolic at its least period as well. Exact.
- **Source correspondence (`overleaf/sections/03-conjugate-points.tex:101-109`; `paper/sections/02-preliminaries.tex:168-180, 233-246`):** Faithfully covers the concluding neighborhood-fitting and hyperbolicity/least-period steps of `lem:hyperbolic-cycles` given `GE-S3-trace`, while directly matching the frozen statement's `2 < |LinearMap.trace ...|` conclusion and documenting in Open issues that the normal-form chart is supplied externally by `GE-D2-jet`.
- **Reuse-map citations (verified at `836d63c1c8f1d1b39d6dfaa30dda403f0850d3b8`):**
  - `GrassmannianEquidistribution.Elliptic.hyperbolic_cycles` (`formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Proof.lean:89` at `836d63c`): verified. Aptly cited as the predecessor whose neighborhood-fitting and hyperbolicity wrapper is adapted here via `GE-S3-trace` and the real trace criterion.
  - `GrassmannianEquidistribution.Elliptic.small_cycle` (`formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Proof.lean:25` at `836d63c`): verified. Aptly cited as the predecessor whose limiting-phase subsequence construction is replaced by the uniform `O(q^{-1/2})` and `2 < tr` estimate of `GE-S3-trace`.
- **Sketch readiness:** Every step is explicit, self-contained, and directly translatable into a Lean sketch and proof without consulting the paper.

No blocking defects found.

## What was not checked

- No Lean proof or sketch was written, compiled, or axiom-audited (scope is `expansion` before the sketch).
- No full Lake build, `lake update`, `cache get`, or edits under `formalization/` or `formalization_Yangyang/` were run.
- No Git commit was created by this review (left to the coordinator/intake per reviewer role rules).
